package wkd.texted.app.engine

import java.nio.charset.Charset
import java.util.regex.Pattern

enum class FileTier {
    NORMAL,
    LARGE,
    VERY_LARGE,
}

enum class LineBreakStyle(val label: String, val sequence: String) {
    LF("LF", "\n"),
    CRLF("CRLF", "\r\n"),
    CR("CR", "\r"),
    MIXED("Mixed", "\n"),
}

enum class EncodingOption(val label: String, val charsetName: String) {
    UTF_8("UTF-8", "UTF-8"),
    UTF_8_BOM("UTF-8 BOM", "UTF-8"),
    UTF_16_LE("UTF-16 LE", "UTF-16LE"),
    UTF_16_BE("UTF-16 BE", "UTF-16BE"),
    WINDOWS_1252("Windows-1252", "windows-1252"),
    ISO_8859_1("ISO-8859-1", "ISO-8859-1"),
}

data class ClipboardEntry(
    val id: String,
    val text: String,
    val createdAt: String,
    val pinned: Boolean = false,
    val truncated: Boolean = false,
)

data class ClampedSnippet(
    val text: String,
    val truncated: Boolean,
)

data class SearchMatch(
    val start: Int,
    val end: Int,
    val lineIndex: Int,
)

data class SearchResult(
    val matches: List<SearchMatch>,
    val truncated: Boolean = false,
    val error: String? = null,
)

object TextDocumentEngine {
    const val LARGE_FILE_BYTES: Long = 5L * 1024L * 1024L
    const val VERY_LARGE_FILE_BYTES: Long = 200L * 1024L * 1024L
    const val CLIPBOARD_UNPINNED_LIMIT: Int = 25
    const val CLIPBOARD_PINNED_LIMIT: Int = 20
    const val CLIPBOARD_SNIPPET_MAX_BYTES: Int = 64 * 1024
    const val MAX_STORED_MATCHES: Int = 100_000

    fun classifyFileTier(byteSize: Long): FileTier = when {
        byteSize > VERY_LARGE_FILE_BYTES -> FileTier.VERY_LARGE
        byteSize >= LARGE_FILE_BYTES -> FileTier.LARGE
        else -> FileTier.NORMAL
    }

    /** Always appends "~" so editing a backup file creates a stacked backup (e.g. notes.txt~~). */
    fun getBackupFileName(fileName: String): String = "$fileName~"

    /** Suggests a filename from the first [maxChars] characters of the first non-empty line, keeping case. */
    fun suggestFileName(lines: List<String>, maxChars: Int = 12): String {
        val firstNonEmpty = lines.firstOrNull { it.isNotBlank() }?.trim().orEmpty()
        if (firstNonEmpty.isEmpty()) return "untitled.txt"
        val rawSlice = firstNonEmpty.take(maxChars.coerceAtLeast(1))
        val sanitized = rawSlice
            .replace(Regex("[\\\\/:*?\"<>|\\u0000-\\u001F]"), " ")
            .replace(Regex("\\s+"), " ")
            .trim(' ', '.')
        if (sanitized.isEmpty()) return "untitled.txt"
        return if (sanitized.contains('.')) sanitized else "$sanitized.txt"
    }

    fun detectLineBreakStyle(content: String): LineBreakStyle {
        var hasCrlf = false
        var hasLf = false
        var hasCr = false
        var i = 0
        while (i < content.length) {
            val ch = content[i]
            if (ch == '\r') {
                if (i + 1 < content.length && content[i + 1] == '\n') {
                    hasCrlf = true
                    i++
                } else {
                    hasCr = true
                }
            } else if (ch == '\n') {
                hasLf = true
            }
            i++
        }
        val kinds = listOf(hasCrlf, hasLf, hasCr).count { it }
        return when {
            kinds > 1 -> LineBreakStyle.MIXED
            hasCrlf -> LineBreakStyle.CRLF
            hasCr -> LineBreakStyle.CR
            else -> LineBreakStyle.LF
        }
    }

    fun convertLineBreaks(content: String, target: LineBreakStyle): String {
        val normalized = content.replace("\r\n", "\n").replace("\r", "\n")
        return when (target) {
            LineBreakStyle.CRLF -> normalized.replace("\n", "\r\n")
            LineBreakStyle.CR -> normalized.replace("\n", "\r")
            LineBreakStyle.LF, LineBreakStyle.MIXED -> normalized
        }
    }

