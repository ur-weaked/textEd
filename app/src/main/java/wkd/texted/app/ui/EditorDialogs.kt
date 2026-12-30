package wkd.texted.app.ui

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectVerticalDragGestures
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.outlined.Redo
import androidx.compose.material.icons.automirrored.outlined.Undo
import androidx.compose.material.icons.automirrored.outlined.WrapText
import androidx.compose.material.icons.outlined.Close
import androidx.compose.material.icons.outlined.ContentCopy
import androidx.compose.material.icons.outlined.ContentCut
import androidx.compose.material.icons.outlined.ContentPaste
import androidx.compose.material.icons.outlined.Delete
import androidx.compose.material.icons.outlined.Description
import androidx.compose.material.icons.outlined.DragHandle
import androidx.compose.material.icons.outlined.HighlightAlt
import androidx.compose.material.icons.outlined.History
import androidx.compose.material.icons.outlined.KeyboardArrowDown
import androidx.compose.material.icons.outlined.KeyboardTab
import androidx.compose.material.icons.outlined.PushPin
import androidx.compose.material.icons.outlined.Save
import androidx.compose.material.icons.outlined.Search
import androidx.compose.material.icons.outlined.SelectAll
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.FilterChip
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.ModalBottomSheet
import androidx.compose.material3.ModalDrawerSheet
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Slider
import androidx.compose.material3.Surface
import androidx.compose.material3.Switch
import androidx.compose.material3.Tab
import androidx.compose.material3.TabRow
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.rememberModalBottomSheetState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.key
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.semantics.CustomAccessibilityAction
import androidx.compose.ui.semantics.customActions
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.zIndex
import wkd.texted.app.BuildConfig
import wkd.texted.app.data.EditorPreferences
import wkd.texted.app.data.RecentFileEntry
import wkd.texted.app.data.TabMode
import wkd.texted.app.data.ToolbarActionId
import wkd.texted.app.data.ToolbarMode
import wkd.texted.app.data.ViewportFont
import wkd.texted.app.data.ViewportThemeMode
import wkd.texted.app.engine.ClipboardEntry
import wkd.texted.app.engine.EncodingOption
import wkd.texted.app.engine.LineBreakStyle
import wkd.texted.app.engine.TextDocumentEngine
import wkd.texted.app.ui.theme.AppPalette
import wkd.texted.app.ui.theme.ThemeMode
import kotlin.math.roundToInt

fun parseHexColor(hex: String, fallback: Color): Color {
    val clean = hex.trim().removePrefix("#")
    if (clean.length != 6 && clean.length != 8) return fallback
    val value = clean.toLongOrNull(16) ?: return fallback
    val argb = if (clean.length == 6) (0xFF000000L or value) else value
    return Color(argb.toInt())
}

fun toolbarActionIcon(id: ToolbarActionId): ImageVector = when (id) {
    ToolbarActionId.UNDO -> Icons.AutoMirrored.Outlined.Undo
    ToolbarActionId.REDO -> Icons.AutoMirrored.Outlined.Redo
    ToolbarActionId.TAB -> Icons.Outlined.KeyboardTab
    ToolbarActionId.SELECT -> Icons.Outlined.HighlightAlt
    ToolbarActionId.SELECT_ALL -> Icons.Outlined.SelectAll
    ToolbarActionId.FIND -> Icons.Outlined.Search
    ToolbarActionId.CLIPBOARD -> Icons.Outlined.ContentPaste
    ToolbarActionId.WRAP -> Icons.AutoMirrored.Outlined.WrapText
    ToolbarActionId.CUT -> Icons.Outlined.ContentCut
    ToolbarActionId.COPY -> Icons.Outlined.ContentCopy
    ToolbarActionId.PASTE -> Icons.Outlined.ContentPaste
    ToolbarActionId.SAVE -> Icons.Outlined.Save
    ToolbarActionId.COLLAPSE -> Icons.Outlined.KeyboardArrowDown
}

private val CUSTOM_BG_PRESETS = listOf("#FFFFFF", "#F8FAFC", "#F6EFE2", "#111318", "#000000")
private val CUSTOM_FG_PRESETS = listOf("#171D1A", "#1D2433", "#33291F", "#E2E8F0", "#FFFFFF")
private val CUSTOM_SEL_PRESETS = listOf("#2E5D4B", "#2E5CB8", "#7B5524", "#006478", "#754E82")

