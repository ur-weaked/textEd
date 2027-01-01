package wkd.texted.app.engine

import java.io.BufferedInputStream
import java.io.BufferedReader
import java.io.InputStream
import java.io.InputStreamReader
import java.nio.charset.Charset
import java.util.regex.Pattern

/**
 * Compact line-level undo/redo patch.
 * Stores ONLY the replaced slice of segments instead of duplicating the whole file,
 * eliminating OutOfMemoryError crashes on 1 MB–50 MB+ documents.
 */
data class LineEditPatch(
    val startLine: Int,
    val oldLines: List<String>,
    val oldContinuations: BooleanArray,
    val newLines: List<String>,
    val newContinuations: BooleanArray,
    val oldLineIndex: Int,
    val oldCol: Int,
    val newLineIndex: Int,
    val newCol: Int,
)

/**
 * Compact per-match delta for per-word undo/redo (used by Replace All).
 * Stores only the single replaced token coordinates (~60 bytes per match).
 */
data class TextDelta(
    val lineIndex: Int,
    val col: Int,
    val oldText: String,
    val newText: String,
)

data class ReplaceDeltasResult(
    val lines: ArrayList<String>,
    val replacedCount: Int,
    val deltas: List<TextDelta>,
    val deltasTruncated: Boolean,
)

data class LineSearchMatch(
    val lineIndex: Int,
    val startCol: Int,
    val endCol: Int,
)

data class LineSearchResult(
    val matches: List<LineSearchMatch>,
    val truncated: Boolean = false,
    val error: String? = null,
)

data class LoadedDocument(
    val lines: ArrayList<String>,
    val isContinuation: BooleanArray,
    val encoding: EncodingOption,
    val lineBreak: LineBreakStyle,
    val maxLineLength: Int,
    val logicalLineCount: Int,
)

object LineBuffer {
    /**
     * Hard cap per rendered/edited segment so neither BasicTextField nor Skia
     * ever receives a giant single line (e.g. minified 1 MB+ JSON/SQL/XML).
     * Continuation segments are rejoined with "" on save so files stay 100% lossless.
     */
    const val MAX_SEGMENT_CHARS: Int = 4_096

    /** Auto-pause soft word wrap and match/syntax highlighting at or above 5 MB. */
    const val AUTO_DISABLE_WRAP_BYTES: Long = 5L * 1024L * 1024L

    /** Android Binder IPC rejects payloads near ~1 MB with TransactionTooLargeException. */
    const val MAX_SYSTEM_CLIPBOARD_BYTES: Int = 512 * 1024
    const val MAX_UNDO_PATCHES: Int = 1_000

    /**
     * Streams a file line-by-line from [inputStream] without allocating full-file
     * byte arrays + full-file UTF-16 strings simultaneously.
     */
    fun readDocumentStream(
        inputStream: InputStream,
        forcedEncoding: EncodingOption? = null,
    ): LoadedDocument {
        val buffered = BufferedInputStream(inputStream, 64 * 1024)
        buffered.mark(64 * 1024)
        val header = ByteArray(64 * 1024)
        var headerRead = 0
        while (headerRead < header.size) {
            val n = buffered.read(header, headerRead, header.size - headerRead)
            if (n <= 0) break
            headerRead += n
        }
        buffered.reset()

        val sample = if (headerRead == header.size) header else header.copyOf(headerRead)
        val encoding = forcedEncoding ?: TextDocumentEngine.detectEncoding(
            sample,
            sampleTruncated = headerRead == header.size,
        )
        val bomSkip = when (encoding) {
            EncodingOption.UTF_8_BOM -> if (
                sample.size >= 3 &&
                sample[0] == 0xEF.toByte() &&
                sample[1] == 0xBB.toByte() &&
                sample[2] == 0xBF.toByte()
            ) 3L else 0L
            EncodingOption.UTF_16_LE -> if (
                sample.size >= 2 &&
                sample[0] == 0xFF.toByte() &&
                sample[1] == 0xFE.toByte()
            ) 2L else 0L
            EncodingOption.UTF_16_BE -> if (
                sample.size >= 2 &&
                sample[0] == 0xFE.toByte() &&
                sample[1] == 0xFF.toByte()
            ) 2L else 0L
            else -> 0L
        }
        if (bomSkip > 0L) {
            var remaining = bomSkip
            while (remaining > 0L) {
                val skipped = buffered.skip(remaining)
                if (skipped <= 0L) break
                remaining -= skipped
            }
        }

        val sampleText = runCatching {
            val start = bomSkip.toInt().coerceAtMost(sample.size)
            String(sample, start, sample.size - start, Charset.forName(encoding.charsetName))
        }.getOrDefault("")
        val lineBreak = TextDocumentEngine.detectLineBreakStyle(sampleText)

        val lines = ArrayList<String>(256)
        val contList = ArrayList<Boolean>(256)
        var maxLen = 0
        var logicalCount = 0

        val reader = BufferedReader(InputStreamReader(buffered, Charset.forName(encoding.charsetName)), 32 * 1024)
        var physicalLine: String? = reader.readLine()
        if (physicalLine == null) {
            lines.add("")
            contList.add(false)
            logicalCount = 1
        } else {
            while (physicalLine != null) {
                logicalCount++
                if (physicalLine.length <= MAX_SEGMENT_CHARS) {
                    lines.add(physicalLine)
                    contList.add(false)
                    if (physicalLine.length > maxLen) maxLen = physicalLine.length
                } else {
                    var offset = 0
                    var first = true
                    while (offset < physicalLine.length) {
                        val end = (offset + MAX_SEGMENT_CHARS).coerceAtMost(physicalLine.length)
                        val chunk = physicalLine.substring(offset, end)
                        lines.add(chunk)
                        contList.add(!first)
                        if (chunk.length > maxLen) maxLen = chunk.length
                        first = false
                        offset = end
                    }
                }
                physicalLine = reader.readLine()
            }
        }

        val contArray = BooleanArray(contList.size) { contList[it] }
        return LoadedDocument(
            lines = lines,
            isContinuation = contArray,
            encoding = encoding,
            lineBreak = lineBreak,
            maxLineLength = maxLen,
            logicalLineCount = logicalCount.coerceAtLeast(1),
        )
    }

