package wkd.texted.app.engine

import java.util.regex.Pattern

/**
 * Compact line-level undo/redo patch.
 * Stores ONLY the replaced slice of lines instead of duplicating the whole file,
 * eliminating OutOfMemoryError crashes on 1 MB–50 MB+ documents.
 */
data class LineEditPatch(
    val startLine: Int,
    val oldLines: List<String>,
    val newLines: List<String>,
    val oldLineIndex: Int,
    val oldCol: Int,
    val newLineIndex: Int,
    val newCol: Int,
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

object LineBuffer {
    /**
     * Android Binder IPC rejects payloads near ~1 MB with TransactionTooLargeException.
     * Cap system clipboard writes safely below that limit.
     */
    const val MAX_SYSTEM_CLIPBOARD_BYTES: Int = 512 * 1024
    const val MAX_UNDO_PATCHES: Int = 200

    /** Splits CRLF/CR/LF normalized text into lines in a single linear pass (no regex overhead). */
    fun splitNormalizedLines(content: String): ArrayList<String> {
        if (content.isEmpty()) return arrayListOf("")
        val out = ArrayList<String>((content.length / 40).coerceAtLeast(16))
        var start = 0
        var i = 0
        val len = content.length
        while (i < len) {
            val ch = content[i]
            if (ch == '\r') {
                out.add(content.substring(start, i))
                if (i + 1 < len && content[i + 1] == '\n') i++
                start = i + 1
            } else if (ch == '\n') {
                out.add(content.substring(start, i))
                start = i + 1
            }
            i++
        }
        out.add(content.substring(start, len))
        return out
    }

    fun joinLines(lines: List<String>, lineBreak: LineBreakStyle): String {
        if (lines.isEmpty()) return ""
        val sep = if (lineBreak == LineBreakStyle.MIXED) "\n" else lineBreak.sequence
        val estimated = lines.sumOf { it.length.toLong() + sep.length }
            .coerceAtMost(Int.MAX_VALUE.toLong()).toInt()
        val sb = StringBuilder(estimated)
        for (i in lines.indices) {
            if (i > 0) sb.append(sep)
            sb.append(lines[i])
        }
        return sb.toString()
    }

    fun countChars(lines: List<String>): Long {
        if (lines.isEmpty()) return 0L
        var total = (lines.size - 1).toLong() // newline separators
        for (line in lines) total += line.length.toLong()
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
    ): Pair<List<String>, Int> {
        if (query.isEmpty() || lines.isEmpty()) return lines to 0
        val compiled = if (wholeWord || useRegex) {
            val basePattern = if (useRegex) query else Pattern.quote(query)
            val wrapped = if (wholeWord) "\\b(?:$basePattern)\\b" else basePattern
            val flags = if (caseSensitive) 0 else Pattern.CASE_INSENSITIVE or Pattern.UNICODE_CASE
            try {
                Pattern.compile(wrapped, flags)
            } catch (_: Exception) {
                return lines to 0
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

    /** Prevents Android Binder TransactionTooLargeException when copying very large selections. */
    fun safeSystemClipboardText(raw: String, maxBytes: Int = MAX_SYSTEM_CLIPBOARD_BYTES): ClampedSnippet {
        return TextDocumentEngine.clampClipboardSnippet(raw, maxBytes)
    }

    /** Replaces [oldLines] with [newLines] starting at [startLine] inside [target]. */
    fun applyPatch(target: MutableList<String>, startLine: Int, removeCount: Int, insertLines: List<String>) {
        val safeStart = startLine.coerceIn(0, target.size)
        val safeEnd = (safeStart + removeCount).coerceIn(safeStart, target.size)
        if (safeEnd > safeStart) {
            target.subList(safeStart, safeEnd).clear()
        }
        target.addAll(safeStart, insertLines)
        if (target.isEmpty()) target.add("")
    }
}