@Composable
fun ClipboardDrawerContent(
    items: List<ClipboardEntry>,
    historyEnabled: Boolean,
    onToggleHistory: (Boolean) -> Unit,
    onAddFromSystemClipboard: () -> Unit,
    onInsert: (String) -> Unit,
    onCopy: (String) -> Unit,
    onTogglePin: (String) -> Unit,
    onDelete: (String) -> Unit,
    onClearUnpinned: () -> Unit,
    onClose: () -> Unit,
) {
    val sorted = remember(items) {
        items.filter { it.pinned } + items.filterNot { it.pinned }
    }
    val hasUnpinned = sorted.any { !it.pinned }

    ModalDrawerSheet(modifier = Modifier.width(308.dp)) {
        Column(
            modifier = Modifier
                .fillMaxHeight()
                .padding(16.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp),
        ) {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Text(
                    text = "Clipboard",
                    style = MaterialTheme.typography.titleMedium,
                    fontWeight = FontWeight.Bold,
                )
                IconButton(onClick = onClose, modifier = Modifier.size(32.dp)) {
                    Icon(Icons.Outlined.Close, contentDescription = "Close clipboard")
                }
            }

            Row(
                modifier = Modifier.fillMaxWidth(),
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.SpaceBetween,
            ) {
                Text("Save clipboard history", style = MaterialTheme.typography.bodyMedium)
                Switch(checked = historyEnabled, onCheckedChange = onToggleHistory)
            }

            // Hide note when history is enabled so sidebar stays clean.
            if (!historyEnabled) {
                Surface(
                    shape = RoundedCornerShape(16.dp),
                    color = MaterialTheme.colorScheme.surfaceContainer,
                ) {
                    Text(
                        text = "History stays off until you turn it on. Keeps up to 25 recent items (64 KB max each). Only pinned snippets stay saved after closing textEd.",
                        style = MaterialTheme.typography.bodySmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                        modifier = Modifier.padding(12.dp),
                    )
                }
            }

            Column(
                modifier = Modifier
                    .weight(1f)
                    .verticalScroll(rememberScrollState()),
                verticalArrangement = Arrangement.spacedBy(8.dp),
            ) {
                if (sorted.isEmpty()) {
                    Surface(
                        shape = RoundedCornerShape(18.dp),
                        color = MaterialTheme.colorScheme.surfaceContainer,
                        modifier = Modifier.fillMaxWidth(),
                    ) {
                        Column(
                            modifier = Modifier.padding(16.dp),
                            horizontalAlignment = Alignment.CenterHorizontally,
                            verticalArrangement = Arrangement.spacedBy(6.dp),
                        ) {
                            Icon(
                                Icons.Outlined.ContentPaste,
                                contentDescription = null,
                                tint = MaterialTheme.colorScheme.primary,
                            )
                            Text(
                                text = if (historyEnabled) "No snippets yet" else "Clipboard history is off",
                                style = MaterialTheme.typography.titleSmall,
                                fontWeight = FontWeight.SemiBold,
                            )
                            Text(
                                text = if (historyEnabled) {
                                    "Copy text inside textEd, or tap Add from clipboard below."
                                } else {
                                    "Turn on Save clipboard history above to collect copied items, or add one manually."
                                },
                                style = MaterialTheme.typography.bodySmall,
                                color = MaterialTheme.colorScheme.onSurfaceVariant,
                            )
                        }
                    }
                } else {
                    sorted.forEach { entry ->
                        Surface(
                            shape = RoundedCornerShape(16.dp),
                            color = MaterialTheme.colorScheme.surfaceContainer,
                            modifier = Modifier.fillMaxWidth(),
                        ) {
                            Column(
                                modifier = Modifier
                                    .clickable {
                                        onInsert(entry.text)
                                        onClose()
                                    }
                                    .padding(10.dp),
                                verticalArrangement = Arrangement.spacedBy(6.dp),
                            ) {
                                Text(
                                    text = entry.text,
                                    style = MaterialTheme.typography.bodySmall.copy(fontFamily = FontFamily.Monospace),
                                    maxLines = 3,
                                    overflow = TextOverflow.Ellipsis,
                                )
                                Row(
                                    modifier = Modifier.fillMaxWidth(),
                                    horizontalArrangement = Arrangement.SpaceBetween,
                                    verticalAlignment = Alignment.CenterVertically,
                                ) {
                                    val meta = buildString {
                                        if (entry.pinned) append("Pinned · ")
                                        append(entry.createdAt)
                                        if (entry.truncated) append(" · truncated")
                                    }
                                    Text(
                                        text = meta,
                                        style = MaterialTheme.typography.labelSmall,
                                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                                    )
                                    Row {
                                        IconButton(
                                            onClick = { onTogglePin(entry.id) },
                                            modifier = Modifier.size(30.dp),
                                        ) {
                                            Icon(
                                                Icons.Outlined.PushPin,
                                                contentDescription = if (entry.pinned) "Unpin snippet" else "Pin snippet",
                                                tint = if (entry.pinned) MaterialTheme.colorScheme.primary
                                                else MaterialTheme.colorScheme.onSurfaceVariant,
                                                modifier = Modifier.size(16.dp),
                                            )
                                        }
                                        IconButton(
                                            onClick = { onCopy(entry.text) },
                                            modifier = Modifier.size(30.dp),
                                        ) {
                                            Icon(
                                                Icons.Outlined.ContentCopy,
                                                contentDescription = "Copy snippet",
                                                modifier = Modifier.size(16.dp),
                                            )
                                        }
                                        IconButton(
                                            onClick = { onDelete(entry.id) },
                                            modifier = Modifier.size(30.dp),
                                        ) {
                                            Icon(
                                                Icons.Outlined.Delete,
                                                contentDescription = "Delete snippet",
                                                modifier = Modifier.size(16.dp),
                                            )
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }

            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically,
            ) {
                TextButton(onClick = onAddFromSystemClipboard) {
                    Icon(Icons.Outlined.ContentPaste, contentDescription = null, modifier = Modifier.size(16.dp))
                    Spacer(Modifier.width(6.dp))
                    Text("Add from clipboard")
                }
                if (hasUnpinned) {
                    TextButton(onClick = onClearUnpinned) {
                        Text("Clear")
                    }
                }
            }
        }
    }
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun PreferencesSheet(
    preferences: EditorPreferences,
    onUpdate: (EditorPreferences) -> Unit,
    onDismiss: () -> Unit,
) {
    val sheetState = rememberModalBottomSheetState(skipPartiallyExpanded = true)
    var selectedTab by remember { mutableIntStateOf(0) }
    val tabs = listOf("App", "Viewport", "Toolbar")

    ModalBottomSheet(
        onDismissRequest = onDismiss,
        sheetState = sheetState,
    ) {
        Column(
            modifier = Modifier
                .fillMaxWidth()
                .heightIn(max = 580.dp)
                .padding(horizontal = 20.dp)
                .padding(bottom = 24.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp),
        ) {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Text(
                    text = "Preferences",
                    style = MaterialTheme.typography.titleLarge,
                    fontWeight = FontWeight.Bold,
                )
                IconButton(onClick = onDismiss) {
                    Icon(Icons.Outlined.Close, contentDescription = "Close preferences")
                }
            }

            TabRow(selectedTabIndex = selectedTab) {
                tabs.forEachIndexed { idx, title ->
                    Tab(
                        selected = selectedTab == idx,
                        onClick = { selectedTab = idx },
                        text = { Text(title) },
                    )
                }
            }

            Column(
                modifier = Modifier
                    .fillMaxWidth()
                    .weight(1f, fill = false)
                    .verticalScroll(rememberScrollState()),
                verticalArrangement = Arrangement.spacedBy(12.dp),
            ) {
                when (selectedTab) {
                    0 -> AppPreferencesTab(preferences, onUpdate)
                    1 -> ViewportPreferencesTab(preferences, onUpdate)
                    else -> ToolbarPreferencesTab(preferences, onUpdate)
                }
            }
        }
    }
}

@Composable
private fun AppPreferencesTab(
    preferences: EditorPreferences,
    onUpdate: (EditorPreferences) -> Unit,
) {
    Text("Theme", style = MaterialTheme.typography.labelLarge)
    Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
        ThemeMode.entries.forEach { mode ->
            FilterChip(
                selected = preferences.themeMode == mode,
                onClick = { onUpdate(preferences.copy(themeMode = mode)) },
                label = { Text(mode.label) },
            )
        }
    }

    if (preferences.themeMode == ThemeMode.DARK) {
        PreferenceToggleRow(
            label = "Pure black",
            checked = preferences.pureBlack,
            onCheckedChange = { onUpdate(preferences.copy(pureBlack = it)) },
        )
    }

    Text("App palette", style = MaterialTheme.typography.labelLarge)
    Row(
        modifier = Modifier.horizontalScroll(rememberScrollState()),
        horizontalArrangement = Arrangement.spacedBy(6.dp),
    ) {
        AppPalette.entries.forEach { palette ->
            FilterChip(
                selected = preferences.palette == palette,
                onClick = { onUpdate(preferences.copy(palette = palette)) },
                label = { Text(palette.label) },
            )
        }
    }

    Text("Toolbar layout", style = MaterialTheme.typography.labelLarge)
    Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
        ToolbarMode.entries.forEach { mode ->
            FilterChip(
                selected = preferences.toolbarMode == mode,
                onClick = { onUpdate(preferences.copy(toolbarMode = mode)) },
                label = { Text(mode.label) },
            )
        }
    }

    HorizontalDivider()
    PreferenceToggleRow(
        label = "Auto-backup (~)",
        checked = preferences.autoBackup,
        onCheckedChange = { onUpdate(preferences.copy(autoBackup = it)) },
    )
}

@Composable
private fun ViewportPreferencesTab(
    preferences: EditorPreferences,
    onUpdate: (EditorPreferences) -> Unit,
) {
    Text("Font family", style = MaterialTheme.typography.labelLarge)
    Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
        ViewportFont.entries.forEach { font ->
            FilterChip(
                selected = preferences.fontFamily == font,
                onClick = { onUpdate(preferences.copy(fontFamily = font)) },
                label = { Text(font.label) },
            )
        }
    }

    Column {
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.SpaceBetween,
        ) {
            Text("Font size", style = MaterialTheme.typography.labelLarge)
            Text("${preferences.fontSizeSp} sp", style = MaterialTheme.typography.bodySmall)
        }
        Slider(
            value = preferences.fontSizeSp.toFloat(),
            onValueChange = { onUpdate(preferences.copy(fontSizeSp = it.roundToInt().coerceIn(10, 24))) },
            valueRange = 10f..24f,
            steps = 13,
        )
    }

    Column {
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.SpaceBetween,
        ) {
            Text("Line height", style = MaterialTheme.typography.labelLarge)
            Text("%.2f×".format(preferences.lineHeight), style = MaterialTheme.typography.bodySmall)
        }
        Slider(
            value = preferences.lineHeight,
            onValueChange = {
                val snapped = ((it * 20f).roundToInt() / 20f).coerceIn(1.2f, 2.0f)
                onUpdate(preferences.copy(lineHeight = snapped))
            },
            valueRange = 1.2f..2.0f,
        )
    }

    Text("Viewport colors", style = MaterialTheme.typography.labelLarge)
    Row(
        modifier = Modifier.horizontalScroll(rememberScrollState()),
        horizontalArrangement = Arrangement.spacedBy(8.dp),
    ) {
        ViewportThemeMode.entries.forEach { mode ->
            FilterChip(
                selected = preferences.viewportThemeMode == mode,
                onClick = { onUpdate(preferences.copy(viewportThemeMode = mode)) },
                label = { Text(mode.label) },
            )
        }
    }

    if (preferences.viewportThemeMode == ViewportThemeMode.CUSTOM) {
        ColorSwatchRow(
            label = "Background",
            selectedHex = preferences.customBgHex,
            presets = CUSTOM_BG_PRESETS,
            onSelect = { onUpdate(preferences.copy(customBgHex = it)) },
        )
        ColorSwatchRow(
            label = "Text color",
            selectedHex = preferences.customFgHex,
            presets = CUSTOM_FG_PRESETS,
            onSelect = { onUpdate(preferences.copy(customFgHex = it)) },
        )
        ColorSwatchRow(
            label = "Selection highlight",
            selectedHex = preferences.customSelectionHex,
            presets = CUSTOM_SEL_PRESETS,
            onSelect = { onUpdate(preferences.copy(customSelectionHex = it)) },
        )
    }

    Text("Tab key width", style = MaterialTheme.typography.labelLarge)
    Row(
        modifier = Modifier.horizontalScroll(rememberScrollState()),
        horizontalArrangement = Arrangement.spacedBy(6.dp),
    ) {
        TabMode.entries.forEach { mode ->
            FilterChip(
                selected = preferences.tabMode == mode,
                onClick = { onUpdate(preferences.copy(tabMode = mode)) },
                label = { Text(mode.label) },
            )
        }
    }

    HorizontalDivider()
    PreferenceToggleRow(
        label = "Show line numbers",
        checked = preferences.showLineNumbers,
        onCheckedChange = { onUpdate(preferences.copy(showLineNumbers = it)) },
    )
    PreferenceToggleRow(
        label = "Word wrap",
        checked = preferences.wordWrap,
        onCheckedChange = { onUpdate(preferences.copy(wordWrap = it)) },
    )
    PreferenceToggleRow(
        label = "Syntax highlighting",
        checked = preferences.syntaxColoring,
        onCheckedChange = { onUpdate(preferences.copy(syntaxColoring = it)) },
    )
}

