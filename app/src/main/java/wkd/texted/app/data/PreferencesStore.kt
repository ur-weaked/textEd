package wkd.texted.app.data

import android.content.Context
import org.json.JSONArray
import org.json.JSONObject
import wkd.texted.app.engine.ClipboardEntry
import wkd.texted.app.ui.theme.ThemeMode
import java.io.File
import java.util.concurrent.Executors

enum class ToolbarMode(val label: String) {
    DOCKED("Docked"),
    FLOATING("Floating"),
    HIDDEN("Hidden"),
}

enum class ViewportFont(val label: String) {
    SANS("Sans"),
    MONO("Mono"),
    SERIF("Serif"),
}

enum class TabMode(val label: String, val shortLabel: String, val text: String) {
    TAB("Hard Tab", "Tab", "\t"),
    SPACES_2("2 spaces", "2sp", "  "),
    SPACES_4("4 spaces", "4sp", "    "),
}

enum class ViewportThemeMode(val label: String) {
    DEFAULT("Default"),
    CUSTOM("Custom"),
}

enum class ToolbarActionId(val label: String, val defaultEnabled: Boolean) {
    UNDO("Undo", true),
    REDO("Redo", true),
    TAB("Tab", true),
    SELECT("Select", true),
    SELECT_ALL("Select all", true),
    FIND("Find", true),
    CLIPBOARD("Clipboard", true),
    WRAP("Word wrap", true),
    CUT("Cut", false),
    COPY("Copy", false),
    PASTE("Paste", false),
    SAVE("Save", false),
    COLLAPSE("Hide bar", true),
}

data class RecentFileEntry(
    val uriString: String,
    val name: String,
    val encoding: String,
    val lineBreak: String,
    val byteSize: Long,
    val lastLine: Int = 1,
    val pinned: Boolean = false,
    val lastOpenedMillis: Long = System.currentTimeMillis(),
    val localPath: String? = null,
)

data class EditorPreferences(
    // App tab
    val themeMode: ThemeMode = ThemeMode.SYSTEM,
    val pureBlack: Boolean = false,
    val autoBackup: Boolean = true,
    val storagePromptSeen: Boolean = false,
    // Viewport tab
    val viewportThemeMode: ViewportThemeMode = ViewportThemeMode.DEFAULT,
    val customBgHex: String = "#F8FAFC",
    val customFgHex: String = "#1D2433",
    val customSelectionHex: String = "#2E5D4B",
    val fontFamily: ViewportFont = ViewportFont.MONO,
    val fontSizeSp: Int = 15,
    val lineHeight: Float = 1.55f,
    val showLineNumbers: Boolean = true,
    val rowUnderline: Boolean = true,
    val wordWrap: Boolean = true,
    val syntaxColoring: Boolean = true,
    val tabMode: TabMode = TabMode.SPACES_2,
    // Toolbar tab
    val toolbarMode: ToolbarMode = ToolbarMode.DOCKED,
    val toolbarOrder: List<ToolbarActionId> = ToolbarActionId.entries,
    val enabledToolbarActions: Set<ToolbarActionId> =
        ToolbarActionId.entries.filter { it.defaultEnabled }.toSet(),
    // Clipboard privacy (starts OFF; turning on auto-saves in-app copies, clears unpinned on exit)
    val saveClipboardHistory: Boolean = false,
    val clipboardPromptDismissed: Boolean = false,
    // Default folder for in-app Save As browser (empty string defaults to Documents)
    val defaultSaveFolder: String = "",
)

/**
 * Lightweight offline preferences store.
 * - Stores App, Viewport, and Toolbar preferences.
 * - Stores recent file history metadata (URIs only, never file contents).
 * - Persists ONLY pinned clipboard snippets; unpinned items clear on exit.
 */
class PreferencesStore(context: Context) {
    private val prefs = context.getSharedPreferences("texted_prefs", Context.MODE_PRIVATE)
    private val pinnedClipboardFile = File(context.filesDir, "pinned_clipboard.json")

    companion object {
        private val ioExecutor = Executors.newSingleThreadExecutor { runnable ->
            Thread(runnable, "texted-prefs-io").apply { isDaemon = true }
        }
    }

