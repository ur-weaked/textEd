package wkd.texted.app

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test
import wkd.texted.app.engine.ClipboardEntry
import wkd.texted.app.engine.EncodingOption
import wkd.texted.app.engine.FileTier
import wkd.texted.app.engine.LineBreakStyle
import wkd.texted.app.engine.TextDocumentEngine

class TextDocumentEngineTest {
    @Test
    fun backupFileName_appendsTildeOnce() {
        assertEquals("notes.txt~", TextDocumentEngine.getBackupFileName("notes.txt"))
        assertEquals("notes.txt~", TextDocumentEngine.getBackupFileName("notes.txt~"))
    }

    @Test
    fun classifyFileTier_respectsThresholds() {
        assertEquals(FileTier.NORMAL, TextDocumentEngine.classifyFileTier(1024L))
        assertEquals(FileTier.LARGE, TextDocumentEngine.classifyFileTier(10L * 1024L * 1024L))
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
    fun detectEncoding_recognizesBomsAndUtf8() {
        assertEquals(
            EncodingOption.UTF_8_BOM,
            TextDocumentEngine.detectEncoding(byteArrayOf(0xEF.toByte(), 0xBB.toByte(), 0xBF.toByte(), 0x41)),
        )
        assertEquals(
            EncodingOption.UTF_16_LE,
            TextDocumentEngine.detectEncoding(byteArrayOf(0xFF.toByte(), 0xFE.toByte(), 0x41, 0x00)),
        )
        assertEquals(
            EncodingOption.UTF_8,
            TextDocumentEngine.detectEncoding("hello".toByteArray(Charsets.UTF_8)),
        )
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
    fun replaceAllSinglePass_replacesAllMatches() {
        val (result, count) = TextDocumentEngine.replaceAllSinglePass("foo bar FOO baz", "foo", "qux", ignoreCase = true)
        assertEquals("qux bar qux baz", result)
        assertEquals(2, count)
    }
}