@Composable
private fun ToolbarPreferencesTab(
    preferences: EditorPreferences,
    onUpdate: (EditorPreferences) -> Unit,
) {
    Text(
        text = "Toggle or reorder toolbar buttons.",
        style = MaterialTheme.typography.bodySmall,
        color = MaterialTheme.colorScheme.onSurfaceVariant,
    )

    val density = LocalDensity.current
    val rowHeightPx = with(density) { 54.dp.toPx() }
    var draggingAction by remember { mutableStateOf<ToolbarActionId?>(null) }
    var dragOffsetY by remember { mutableFloatStateOf(0f) }
    val latestPreferences by rememberUpdatedState(preferences)
    val latestOnUpdate by rememberUpdatedState(onUpdate)

    Column(verticalArrangement = Arrangement.spacedBy(6.dp)) {
        preferences.toolbarOrder.forEachIndexed { index, action ->
            key(action) {
                val enabled = action in preferences.enabledToolbarActions
                val isDragging = draggingAction == action
                val moveUp: () -> Boolean = {
                    val prefs = latestPreferences
                    val currentIdx = prefs.toolbarOrder.indexOf(action)
                    if (currentIdx > 0) {
                        val next = prefs.toolbarOrder.toMutableList()
                        val item = next.removeAt(currentIdx)
                        next.add(currentIdx - 1, item)
                        latestOnUpdate(prefs.copy(toolbarOrder = next))
                        true
                    } else {
                        false
                    }
                }
                val moveDown: () -> Boolean = {
                    val prefs = latestPreferences
                    val currentIdx = prefs.toolbarOrder.indexOf(action)
                    if (currentIdx in 0 until prefs.toolbarOrder.lastIndex) {
                        val next = prefs.toolbarOrder.toMutableList()
                        val item = next.removeAt(currentIdx)
                        next.add(currentIdx + 1, item)
                        latestOnUpdate(prefs.copy(toolbarOrder = next))
                        true
                    } else {
                        false
                    }
                }

                Surface(
                    shape = RoundedCornerShape(14.dp),
                    color = if (isDragging) MaterialTheme.colorScheme.surfaceContainerHighest
                    else MaterialTheme.colorScheme.surfaceContainer,
                    tonalElevation = if (isDragging) 4.dp else 0.dp,
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(48.dp)
                        .zIndex(if (isDragging) 2f else 0f)
                        .graphicsLayer {
                            translationY = if (isDragging) dragOffsetY else 0f
                        }
                        .semantics {
                            customActions = buildList {
                                if (index > 0) add(CustomAccessibilityAction("Move up", moveUp))
                                if (index < preferences.toolbarOrder.lastIndex) {
                                    add(CustomAccessibilityAction("Move down", moveDown))
                                }
                            }
                        },
                ) {
                    Row(
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(horizontal = 8.dp),
                        verticalAlignment = Alignment.CenterVertically,
                        horizontalArrangement = Arrangement.spacedBy(8.dp),
                    ) {
                        Icon(
                            imageVector = Icons.Outlined.DragHandle,
                            contentDescription = "Reorder ${action.label}",
                            tint = MaterialTheme.colorScheme.onSurfaceVariant,
                            modifier = Modifier
                                .size(28.dp)
                                .pointerInput(action) {
                                    detectVerticalDragGestures(
                                        onDragStart = {
                                            draggingAction = action
                                            dragOffsetY = 0f
                                        },
                                        onDragEnd = {
                                            draggingAction = null
                                            dragOffsetY = 0f
                                        },
                                        onDragCancel = {
                                            draggingAction = null
                                            dragOffsetY = 0f
                                        },
                                        onVerticalDrag = { _, delta ->
                                            val prefs = latestPreferences
                                            val currentIdx = prefs.toolbarOrder.indexOf(action)
                                            if (currentIdx < 0) return@detectVerticalDragGestures
                                            dragOffsetY += delta
                                            if (dragOffsetY >= rowHeightPx * 0.55f &&
                                                currentIdx < prefs.toolbarOrder.lastIndex
                                            ) {
                                                val next = prefs.toolbarOrder.toMutableList()
                                                val moved = next.removeAt(currentIdx)
                                                next.add(currentIdx + 1, moved)
                                                latestOnUpdate(prefs.copy(toolbarOrder = next))
                                                dragOffsetY -= rowHeightPx
                                            } else if (dragOffsetY <= -rowHeightPx * 0.55f && currentIdx > 0) {
                                                val next = prefs.toolbarOrder.toMutableList()
                                                val moved = next.removeAt(currentIdx)
                                                next.add(currentIdx - 1, moved)
                                                latestOnUpdate(prefs.copy(toolbarOrder = next))
                                                dragOffsetY += rowHeightPx
                                            }
                                        },
                                    )
                                },
                        )
                        Icon(
                            imageVector = toolbarActionIcon(action),
                            contentDescription = null,
                            tint = if (enabled) MaterialTheme.colorScheme.primary
                            else MaterialTheme.colorScheme.onSurfaceVariant,
                            modifier = Modifier.size(18.dp),
                        )
                        Text(
                            text = action.label,
                            style = MaterialTheme.typography.bodyMedium,
                            modifier = Modifier.weight(1f),
                        )
                        Switch(
                            checked = enabled,
                            onCheckedChange = { checked ->
                                val prefs = latestPreferences
                                val nextEnabled = prefs.enabledToolbarActions.toMutableSet()
                                if (checked) nextEnabled.add(action) else if (nextEnabled.size > 1) {
                                    nextEnabled.remove(action)
                                }
                                latestOnUpdate(prefs.copy(enabledToolbarActions = nextEnabled))
                            },
                        )
                    }
                }
            }
        }
    }
}

