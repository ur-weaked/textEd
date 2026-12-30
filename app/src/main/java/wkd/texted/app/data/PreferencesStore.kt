package wkd.texted.app.data

import android.content.Context
import org.json.JSONArray
import org.json.JSONObject
import wkd.texted.app.engine.ClipboardEntry
import wkd.texted.app.ui.theme.AppPalette
import wkd.texted.app.ui.theme.ThemeMode

enum class ToolbarMode {
    DOCKED,
    FLOATING,
    HIDDEN,
}

data class EditorPreferences(
    val themeMode: ThemeMode = ThemeMode.SYSTEM,
    val pureBlack: Boolean = false,
    val palette: AppPalette = AppPalette.DEFAULT,
    val wordWrap: Boolean = true,
    val showLineNumbers: Boolean = true,
    val autoBackup: Boolean = true,
    val toolbarMode: ToolbarMode = ToolbarMode.DOCKED,
    val saveClipboardHistory: Boolean = false,
)

/**
 * Lightweight offline preferences store.
 * Only pinned clipboard snippets are written to disk; unpinned snippets live in memory
 * and clear automatically when the app exits.
 */
class PreferencesStore(context: Context) {
    private val prefs = context.getSharedPreferences("texted_prefs", Context.MODE_PRIVATE)

    fun load(): EditorPreferences = EditorPreferences(
        themeMode = runCatching {
            ThemeMode.valueOf(prefs.getString("theme_mode", ThemeMode.SYSTEM.name)!!)
        }.getOrDefault(ThemeMode.SYSTEM),
        pureBlack = prefs.getBoolean("pure_black", false),
        palette = runCatching {
            AppPalette.valueOf(prefs.getString("palette", AppPalette.DEFAULT.name)!!)
        }.getOrDefault(AppPalette.DEFAULT),
        wordWrap = prefs.getBoolean("word_wrap", true),
        showLineNumbers = prefs.getBoolean("show_line_numbers", true),
        autoBackup = prefs.getBoolean("auto_backup", true),
        toolbarMode = runCatching {
            ToolbarMode.valueOf(prefs.getString("toolbar_mode", ToolbarMode.DOCKED.name)!!)
        }.getOrDefault(ToolbarMode.DOCKED),
        saveClipboardHistory = prefs.getBoolean("save_clipboard_history", false),
    )

    fun save(value: EditorPreferences) {
        prefs.edit()
            .putString("theme_mode", value.themeMode.name)
            .putBoolean("pure_black", value.pureBlack)
            .putString("palette", value.palette.name)
            .putBoolean("word_wrap", value.wordWrap)
            .putBoolean("show_line_numbers", value.showLineNumbers)
            .putBoolean("auto_backup", value.autoBackup)
            .putString("toolbar_mode", value.toolbarMode.name)
            .putBoolean("save_clipboard_history", value.saveClipboardHistory)
            .apply()
    }

    fun loadPinnedClipboard(): List<ClipboardEntry> {
        val raw = prefs.getString("pinned_clipboard", null) ?: return emptyList()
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
        val arr = JSONArray()
        items.filter { it.pinned }.forEach { item ->
            arr.put(
                JSONObject()
                    .put("id", item.id)
                    .put("text", item.text)
                    .put("createdAt", item.createdAt)
                    .put("pinned", true)
                    .put("truncated", item.truncated)
            )
        }
        prefs.edit().putString("pinned_clipboard", arr.toString()).apply()
    }
}
