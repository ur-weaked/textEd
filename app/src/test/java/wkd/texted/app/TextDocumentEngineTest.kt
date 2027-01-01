package wkd.texted.app

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test
import wkd.texted.app.engine.ClipboardEntry
import wkd.texted.app.engine.EncodingOption
import wkd.texted.app.engine.FileTier
import wkd.texted.app.engine.LineBreakStyle
import wkd.texted.app.engine.TextDocumentEngine

class TextDocumentEngineTest {
    @Test
    fun backupFileName_stacksTilde() {
        assertEquals("notes.txt~", TextDocumentEngine.getBackupFileName("notes.txt"))
        assertEquals("notes.txt~~", TextDocumentEngine.getBackupFileName("notes.txt~"))
    }

    @Test
    fun suggestFileName_preservesCaseAndTakesFirst12Chars() {
        assertEquals("Meeting Note.txt", TextDocumentEngine.suggestFileName(listOf("", "  Meeting Notes for Team")))
        assertEquals("a b c d.txt", TextDocumentEngine.suggestFileName(listOf("a/b:c*d?")))
        assertEquals("untitled.txt", TextDocumentEngine.suggestFileName(listOf("   ", "")))
    }

    @Test
    fun classifyFileTier_respectsThresholds() {
        assertEquals(FileTier.NORMAL, TextDocumentEngine.classifyFileTier(1024L))
        assertEquals(FileTier.LARGE, TextDocumentEngine.classifyFileTier(5L * 1024L * 1024L))
        assertEquals(FileTier.VERY_LARGE, TextDocumentEngine.classifyFileTier(201L * 1024L * 1024L))
    }

    @Test
    fun detectAndConvertLineBreaks_works() {
        assertEquals(LineBreakStyle.LF, TextDocumentEngine.detectLineBreakStyle("a\nb"))
        assertEquals(LineBreakStyle.CRLF, TextDocumentEngine.detectLineBreakStyle("a\r\nb"))
        assertEquals(LineBreakStyle.CR, TextDocumentEngine.detectLineBreakStyle("a\rb"))
        assertEquals(LineBreakStyle.MIXED, TextDocumentEngine.detectLineBreakStyle("a\r\nb\nc"))
        assertEquals("a\r\nb\r\nc", TextDocumentEngine.convertLineBreaks("a\nb\rc", LineBreakStyle.CRLF))
    }

    @Test
    fun detectEncoding_andEncodeBom_roundTrips() {
        val utf8BomBytes = TextDocumentEngine.encodeText("hi", EncodingOption.UTF_8_BOM, LineBreakStyle.LF)
        assertEquals(EncodingOption.UTF_8_BOM, TextDocumentEngine.detectEncoding(utf8BomBytes))
        assertEquals("hi", TextDocumentEngine.decodeBytes(utf8BomBytes, EncodingOption.UTF_8_BOM))

        assertEquals(
            EncodingOption.UTF_16_LE,
            TextDocumentEngine.detectEncoding(byteArrayOf(0xFF.toByte(), 0xFE.toByte(), 0x41, 0x00)),
        )
        assertEquals(
            EncodingOption.UTF_8,
            TextDocumentEngine.detectEncoding("hello".toByteArray(Charsets.UTF_8)),
        )
        // A valid 4-byte emoji split across a truncated sample boundary must stay UTF-8.
        val truncatedEmoji = byteArrayOf(0x61, 0xF0.toByte(), 0x9F.toByte())
        assertEquals(
            EncodingOption.UTF_8,
            TextDocumentEngine.detectEncoding(truncatedEmoji, sampleTruncated = true),
        )
        assertEquals(
            EncodingOption.WINDOWS_1252,
            TextDocumentEngine.detectEncoding(truncatedEmoji, sampleTruncated = false),
        )
    }

    @Test
    fun findMatches_supportsCaseWholeWordAndRegex() {
        val res = TextDocumentEngine.findMatches("Foo foo food\nbar foo", "foo", caseSensitive = true, wholeWord = true)
        assertNull(res.error)
        assertEquals(2, res.matches.size)
        assertEquals(0, res.matches[0].lineIndex)
        assertEquals(1, res.matches[1].lineIndex)

        val badRegex = TextDocumentEngine.findMatches("abc", "[unclosed", useRegex = true)
        assertTrue(badRegex.error != null)
    }

    @Test
    fun lineColAndWordHelpers_work() {
        val sample = "hello world\nsecond line\nthird"
        assertEquals(3, TextDocumentEngine.countLines(sample))
        assertEquals(5, TextDocumentEngine.countWords(sample))
        val offset = TextDocumentEngine.lineToOffset(sample, 2)
        assertEquals(2 to 1, TextDocumentEngine.offsetToLineCol(sample, offset))
    }

    @Test
    fun upsertClipboardItem_keepsPinnedAndCapsUnpinned() {
        var items = listOf(
            ClipboardEntry(id = "pin-1", text = "keep-me", createdAt = "1m ago", pinned = true)
        )
        for (i in 1..30) {
            items = TextDocumentEngine.upsertClipboardItem(items, "item-$i", "id-$i", "now")
        }
        assertTrue(items.any { it.text == "keep-me" && it.pinned })
        assertEquals(TextDocumentEngine.CLIPBOARD_UNPINNED_LIMIT, items.count { !it.pinned })
    }

    @Test
    fun clampClipboardSnippet_truncatesOver64Kb() {
        val huge = "a".repeat(TextDocumentEngine.CLIPBOARD_SNIPPET_MAX_BYTES + 200)
        val clamped = TextDocumentEngine.clampClipboardSnippet(huge)
        assertTrue(clamped.truncated)
        assertTrue(clamped.text.toByteArray(Charsets.UTF_8).size <= TextDocumentEngine.CLIPBOARD_SNIPPET_MAX_BYTES)
        assertFalse(TextDocumentEngine.clampClipboardSnippet("short").truncated)
    }

    @Test
    fun replaceAllSinglePass_supportsPlainAndWholeWord() {
        val (result, count) = TextDocumentEngine.replaceAllSinglePass("foo bar FOO baz", "foo", "qux", ignoreCase = true)
        assertEquals("qux bar qux baz", result)
        assertEquals(2, count)

        val (ww, wwCount) = TextDocumentEngine.replaceAllSinglePass("foo food foo", "foo", "bar", wholeWord = true)
        assertEquals("bar food bar", ww)
        assertEquals(2, wwCount)
    }

    @Test
    fun moveItem_reordersSafely() {
        assertEquals(listOf("b", "c", "a"), TextDocumentEngine.moveItem(listOf("a", "b", "c"), 0, 2))
        assertEquals(listOf("a", "b", "c"), TextDocumentEngine.moveItem(listOf("a", "b", "c"), -1, 2))
    }
}