@Composable
private fun ColorSwatchRow(
    label: String,
    selectedHex: String,
    presets: List<String>,
    onSelect: (String) -> Unit,
) {
    Row(
        modifier = Modifier.fillMaxWidth(),
        horizontalArrangement = Arrangement.SpaceBetween,
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Text(label, style = MaterialTheme.typography.bodyMedium)
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            presets.forEach { hex ->
                val active = selectedHex.equals(hex, ignoreCase = true)
                val color = parseHexColor(hex, Color.Gray)
                Box(
                    modifier = Modifier
                        .size(26.dp)
                        .clip(CircleShape)
                        .background(color)
                        .border(
                            width = if (active) 2.5.dp else 1.dp,
                            color = if (active) MaterialTheme.colorScheme.primary
                            else MaterialTheme.colorScheme.outlineVariant,
                            shape = CircleShape,
                        )
                        .clickable { onSelect(hex) },
                )
            }
        }
    }
}

@Composable
private fun PreferenceToggleRow(
    label: String,
    checked: Boolean,
    onCheckedChange: (Boolean) -> Unit,
) {
    Row(
        modifier = Modifier.fillMaxWidth(),
        horizontalArrangement = Arrangement.SpaceBetween,
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Text(label, style = MaterialTheme.typography.bodyMedium)
        Switch(checked = checked, onCheckedChange = onCheckedChange)
    }
}