    /** Computes 1-based logical line numbers per segment (0 means continuation of previous line). */
    fun buildLogicalLineNumbers(isContinuation: BooleanArray): IntArray {
        val out = IntArray(isContinuation.size)
        var current = 0
        for (i in isContinuation.indices) {
            if (isContinuation[i]) {
                out[i] = 0
            } else {
                current++
                out[i] = current
            }
        }
        return out
    }

    /** Splits CRLF/CR/LF normalized text into lossless segments (<= MAX_SEGMENT_CHARS). */
    fun splitNormalizedLines(content: String): Pair<ArrayList<String>, BooleanArray> {
        if (content.isEmpty()) return arrayListOf("") to booleanArrayOf(false)
        val out = ArrayList<String>((content.length / 40).coerceAtLeast(16))
        val cont = ArrayList<Boolean>((content.length / 40).coerceAtLeast(16))

        fun emitPhysical(segment: String) {
            if (segment.length <= MAX_SEGMENT_CHARS) {
                out.add(segment)
                cont.add(false)
                return
            }
            var offset = 0
            var first = true
            while (offset < segment.length) {
                val end = (offset + MAX_SEGMENT_CHARS).coerceAtMost(segment.length)
                out.add(segment.substring(offset, end))
                cont.add(!first)
                first = false
                offset = end
            }
        }

        var start = 0
        var i = 0
        val len = content.length
        while (i < len) {
            val ch = content[i]
            if (ch == '\r') {
                emitPhysical(content.substring(start, i))
                if (i + 1 < len && content[i + 1] == '\n') i++
                start = i + 1
            } else if (ch == '\n') {
                emitPhysical(content.substring(start, i))
                start = i + 1
            }
            i++
        }
        emitPhysical(content.substring(start, len))
        return out to BooleanArray(cont.size) { cont[it] }
    }

    /** Losslessly rejoins segments into file text using "" for continuations and [lineBreak] for real newlines. */
    fun joinLines(
        lines: List<String>,
        isContinuation: BooleanArray,
        lineBreak: LineBreakStyle,
    ): String {
        if (lines.isEmpty()) return ""
        val sep = if (lineBreak == LineBreakStyle.MIXED) "\n" else lineBreak.sequence
        val sb = StringBuilder(lines.sumOf { it.length.toLong() + sep.length }.coerceAtMost(Int.MAX_VALUE.toLong()).toInt())
        for (i in lines.indices) {
            if (i > 0 && (i >= isContinuation.size || !isContinuation[i])) {
                sb.append(sep)
            }
            sb.append(lines[i])
        }
        return sb.toString()
    }