    fun detectEncoding(bytes: ByteArray, sampleTruncated: Boolean = false): EncodingOption {
        if (bytes.size >= 3 &&
            bytes[0] == 0xEF.toByte() &&
            bytes[1] == 0xBB.toByte() &&
            bytes[2] == 0xBF.toByte()
        ) {
            return EncodingOption.UTF_8_BOM
        }
        if (bytes.size >= 2) {
            if (bytes[0] == 0xFF.toByte() && bytes[1] == 0xFE.toByte()) {
                return EncodingOption.UTF_16_LE
            }
            if (bytes[0] == 0xFE.toByte() && bytes[1] == 0xFF.toByte()) {
                return EncodingOption.UTF_16_BE
            }
        }
        return if (isValidUtf8(bytes, sampleTruncated)) EncodingOption.UTF_8 else EncodingOption.WINDOWS_1252
    }

    private fun isValidUtf8(bytes: ByteArray, sampleTruncated: Boolean = false): Boolean {
        val limit = bytes.size.coerceAtMost(512 * 1024)
        var i = 0
        while (i < limit) {
            val b = bytes[i].toInt() and 0xFF
            val remaining = when {
                b <= 0x7F -> 0
                b in 0xC2..0xDF -> 1
                b in 0xE0..0xEF -> 2
                b in 0xF0..0xF4 -> 3
                else -> return false
            }
            if (i + remaining >= limit) {
                return if (sampleTruncated || limit < bytes.size) true else false
            }
            for (j in 1..remaining) {
                val next = bytes[i + j].toInt() and 0xFF
                if ((next and 0xC0) != 0x80) return false
            }
            i += remaining + 1
        }
        return true
    }

    fun decodeBytes(bytes: ByteArray, encoding: EncodingOption): String {
        val offset = when (encoding) {
            EncodingOption.UTF_8_BOM -> if (
                bytes.size >= 3 &&
                bytes[0] == 0xEF.toByte() &&
                bytes[1] == 0xBB.toByte() &&
                bytes[2] == 0xBF.toByte()
            ) 3 else 0
            EncodingOption.UTF_16_LE -> if (
                bytes.size >= 2 && bytes[0] == 0xFF.toByte() && bytes[1] == 0xFE.toByte()
            ) 2 else 0
            EncodingOption.UTF_16_BE -> if (
                bytes.size >= 2 && bytes[0] == 0xFE.toByte() && bytes[1] == 0xFF.toByte()
            ) 2 else 0
            else -> 0
        }
        return String(bytes, offset, bytes.size - offset, Charset.forName(encoding.charsetName))
    }

    fun encodeText(content: String, encoding: EncodingOption, lineBreak: LineBreakStyle): ByteArray {
        val converted = convertLineBreaks(content, lineBreak)
        val raw = converted.toByteArray(Charset.forName(encoding.charsetName))
        val bom = when (encoding) {
            EncodingOption.UTF_8_BOM -> byteArrayOf(0xEF.toByte(), 0xBB.toByte(), 0xBF.toByte())
            EncodingOption.UTF_16_LE -> byteArrayOf(0xFF.toByte(), 0xFE.toByte())
            EncodingOption.UTF_16_BE -> byteArrayOf(0xFE.toByte(), 0xFF.toByte())
            else -> return raw
        }
        return bom + raw
    }

    fun clampClipboardSnippet(raw: String, maxBytes: Int = CLIPBOARD_SNIPPET_MAX_BYTES): ClampedSnippet {
        val encoded = raw.toByteArray(Charsets.UTF_8)
        if (encoded.size <= maxBytes) {
            return ClampedSnippet(raw, truncated = false)
        }
        var end = maxBytes
        while (end > 0 && (encoded[end].toInt() and 0xC0) == 0x80) {
            end--
        }
        return ClampedSnippet(String(encoded, 0, end, Charsets.UTF_8), truncated = true)
    }

    /**
     * Inserts or refreshes a clipboard entry.
     * - Pinned entries are never evicted and keep their pin when re-copied.
     * - Only unpinned entries count toward [unpinnedLimit] (default 25).
     */
    fun upsertClipboardItem(
        existing: List<ClipboardEntry>,
        rawText: String,
        id: String,
        createdAt: String,
        unpinnedLimit: Int = CLIPBOARD_UNPINNED_LIMIT,
    ): List<ClipboardEntry> {
        if (rawText.isEmpty()) return existing
        val clamped = clampClipboardSnippet(rawText)
        val match = existing.firstOrNull { it.text == clamped.text }
        val entry = ClipboardEntry(
            id = match?.id ?: id,
            text = clamped.text,
            createdAt = createdAt,
            pinned = match?.pinned ?: false,
            truncated = clamped.truncated,
        )
        val withoutDuplicate = existing.filterNot { it.text == clamped.text }
        val next = listOf(entry) + withoutDuplicate
        val pinned = next.filter { it.pinned }
        val unpinned = next.filterNot { it.pinned }.take(unpinnedLimit.coerceAtLeast(0))
        return pinned + unpinned
    }