@Composable
fun HistoryDialog(
    items: List<RecentFileEntry>,
    onOpen: (RecentFileEntry) -> Unit,
    onTogglePin: (String) -> Unit,
    onRemove: (String) -> Unit,
    onClearAll: () -> Unit,
    onDismiss: () -> Unit,
) {
    val sorted = remember(items) {
        items.filter { it.pinned } + items.filterNot { it.pinned }
    }
    AlertDialog(
        onDismissRequest = onDismiss,
        title = {
            Row(
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.spacedBy(8.dp),
            ) {
                Icon(Icons.Outlined.History, contentDescription = null)
                Text("History")
            }
        },
        text = {
            Column(
                modifier = Modifier
                    .heightIn(max = 360.dp)
                    .verticalScroll(rememberScrollState()),
                verticalArrangement = Arrangement.spacedBy(8.dp),
            ) {
                if (sorted.isEmpty()) {
                    Text(
                        text = "No recently opened files yet.",
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                    )
                } else {
                    sorted.forEach { item ->
                        Surface(
                            shape = RoundedCornerShape(14.dp),
                            color = MaterialTheme.colorScheme.surfaceContainer,
                            modifier = Modifier
                                .fillMaxWidth()
                                .clickable {
                                    onOpen(item)
                                    onDismiss()
                                },
                        ) {
                            Row(
                                modifier = Modifier.padding(10.dp),
                                verticalAlignment = Alignment.CenterVertically,
                            ) {
                                Icon(
                                    Icons.Outlined.Description,
                                    contentDescription = null,
                                    tint = MaterialTheme.colorScheme.primary,
                                    modifier = Modifier.size(18.dp),
                                )
                                Spacer(Modifier.width(8.dp))
                                Column(modifier = Modifier.weight(1f)) {
                                    Text(
                                        text = item.name,
                                        style = MaterialTheme.typography.bodyMedium,
                                        fontWeight = FontWeight.Medium,
                                        maxLines = 1,
                                        overflow = TextOverflow.Ellipsis,
                                    )
                                    Text(
                                        text = "${TextDocumentEngine.formatBytes(item.byteSize)} · ${item.encoding} · ${item.lineBreak} · Ln ${item.lastLine}",
                                        style = MaterialTheme.typography.labelSmall,
                                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                                        maxLines = 1,
                                        overflow = TextOverflow.Ellipsis,
                                    )
                                }
                                IconButton(
                                    onClick = { onTogglePin(item.uriString) },
                                    modifier = Modifier.size(28.dp),
                                ) {
                                    Icon(
                                        Icons.Outlined.PushPin,
                                        contentDescription = if (item.pinned) "Unpin file" else "Pin file",
                                        tint = if (item.pinned) MaterialTheme.colorScheme.primary
                                        else MaterialTheme.colorScheme.onSurfaceVariant,
                                        modifier = Modifier.size(16.dp),
                                    )
                                }
                                IconButton(
                                    onClick = { onRemove(item.uriString) },
                                    modifier = Modifier.size(28.dp),
                                ) {
                                    Icon(
                                        Icons.Outlined.Close,
                                        contentDescription = "Remove from history",
                                        modifier = Modifier.size(16.dp),
                                    )
                                }
                            }
                        }
                    }
                }
            }
        },
        dismissButton = {
            if (sorted.isNotEmpty()) {
                TextButton(onClick = onClearAll) { Text("Clear all") }
            }
        },
        confirmButton = {
            TextButton(onClick = onDismiss) { Text("Close") }
        },
    )
}