    /** Streams encoded document directly to [outputStream] without keeping an extra full String + ByteArray copy. */
    fun writeDocumentStream(
        lines: List<String>,
        isContinuation: BooleanArray,
        encoding: EncodingOption,
        lineBreak: LineBreakStyle,
        outputStream: java.io.OutputStream,
    ): Long {
        val sep = if (lineBreak == LineBreakStyle.MIXED) "\n" else lineBreak.sequence
        val charset = Charset.forName(encoding.charsetName)
        var totalBytes = 0L
        val counting = object : java.io.OutputStream() {
            override fun write(b: Int) {
                outputStream.write(b)
                totalBytes++
            }
            override fun write(b: ByteArray, off: Int, len: Int) {
                outputStream.write(b, off, len)
                totalBytes += len
            }
            override fun flush() = outputStream.flush()
        }
        when (encoding) {
            EncodingOption.UTF_8_BOM -> counting.write(byteArrayOf(0xEF.toByte(), 0xBB.toByte(), 0xBF.toByte()))
            EncodingOption.UTF_16_LE -> counting.write(byteArrayOf(0xFF.toByte(), 0xFE.toByte()))
            EncodingOption.UTF_16_BE -> counting.write(byteArrayOf(0xFE.toByte(), 0xFF.toByte()))
            else -> Unit
        }
        val writer = java.io.BufferedWriter(java.io.OutputStreamWriter(counting, charset), 32 * 1024)
        for (i in lines.indices) {
            if (i > 0 && (i >= isContinuation.size || !isContinuation[i])) {
                writer.write(sep)
            }
            writer.write(lines[i])
        }
        writer.flush()
        return totalBytes
    }

    fun countChars(lines: List<String>, isContinuation: BooleanArray): Long {
        if (lines.isEmpty()) return 0L
        var total = 0L
        for (i in lines.indices) {
            if (i > 0 && (i >= isContinuation.size || !isContinuation[i])) total++
            total += lines[i].length.toLong()
        }
        return total
    }

    fun utf8ByteLength(s: String): Long {
        var total = 0L
        var j = 0
        while (j < s.length) {
            val ch = s[j].code
            when {
                ch <= 0x7F -> total += 1L
                ch <= 0x7FF -> total += 2L
                ch in 0xD800..0xDBFF && j + 1 < s.length && s[j + 1].code in 0xDC00..0xDFFF -> {
                    total += 4L
                    j++
                }
                else -> total += 3L
            }
            j++
        }
        return total
    }

    fun countUtf8Bytes(lines: List<String>, isContinuation: BooleanArray): Long {
        if (lines.isEmpty()) return 0L
        var total = 0L
        for (i in lines.indices) {
            if (i > 0 && (i >= isContinuation.size || !isContinuation[i])) total++
            total += utf8ByteLength(lines[i])
        }
        return total
    }

    fun countWords(lines: List<String>): Long {
        var count = 0L
        for (line in lines) {
            var inWord = false
            for (ch in line) {
                if (ch.isWhitespace()) {
                    inWord = false
                } else if (!inWord) {
                    count++
                    inWord = true
                }
            }
        }
        return count
    }

    fun findMatches(
        lines: List<String>,
        query: String,
        caseSensitive: Boolean = false,
        wholeWord: Boolean = false,
        useRegex: Boolean = false,
        maxMatches: Int = TextDocumentEngine.MAX_STORED_MATCHES,
    ): LineSearchResult {
        if (query.isEmpty() || lines.isEmpty()) return LineSearchResult(emptyList())
        val basePattern = if (useRegex) query else Pattern.quote(query)
        val wrapped = if (wholeWord) "\\b(?:$basePattern)\\b" else basePattern
        val flags = if (caseSensitive) 0 else Pattern.CASE_INSENSITIVE or Pattern.UNICODE_CASE
        val compiled = try {
            Pattern.compile(wrapped, flags)
        } catch (_: Exception) {
            return LineSearchResult(emptyList(), error = "Invalid regular expression")
        }

        val matches = ArrayList<LineSearchMatch>()
        var truncated = false
        for (lineIdx in lines.indices) {
            val line = lines[lineIdx]
            if (line.isEmpty()) continue
            if (!useRegex && !wholeWord) {
                var from = 0
                while (from <= line.length - query.length) {
                    val found = line.indexOf(query, startIndex = from, ignoreCase = !caseSensitive)
                    if (found < 0) break
                    matches.add(LineSearchMatch(lineIdx, found, found + query.length))
                    if (matches.size >= maxMatches) {
                        truncated = true
                        break
                    }
                    from = found + query.length
                }
            } else {
                val matcher = compiled.matcher(line)
                while (matcher.find()) {
                    val start = matcher.start()
                    val end = matcher.end()
                    if (start == end) continue
                    matches.add(LineSearchMatch(lineIdx, start, end))
                    if (matches.size >= maxMatches) {
                        truncated = true
                        break
                    }
                }
            }
            if (truncated) break
        }
        return LineSearchResult(matches = matches, truncated = truncated)
    }

