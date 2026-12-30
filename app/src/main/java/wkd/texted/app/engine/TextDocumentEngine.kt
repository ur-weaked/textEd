package wkd.texted.app.engine

import java.nio.charset.Charset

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

object TextDocumentEngine {
    const val LARGE_FILE_BYTES: Long = 10L * 1024L * 1024L
    const val VERY_LARGE_FILE_BYTES: Long = 200L * 1024L * 1024L
    const val CLIPBOARD_UNPINNED_LIMIT: Int = 25
    const val CLIPBOARD_SNIPPET_MAX_BYTES: Int = 64 * 1024

    fun classifyFileTier(byteSize: Long): FileTier = when {
        byteSize > VERY_LARGE_FILE_BYTES -> FileTier.VERY_LARGE
        byteSize >= LARGE_FILE_BYTES -> FileTier.LARGE
        else -> FileTier.NORMAL
    }

    /** Appends "~" for sibling backup files without duplicating an existing suffix. */
    fun getBackupFileName(fileName: String): String =
        if (fileName.endsWith("~")) fileName else "$fileName~"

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

    fun detectEncoding(bytes: ByteArray): EncodingOption {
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
        return if (isValidUtf8(bytes)) EncodingOption.UTF_8 else EncodingOption.WINDOWS_1252
    }

    private fun isValidUtf8(bytes: ByteArray): Boolean {
        var i = 0
        while (i < bytes.size) {
            val b = bytes[i].toInt() and 0xFF
            val remaining = when {
                b <= 0x7F -> 0
                b in 0xC2..0xDF -> 1
                b in 0xE0..0xEF -> 2
                b in 0xF0..0xF4 -> 3
                else -> return false
            }
            if (i + remaining >= bytes.size) return false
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
            EncodingOption.UTF_8_BOM -> if (bytes.size >= 3) 3 else 0
            EncodingOption.UTF_16_LE, EncodingOption.UTF_16_BE -> if (bytes.size >= 2) 2 else 0
            else -> 0
        }
        return String(bytes, offset, bytes.size - offset, Charset.forName(encoding.charsetName))
    }

    fun clampClipboardSnippet(raw: String, maxBytes: Int = CLIPBOARD_SNIPPET_MAX_BYTES): ClampedSnippet {
        val encoded = raw.toByteArray(Charsets.UTF_8)
        if (encoded.size <= maxBytes) {
            return ClampedSnippet(raw, truncated = false)
        }
        var end = maxBytes
        // Avoid cutting in the middle of a multi-byte UTF-8 sequence.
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

    fun replaceAllSinglePass(
        source: String,
        query: String,
        replacement: String,
        ignoreCase: Boolean = false,
    ): Pair<String, Int> {
        if (query.isEmpty()) return source to 0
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

    fun formatBytes(bytes: Long): String = when {
        bytes < 1024L -> "$bytes B"
        bytes < 1024L * 1024L -> "${"%.1f".format(bytes / 1024.0)} KB"
        bytes < 1024L * 1024L * 1024L -> "${"%.1f".format(bytes / (1024.0 * 1024.0))} MB"
        else -> "${"%.2f".format(bytes / (1024.0 * 1024.0 * 1024.0))} GB"
    }
}