@Composable
fun PropertiesDialog(
    fileName: String,
    uriLabel: String,
    byteSize: Long,
    lineCount: Int,
    wordCount: Int,
    charCount: Int,
    encoding: EncodingOption,
    lineBreak: LineBreakStyle,
    onDismiss: () -> Unit,
) {
    val rows = listOf(
        "File name" to fileName,
        "Location" to uriLabel,
        "File size" to TextDocumentEngine.formatBytes(byteSize),
        "Lines" to lineCount.toString(),
        "Words" to wordCount.toString(),
        "Characters" to charCount.toString(),
        "Character code" to encoding.label,
        "Line breaks" to lineBreak.label,
    )
    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("File properties") },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                rows.forEach { (label, value) ->
                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.SpaceBetween,
                    ) {
                        Text(
                            label,
                            style = MaterialTheme.typography.bodySmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                        )
                        Spacer(Modifier.width(12.dp))
                        Text(
                            value,
                            style = MaterialTheme.typography.bodySmall,
                            fontWeight = FontWeight.Medium,
                            maxLines = 1,
                            overflow = TextOverflow.Ellipsis,
                        )
                    }
                }
            }
        },
        confirmButton = {
            TextButton(onClick = onDismiss) { Text("Close") }
        },
    )
}

@Composable
fun EncodingDialog(
    current: EncodingOption,
    onSelect: (EncodingOption, Boolean) -> Unit,
    onDismiss: () -> Unit,
) {
    var pending by remember { mutableStateOf(current) }
    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("Character code") },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(4.dp)) {
                EncodingOption.entries.forEach { option ->
                    val selected = pending == option
                    Surface(
                        shape = RoundedCornerShape(12.dp),
                        color = if (selected) MaterialTheme.colorScheme.primaryContainer
                        else Color.Transparent,
                        modifier = Modifier
                            .fillMaxWidth()
                            .clickable { pending = option },
                    ) {
                        Text(
                            text = option.label + if (option == current) " (current)" else "",
                            style = MaterialTheme.typography.bodyMedium,
                            fontWeight = if (selected) FontWeight.SemiBold else FontWeight.Normal,
                            modifier = Modifier.padding(horizontal = 12.dp, vertical = 10.dp),
                        )
                    }
                }
            }
        },
        dismissButton = {
            TextButton(onClick = {
                onSelect(pending, true)
                onDismiss()
            }) {
                Text("Reopen with")
            }
        },
        confirmButton = {
            TextButton(onClick = {
                onSelect(pending, false)
                onDismiss()
            }) {
                Text("Convert for save")
            }
        },
    )
}