    fun replaceAll(
        lines: List<String>,
        query: String,
        replacement: String,
        caseSensitive: Boolean = false,
        wholeWord: Boolean = false,
        useRegex: Boolean = false,
    ): Pair<ArrayList<String>, Int> {
        if (query.isEmpty() || lines.isEmpty()) return ArrayList(lines) to 0
        val compiled = if (wholeWord || useRegex) {
            val basePattern = if (useRegex) query else Pattern.quote(query)
            val wrapped = if (wholeWord) "\\b(?:$basePattern)\\b" else basePattern
            val flags = if (caseSensitive) 0 else Pattern.CASE_INSENSITIVE or Pattern.UNICODE_CASE
            try {
                Pattern.compile(wrapped, flags)
            } catch (_: Exception) {
                return ArrayList(lines) to 0
            }
        } else {
            null
        }

        var count = 0
        val out = ArrayList<String>(lines.size)
        for (line in lines) {
            if (line.isEmpty()) {
                out.add(line)
                continue
            }
            if (compiled == null) {
                var start = 0
                var sb: StringBuilder? = null
                while (start <= line.length - query.length) {
                    val idx = line.indexOf(query, startIndex = start, ignoreCase = !caseSensitive)
                    if (idx < 0) break
                    if (sb == null) sb = StringBuilder(line.length)
                    sb.append(line, start, idx).append(replacement)
                    count++
                    start = idx + query.length
                }
                if (sb != null) {
                    sb.append(line, start, line.length)
                    out.add(sb.toString())
                } else {
                    out.add(line)
                }
            } else {
                val matcher = compiled.matcher(line)
                val sb = StringBuilder(line.length)
                var cursor = 0
                var lineMatched = false
                while (matcher.find()) {
                    val s = matcher.start()
                    val e = matcher.end()
                    if (s == e) continue
                    lineMatched = true
                    sb.append(line, cursor, s).append(replacement)
                    cursor = e
                    count++
                }
                if (lineMatched) {
                    sb.append(line, cursor, line.length)
                    out.add(sb.toString())
                } else {
                    out.add(line)
                }
            }
        }
        return out to count
    }

    /** Replaces all matches and emits sequential per-match [TextDelta] entries for per-word undo. */
    fun replaceAllWithDeltas(
        lines: List<String>,
        query: String,
        replacement: String,
        caseSensitive: Boolean = false,
        wholeWord: Boolean = false,
        useRegex: Boolean = false,
        maxDeltas: Int = MAX_UNDO_PATCHES,
    ): ReplaceDeltasResult {
        if (query.isEmpty() || lines.isEmpty()) {
            return ReplaceDeltasResult(ArrayList(lines), 0, emptyList(), false)
        }
        val compiled = if (wholeWord || useRegex) {
            val basePattern = if (useRegex) query else Pattern.quote(query)
            val wrapped = if (wholeWord) "\\b(?:$basePattern)\\b" else basePattern
            val flags = if (caseSensitive) 0 else Pattern.CASE_INSENSITIVE or Pattern.UNICODE_CASE
            try {
                Pattern.compile(wrapped, flags)
            } catch (_: Exception) {
                return ReplaceDeltasResult(ArrayList(lines), 0, emptyList(), false)
            }
        } else {
            null
        }

        var count = 0
        var truncated = false
        val deltas = ArrayList<TextDelta>()
        val out = ArrayList<String>(lines.size)
        for (lineIdx in lines.indices) {
            val line = lines[lineIdx]
            if (line.isEmpty()) {
                out.add(line)
                continue
            }
            var shift = 0
            if (compiled == null) {
                var start = 0
                var sb: StringBuilder? = null
                while (start <= line.length - query.length) {
                    val idx = line.indexOf(query, startIndex = start, ignoreCase = !caseSensitive)
                    if (idx < 0) break
                    if (sb == null) sb = StringBuilder(line.length)
                    sb.append(line, start, idx).append(replacement)
                    val oldToken = line.substring(idx, idx + query.length)
                    if (deltas.size >= maxDeltas) {
                        deltas.removeAt(0)
                        truncated = true
                    }
                    deltas.add(TextDelta(lineIdx, idx + shift, oldToken, replacement))
                    shift += replacement.length - oldToken.length
                    count++
                    start = idx + query.length
                }
                if (sb != null) {
                    sb.append(line, start, line.length)
                    out.add(sb.toString())
                } else {
                    out.add(line)
                }
            } else {
                val matcher = compiled.matcher(line)
                val sb = StringBuilder(line.length)
                var cursor = 0
                var lineMatched = false
                while (matcher.find()) {
                    val s = matcher.start()
                    val e = matcher.end()
                    if (s == e) continue
                    lineMatched = true
                    val oldToken = line.substring(s, e)
                    sb.append(line, cursor, s).append(replacement)
                    if (deltas.size >= maxDeltas) {
                        deltas.removeAt(0)
                        truncated = true
                    }
                    deltas.add(TextDelta(lineIdx, s + shift, oldToken, replacement))
                    shift += replacement.length - oldToken.length
                    cursor = e
                    count++
                }
                if (lineMatched) {
                    sb.append(line, cursor, line.length)
                    out.add(sb.toString())
                } else {
                    out.add(line)
                }
            }
        }
        return ReplaceDeltasResult(out, count, deltas, truncated)
    }