    fun load(): EditorPreferences {
        val defaultOrder = ToolbarActionId.entries
        val storedOrder = prefs.getString("toolbar_order", null)
            ?.split(",")
            ?.mapNotNull { token -> runCatching { ToolbarActionId.valueOf(token) }.getOrNull() }
            ?.distinct()
            .orEmpty()
        val fullOrder = if (storedOrder.isEmpty()) {
            defaultOrder
        } else {
            storedOrder + defaultOrder.filterNot { it in storedOrder }
        }

        val defaultEnabled = defaultOrder.filter { it.defaultEnabled }.toSet()
        val storedEnabled = prefs.getString("toolbar_enabled", null)
            ?.split(",")
            ?.mapNotNull { token -> runCatching { ToolbarActionId.valueOf(token) }.getOrNull() }
            ?.toSet()

        return EditorPreferences(
            themeMode = enumOrDefault(prefs.getString("theme_mode", null), ThemeMode.SYSTEM),
            pureBlack = prefs.getBoolean("pure_black", false),
            autoBackup = prefs.getBoolean("auto_backup", true),
            storagePromptSeen = prefs.getBoolean("storage_prompt_seen", false),
            viewportThemeMode = enumOrDefault(
                prefs.getString("viewport_theme_mode", null),
                ViewportThemeMode.DEFAULT,
            ),
            customBgHex = prefs.getString("custom_bg_hex", "#F8FAFC") ?: "#F8FAFC",
            customFgHex = prefs.getString("custom_fg_hex", "#1D2433") ?: "#1D2433",
            customSelectionHex = prefs.getString("custom_selection_hex", "#2E5D4B") ?: "#2E5D4B",
            fontFamily = enumOrDefault(prefs.getString("font_family", null), ViewportFont.MONO),
            fontSizeSp = prefs.getInt("font_size_sp", 15).coerceIn(10, 24),
            lineHeight = prefs.getFloat("line_height", 1.55f).coerceIn(1.2f, 2.0f),
            showLineNumbers = prefs.getBoolean("show_line_numbers", true),
            rowUnderline = prefs.getBoolean("row_underline", true),
            wordWrap = prefs.getBoolean("word_wrap", true),
            syntaxColoring = prefs.getBoolean("syntax_coloring", true),
            tabMode = enumOrDefault(prefs.getString("tab_mode", null), TabMode.SPACES_2),
            toolbarMode = enumOrDefault(prefs.getString("toolbar_mode", null), ToolbarMode.DOCKED),
            toolbarOrder = fullOrder,
            enabledToolbarActions = if (storedEnabled.isNullOrEmpty()) defaultEnabled else storedEnabled,
            saveClipboardHistory = prefs.getBoolean("save_clipboard_history", false),
            clipboardPromptDismissed = prefs.getBoolean("clipboard_prompt_dismissed", false),
            defaultSaveFolder = prefs.getString("default_save_folder", "") ?: "",
        )
    }

    fun save(value: EditorPreferences) {
        prefs.edit()
            .putString("theme_mode", value.themeMode.name)
            .putBoolean("pure_black", value.pureBlack)
            .putBoolean("auto_backup", value.autoBackup)
            .putBoolean("storage_prompt_seen", value.storagePromptSeen)
            .putString("viewport_theme_mode", value.viewportThemeMode.name)
            .putString("custom_bg_hex", value.customBgHex)
            .putString("custom_fg_hex", value.customFgHex)
            .putString("custom_selection_hex", value.customSelectionHex)
            .putString("font_family", value.fontFamily.name)
            .putInt("font_size_sp", value.fontSizeSp)
            .putFloat("line_height", value.lineHeight)
            .putBoolean("show_line_numbers", value.showLineNumbers)
            .putBoolean("row_underline", value.rowUnderline)
            .putBoolean("word_wrap", value.wordWrap)
            .putBoolean("syntax_coloring", value.syntaxColoring)
            .putString("tab_mode", value.tabMode.name)
            .putString("toolbar_mode", value.toolbarMode.name)
            .putString("toolbar_order", value.toolbarOrder.joinToString(",") { it.name })
            .putString("toolbar_enabled", value.enabledToolbarActions.joinToString(",") { it.name })
            .putBoolean("save_clipboard_history", value.saveClipboardHistory)
            .putBoolean("clipboard_prompt_dismissed", value.clipboardPromptDismissed)
            .putString("default_save_folder", value.defaultSaveFolder)
            .apply()
    }