@Composable
fun LineBreakDialog(
    current: LineBreakStyle,
    onSelect: (LineBreakStyle) -> Unit,
    onDismiss: () -> Unit,
) {
    val options = listOf(
        LineBreakStyle.LF to "Android, Linux, macOS (\\n)",
        LineBreakStyle.CRLF to "Windows (\\r\\n)",
        LineBreakStyle.CR to "Legacy Classic Mac (\\r)",
    )
    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("Line breaks") },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(6.dp)) {
                options.forEach { (style, desc) ->
                    val selected = current == style
                    Surface(
                        shape = RoundedCornerShape(12.dp),
                        color = if (selected) MaterialTheme.colorScheme.primaryContainer
                        else MaterialTheme.colorScheme.surfaceContainer,
                        modifier = Modifier
                            .fillMaxWidth()
                            .clickable {
                                onSelect(style)
                                onDismiss()
                            },
                    ) {
                        Column(modifier = Modifier.padding(horizontal = 12.dp, vertical = 10.dp)) {
                            Text(style.label, fontWeight = FontWeight.SemiBold)
                            Text(
                                desc,
                                style = MaterialTheme.typography.labelSmall,
                                color = MaterialTheme.colorScheme.onSurfaceVariant,
                            )
                        }
                    }
                }
            }
        },
        confirmButton = {
            TextButton(onClick = onDismiss) { Text("Close") }
        },
    )
}

@Composable
fun GoToLineDialog(
    maxLine: Int,
    currentLine: Int,
    onJump: (Int) -> Unit,
    onDismiss: () -> Unit,
) {
    var input by remember { mutableStateOf(currentLine.toString()) }
    val parsed = input.trim().toIntOrNull()
    val valid = parsed != null && parsed in 1..maxLine.coerceAtLeast(1)
    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("Go to line") },
        text = {
            OutlinedTextField(
                value = input,
                onValueChange = { input = it.filter { ch -> ch.isDigit() } },
                label = { Text("Line number (1–$maxLine)") },
                singleLine = true,
                keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Number),
                isError = input.isNotEmpty() && !valid,
            )
        },
        dismissButton = {
            TextButton(onClick = onDismiss) { Text("Cancel") }
        },
        confirmButton = {
            TextButton(
                enabled = valid,
                onClick = {
                    parsed?.let { onJump(it) }
                    onDismiss()
                },
            ) {
                Text("Go")
            }
        },
    )
}