    /** Extracts text between ordered (startLine, startCol) and (endLine, endCol) across lines. */
    fun extractRangeText(
        lines: List<String>,
        isContinuation: BooleanArray,
        startLine: Int,
        startCol: Int,
        endLine: Int,
        endCol: Int,
        lineBreak: LineBreakStyle,
    ): String {
        if (lines.isEmpty()) return ""
        val sLine = startLine.coerceIn(0, lines.lastIndex)
        val eLine = endLine.coerceIn(sLine, lines.lastIndex)
        if (sLine == eLine) {
            val text = lines[sLine]
            val s = startCol.coerceIn(0, text.length)
            val e = endCol.coerceIn(s, text.length)
            return text.substring(s, e)
        }
        val sep = if (lineBreak == LineBreakStyle.MIXED) "\n" else lineBreak.sequence
        val sb = StringBuilder()
        val first = lines[sLine]
        sb.append(first.substring(startCol.coerceIn(0, first.length)))
        for (i in (sLine + 1)..eLine) {
            if (i >= isContinuation.size || !isContinuation[i]) {
                sb.append(sep)
            }
            val row = lines[i]
            if (i == eLine) {
                sb.append(row.substring(0, endCol.coerceIn(0, row.length)))
            } else {
                sb.append(row)
            }
        }
        return sb.toString()
    }

    /** Finds word boundaries [start, end) around [col] inside a single line. */
    fun findWordBounds(line: String, col: Int): Pair<Int, Int> {
        if (line.isEmpty()) return 0 to 0
        val idx = col.coerceIn(0, line.lastIndex)
        val isWordChar: (Char) -> Boolean = { it.isLetterOrDigit() || it == '_' }
        if (!isWordChar(line[idx])) {
            return idx to (idx + 1).coerceAtMost(line.length)
        }
        var s = idx
        while (s > 0 && isWordChar(line[s - 1])) s--
        var e = idx + 1
        while (e < line.length && isWordChar(line[e])) e++
        return s to e
    }

    /** Prevents Android Binder TransactionTooLargeException when copying very large selections. */
    fun safeSystemClipboardText(raw: String, maxBytes: Int = MAX_SYSTEM_CLIPBOARD_BYTES): ClampedSnippet {
        return TextDocumentEngine.clampClipboardSnippet(raw, maxBytes)
    }

    /** Replaces [removeCount] segments starting at [startLine] inside [lines] and [continuations]. */
    fun applySegmentPatch(
        lines: MutableList<String>,
        continuations: BooleanArray,
        startLine: Int,
        removeCount: Int,
        insertLines: List<String>,
        insertContinuations: BooleanArray,
    ): BooleanArray {
        val safeStart = startLine.coerceIn(0, lines.size)
        val safeEnd = (safeStart + removeCount).coerceIn(safeStart, lines.size)
        if (safeEnd > safeStart) {
            lines.subList(safeStart, safeEnd).clear()
        }
        lines.addAll(safeStart, insertLines)
        if (lines.isEmpty()) lines.add("")

        val tailStart = safeEnd.coerceAtMost(continuations.size)
        val tailLen = (continuations.size - tailStart).coerceAtLeast(0)
        val nextCont = BooleanArray(lines.size)
        var pos = 0
        for (i in 0 until safeStart.coerceAtMost(continuations.size)) {
            if (pos < nextCont.size) nextCont[pos++] = continuations[i]
        }
        for (i in insertContinuations.indices) {
            if (pos < nextCont.size) nextCont[pos++] = insertContinuations[i]
        }
        for (i in 0 until tailLen) {
            if (pos < nextCont.size) nextCont[pos++] = continuations[tailStart + i]
        }
        return nextCont
    }
}