    fun findMatches(
        content: String,
        query: String,
        caseSensitive: Boolean = false,
        wholeWord: Boolean = false,
        useRegex: Boolean = false,
        maxMatches: Int = MAX_STORED_MATCHES,
    ): SearchResult {
        if (query.isEmpty() || content.isEmpty()) return SearchResult(emptyList())
        val basePattern = if (useRegex) query else Pattern.quote(query)
        val wrapped = if (wholeWord) "\\b(?:$basePattern)\\b" else basePattern
        val flags = if (caseSensitive) 0 else Pattern.CASE_INSENSITIVE or Pattern.UNICODE_CASE
        val compiled = try {
            Pattern.compile(wrapped, flags)
        } catch (e: Exception) {
            return SearchResult(emptyList(), error = "Invalid regular expression")
        }

        val matches = ArrayList<SearchMatch>()
        var truncated = false
        val matcher = compiled.matcher(content)
        var lastOffset = 0
        var currentLine = 0
        while (matcher.find()) {
            val start = matcher.start()
            val end = matcher.end()
            if (start == end) continue
            for (i in lastOffset until start) {
                if (content[i] == '\n') currentLine++
            }
            lastOffset = start
            matches.add(SearchMatch(start = start, end = end, lineIndex = currentLine))
            if (matches.size >= maxMatches) {
                truncated = true
                break
            }
        }
        return SearchResult(matches = matches, truncated = truncated)
    }

    fun replaceAllSinglePass(
        source: String,
        query: String,
        replacement: String,
        ignoreCase: Boolean = false,
        wholeWord: Boolean = false,
        useRegex: Boolean = false,
    ): Pair<String, Int> {
        if (query.isEmpty()) return source to 0
        if (!wholeWord && !useRegex) {
            val out = StringBuilder(source.length)
            var start = 0
            var count = 0
            while (start <= source.length) {
                val idx = source.indexOf(query, startIndex = start, ignoreCase = ignoreCase)
                if (idx < 0) {
                    out.append(source, start, source.length)
                    break
                }
                out.append(source, start, idx)
                out.append(replacement)
                count++
                start = idx + query.length
            }
            return out.toString() to count
        }

        val res = findMatches(
            content = source,
            query = query,
            caseSensitive = !ignoreCase,
            wholeWord = wholeWord,
            useRegex = useRegex,
        )
        if (res.error != null || res.matches.isEmpty()) return source to 0
        val out = StringBuilder(source.length)
        var cursor = 0
        for (m in res.matches) {
            out.append(source, cursor, m.start)
            out.append(replacement)
            cursor = m.end
        }
        out.append(source, cursor, source.length)
        return out.toString() to res.matches.size
    }

    fun countLines(content: String): Int {
        if (content.isEmpty()) return 1
        var count = 1
        for (ch in content) {
            if (ch == '\n') count++
        }
        return count
    }

    fun countWords(content: String): Int {
        var count = 0
        var inWord = false
        for (ch in content) {
            if (ch.isWhitespace()) {
                inWord = false
            } else if (!inWord) {
                count++
                inWord = true
            }
        }
        return count
    }

    fun offsetToLineCol(content: String, offset: Int): Pair<Int, Int> {
        val safeOffset = offset.coerceIn(0, content.length)
        var line = 1
        var col = 1
        for (i in 0 until safeOffset) {
            if (content[i] == '\n') {
                line++
                col = 1
            } else {
                col++
            }
        }
        return line to col
    }

    fun lineToOffset(content: String, targetLine: Int): Int {
        if (targetLine <= 1) return 0
        var line = 1
        for (i in content.indices) {
            if (content[i] == '\n') {
                line++
                if (line == targetLine) return i + 1
            }
        }
        return content.length
    }

    fun moveItem(list: List<String>, fromIndex: Int, toIndex: Int): List<String> {
        if (fromIndex !in list.indices || toIndex !in list.indices || fromIndex == toIndex) return list
        val mutable = list.toMutableList()
        val item = mutable.removeAt(fromIndex)
        mutable.add(toIndex, item)
        return mutable
    }

    fun formatBytes(bytes: Long): String = when {
        bytes < 1024L -> "$bytes B"
        bytes < 1024L * 1024L -> "${"%.1f".format(bytes / 1024.0)} KB"
        bytes < 1024L * 1024L * 1024L -> "${"%.1f".format(bytes / (1024.0 * 1024.0))} MB"
        else -> "${"%.2f".format(bytes / (1024.0 * 1024.0 * 1024.0))} GB"
    }
}