@Composable
fun UnsavedChangesDialog(
    fileName: String,
    onSaveAndContinue: () -> Unit,
    onDiscardAndContinue: () -> Unit,
    onCancel: () -> Unit,
) {
    AlertDialog(
        onDismissRequest = onCancel,
        title = { Text("Unsaved changes") },
        text = { Text("Save changes to $fileName before continuing?") },
        confirmButton = {
            TextButton(onClick = onSaveAndContinue) { Text("Save") }
        },
        dismissButton = {
            Row {
                TextButton(onClick = onCancel) { Text("Cancel") }
                TextButton(onClick = onDiscardAndContinue) { Text("Discard") }
            }
        },
    )
}

@Composable
fun VeryLargeFileDialog(
    fileName: String,
    byteSize: Long,
    onReadOnly: () -> Unit,
    onEditAnyway: () -> Unit,
    onCancel: () -> Unit,
) {
    AlertDialog(
        onDismissRequest = onCancel,
        title = { Text("Very large file") },
        text = {
            Text("$fileName is ${TextDocumentEngine.formatBytes(byteSize)}. Opening it read only keeps scrolling smooth.")
        },
        confirmButton = {
            TextButton(onClick = onReadOnly) { Text("Open read only (Recommended)") }
        },
        dismissButton = {
            Row {
                TextButton(onClick = onCancel) { Text("Cancel") }
                TextButton(onClick = onEditAnyway) { Text("Open for editing") }
            }
        },
    )
}

@Composable
fun HelpDialog(onDismiss: () -> Unit) {
    val sections = listOf(
        "Auto-backup (~)" to "When turned on, every save keeps the previous saved version next to your file with a ~ at the end. Only the last backup is kept.",
        "Character codes" to "UTF-8 is standard for modern text. UTF-8 BOM adds a byte-order marker some Windows tools expect. UTF-16 LE/BE store 2-byte characters. Windows-1252 and ISO-8859-1 cover legacy Western text.",
        "Line breaks" to "LF (\\n) is standard on Android, Linux, and macOS. CRLF (\\r\\n) is used on Windows. CR (\\r) is for legacy Classic Mac files.",
        "Clipboard" to "Clipboard history is optional and keeps up to 25 recent items (64 KB max each). Only pinned snippets stay saved after exiting the app; unpinned items clear when you close textEd. Text copied in other apps is only read when you tap Paste or Add from clipboard.",
        "Large files" to "Large files pause word wrap and syntax highlighting automatically to stay responsive. Files over 200 MB ask before opening so you can pick Read only.",
    )
    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("Help") },
        text = {
            Column(
                modifier = Modifier
                    .heightIn(max = 380.dp)
                    .verticalScroll(rememberScrollState()),
                verticalArrangement = Arrangement.spacedBy(10.dp),
            ) {
                sections.forEach { (title, body) ->
                    Surface(
                        shape = RoundedCornerShape(14.dp),
                        color = MaterialTheme.colorScheme.surfaceContainer,
                        modifier = Modifier.fillMaxWidth(),
                    ) {
                        Column(
                            modifier = Modifier.padding(12.dp),
                            verticalArrangement = Arrangement.spacedBy(4.dp),
                        ) {
                            Text(title, style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.SemiBold)
                            Text(
                                body,
                                style = MaterialTheme.typography.bodySmall,
                                color = MaterialTheme.colorScheme.onSurfaceVariant,
                            )
                        }
                    }
                }
            }
        },
        confirmButton = {
            TextButton(onClick = onDismiss) { Text("Close") }
        },
    )
}

@Composable
fun InfoDialog(
    onOpenHelp: () -> Unit,
    onDismiss: () -> Unit,
) {
    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("textEd") },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(6.dp)) {
                Text(
                    text = "v${BuildConfig.VERSION_NAME} • weaked",
                    style = MaterialTheme.typography.bodyMedium,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                )
                Text(
                    text = "Lightweight, fast, private, offline-only text editor for Android. No internet permission, no ads, and no tracking.",
                    style = MaterialTheme.typography.bodySmall,
                )
            }
        },
        dismissButton = {
            TextButton(onClick = onOpenHelp) { Text("Help") }
        },
        confirmButton = {
            TextButton(onClick = onDismiss) { Text("Close") }
        },
    )
}