    fun loadRecentFiles(): List<RecentFileEntry> {
        val raw = prefs.getString("recent_files", null) ?: return emptyList()
        return runCatching {
            val arr = JSONArray(raw)
            buildList {
                for (i in 0 until arr.length()) {
                    val obj = arr.getJSONObject(i)
                    val uri = obj.optString("uriString")
                    if (uri.isNotEmpty()) {
                        add(
                            RecentFileEntry(
                                uriString = uri,
                                name = obj.optString("name", "document.txt"),
                                encoding = obj.optString("encoding", "UTF-8"),
                                lineBreak = obj.optString("lineBreak", "LF"),
                                byteSize = obj.optLong("byteSize", 0L),
                                lastLine = obj.optInt("lastLine", 1),
                                pinned = obj.optBoolean("pinned", false),
                                lastOpenedMillis = obj.optLong("lastOpenedMillis", 0L),
                                localPath = obj.optString("localPath", "").takeIf { it.isNotEmpty() },
                            )
                        )
                    }
                }
            }
        }.getOrDefault(emptyList())
    }

    fun saveRecentFiles(items: List<RecentFileEntry>) {
        val arr = JSONArray()
        items.take(40).forEach { item ->
            arr.put(
                JSONObject()
                    .put("uriString", item.uriString)
                    .put("name", item.name)
                    .put("encoding", item.encoding)
                    .put("lineBreak", item.lineBreak)
                    .put("byteSize", item.byteSize)
                    .put("lastLine", item.lastLine)
                    .put("pinned", item.pinned)
                    .put("lastOpenedMillis", item.lastOpenedMillis)
                    .put("localPath", item.localPath ?: "")
            )
        }
        prefs.edit().putString("recent_files", arr.toString()).apply()
    }

    fun loadPinnedClipboard(): List<ClipboardEntry> {
        val raw = if (pinnedClipboardFile.exists()) {
            runCatching { pinnedClipboardFile.readText(Charsets.UTF_8) }.getOrNull()
        } else {
            val legacy = prefs.getString("pinned_clipboard", null)
            if (legacy != null) {
                ioExecutor.execute {
                    runCatching {
                        pinnedClipboardFile.writeText(legacy, Charsets.UTF_8)
                        prefs.edit().remove("pinned_clipboard").apply()
                    }
                }
            }
            legacy
        } ?: return emptyList()
        return runCatching {
            val arr = JSONArray(raw)
            buildList {
                for (i in 0 until arr.length()) {
                    val obj = arr.getJSONObject(i)
                    if (obj.optBoolean("pinned", false)) {
                        add(
                            ClipboardEntry(
                                id = obj.optString("id"),
                                text = obj.optString("text"),
                                createdAt = obj.optString("createdAt"),
                                pinned = true,
                                truncated = obj.optBoolean("truncated", false),
                            )
                        )
                    }
                }
            }
        }.getOrDefault(emptyList())
    }

    fun savePinnedClipboard(items: List<ClipboardEntry>) {
        val snapshot = items.filter { it.pinned }
        ioExecutor.execute {
            runCatching {
                val arr = JSONArray()
                snapshot.forEach { item ->
                    arr.put(
                        JSONObject()
                            .put("id", item.id)
                            .put("text", item.text)
                            .put("createdAt", item.createdAt)
                            .put("pinned", true)
                            .put("truncated", item.truncated)
                    )
                }
                val tmp = File(pinnedClipboardFile.parentFile, "pinned_clipboard.json.tmp")
                tmp.writeText(arr.toString(), Charsets.UTF_8)
                if (!tmp.renameTo(pinnedClipboardFile)) {
                    pinnedClipboardFile.writeText(arr.toString(), Charsets.UTF_8)
                    tmp.delete()
                }
            }
        }
    }

    private fun <T : Enum<T>> enumOrDefault(raw: String?, fallback: T): T {
        if (raw == null) return fallback
        return fallback.declaringJavaClass.enumConstants?.firstOrNull { it.name == raw } ?: fallback
    }
}
