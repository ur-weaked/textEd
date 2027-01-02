package wkd.texted.app.ui

import android.os.Environment
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectVerticalDragGestures
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.Checkbox
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.ModalBottomSheet
import androidx.compose.material3.ModalDrawerSheet
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.SegmentedButton
import androidx.compose.material3.SegmentedButtonDefaults
import androidx.compose.material3.SingleChoiceSegmentedButtonRow
import androidx.compose.material3.Slider
import androidx.compose.material3.Surface
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.material3.rememberModalBottomSheetState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.derivedStateOf
import androidx.compose.runtime.getValue
import androidx.compose.runtime.key
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.ColorFilter
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.graphics.luminance
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalConfiguration
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.semantics.CustomAccessibilityAction
import androidx.compose.ui.semantics.customActions
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextIndent
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.window.Dialog
import androidx.compose.ui.window.DialogProperties
import androidx.compose.ui.zIndex
import kotlinx.coroutines.launch
import wkd.texted.app.BuildConfig
import wkd.texted.app.R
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
import wkd.texted.app.ui.theme.ThemeMode
import java.io.File
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import kotlin.math.roundToInt

private enum class FullScreenPreferencePage {
    NONE,
    VIEWPORT,
    TOOLBAR,
}

fun isValidHexColor(hex: String): Boolean {
    val clean = hex.trim().removePrefix("#")
    return (clean.length == 6 || clean.length == 8) && clean.toLongOrNull(16) != null
}

fun parseHexColor(hex: String, fallback: Color): Color {
    val clean = hex.trim().removePrefix("#")
    if (clean.length != 6 && clean.length != 8) return fallback
    val value = clean.toLongOrNull(16) ?: return fallback
    val argb = if (clean.length == 6) (0xFF000000L or value) else value
    return Color(argb.toInt())
}

fun toolbarActionIcon(id: ToolbarActionId): ImageVector = when (id) {
    ToolbarActionId.UNDO -> AppIcons.Undo
    ToolbarActionId.REDO -> AppIcons.Redo
    ToolbarActionId.TAB -> AppIcons.KeyboardTab
    ToolbarActionId.SELECT -> AppIcons.HighlightAlt
    ToolbarActionId.SELECT_ALL -> AppIcons.SelectAll
    ToolbarActionId.FIND -> AppIcons.Search
    ToolbarActionId.CLIPBOARD -> AppIcons.ContentPaste
    ToolbarActionId.WRAP -> AppIcons.WrapText
    ToolbarActionId.CUT -> AppIcons.ContentCut
    ToolbarActionId.COPY -> AppIcons.ContentCopy
    ToolbarActionId.PASTE -> AppIcons.ContentPaste
    ToolbarActionId.SAVE -> AppIcons.Save
    ToolbarActionId.COLLAPSE -> AppIcons.KeyboardArrowDown
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
private fun M3SegmentedRow(
    options: List<String>,
    selectedIndex: Int,
    onSelect: (Int) -> Unit,
    modifier: Modifier = Modifier,
) {
    SingleChoiceSegmentedButtonRow(modifier = modifier.fillMaxWidth()) {
        options.forEachIndexed { idx, label ->
            val selected = idx == selectedIndex
            SegmentedButton(
                selected = selected,
                onClick = { onSelect(idx) },
                shape = SegmentedButtonDefaults.itemShape(index = idx, count = options.size),
                icon = {},
                colors = SegmentedButtonDefaults.colors(
                    activeContainerColor = MaterialTheme.colorScheme.secondaryContainer,
                    activeContentColor = MaterialTheme.colorScheme.onSecondaryContainer,
                    activeBorderColor = MaterialTheme.colorScheme.outline,
                    inactiveContainerColor = Color.Transparent,
                    inactiveContentColor = MaterialTheme.colorScheme.onSurfaceVariant,
                    inactiveBorderColor = MaterialTheme.colorScheme.outlineVariant,
                ),
            ) {
                Text(
                    text = label,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis,
                    fontWeight = FontWeight.SemiBold,
                )
            }
        }
    }
}

@Composable
private fun PillSelectorRow(
    options: List<String>,
    selectedIndex: Int,
    onSelect: (Int) -> Unit,
    modifier: Modifier = Modifier,
) {
    Row(
        modifier = modifier
            .fillMaxWidth()
            .clip(CircleShape)
            .background(MaterialTheme.colorScheme.surfaceContainerHigh)
            .padding(4.dp),
        horizontalArrangement = Arrangement.spacedBy(4.dp),
    ) {
        options.forEachIndexed { idx, label ->
            val selected = idx == selectedIndex
            Box(
                modifier = Modifier
                    .weight(1f)
                    .height(36.dp)
                    .clip(CircleShape)
                    .background(
                        if (selected) MaterialTheme.colorScheme.primaryContainer else Color.Transparent,
                    )
                    .clickable { onSelect(idx) },
                contentAlignment = Alignment.Center,
            ) {
                Text(
                    text = label,
                    style = MaterialTheme.typography.labelLarge,
                    fontWeight = FontWeight.SemiBold,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis,
                    color = if (selected) {
                        MaterialTheme.colorScheme.onPrimaryContainer
                    } else {
                        MaterialTheme.colorScheme.onSurfaceVariant
                    },
                )
            }
        }
    }
}

@Composable
private fun TonalToggleCard(
    label: String,
    checked: Boolean,
    onCheckedChange: (Boolean) -> Unit,
) {
    Surface(
        shape = RoundedCornerShape(16.dp),
        color = MaterialTheme.colorScheme.surfaceContainer,
        modifier = Modifier
            .fillMaxWidth()
            .clickable { onCheckedChange(!checked) },
    ) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 14.dp, vertical = 10.dp),
            horizontalArrangement = Arrangement.SpaceBetween,
            verticalAlignment = Alignment.CenterVertically,
        ) {
            Text(
                text = label,
                style = MaterialTheme.typography.bodyMedium,
                fontWeight = FontWeight.Medium,
            )
            Switch(checked = checked, onCheckedChange = onCheckedChange)
        }
    }
}

@Composable
fun ClipboardDrawerContent(
    items: List<ClipboardEntry>,
    historyEnabled: Boolean,
    onToggleHistory: (Boolean) -> Unit,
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
    val pinnedCount = remember(sorted) { sorted.count { it.pinned } }
    val pinnedLimitReached = pinnedCount >= TextDocumentEngine.CLIPBOARD_PINNED_LIMIT
    val hasUnpinned = sorted.any { !it.pinned }

    ModalDrawerSheet(
        modifier = Modifier.width(308.dp),
        drawerContainerColor = MaterialTheme.colorScheme.surfaceContainerLow,
        drawerShape = RoundedCornerShape(topEnd = 28.dp, bottomEnd = 28.dp),
    ) {
        Column(
            modifier = Modifier
                .fillMaxHeight()
                .padding(horizontal = 14.dp, vertical = 16.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp),
        ) {
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = 4.dp),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Text(
                    text = "Clipboard",
                    style = MaterialTheme.typography.titleMedium,
                    fontWeight = FontWeight.Bold,
                )
                IconButton(onClick = onClose, modifier = Modifier.size(34.dp)) {
                    Icon(AppIcons.Close, contentDescription = "Close clipboard", modifier = Modifier.size(18.dp))
                }
            }

            TonalToggleCard(
                label = "Save clipboard history",
                checked = historyEnabled,
                onCheckedChange = onToggleHistory,
            )

            if (!historyEnabled) {
                Surface(
                    shape = RoundedCornerShape(16.dp),
                    color = MaterialTheme.colorScheme.surfaceContainer,
                    modifier = Modifier.fillMaxWidth(),
                ) {
                    Column(
                        modifier = Modifier.padding(14.dp),
                        verticalArrangement = Arrangement.spacedBy(5.dp),
                    ) {
                        Text(
                            text = "How Clipboard history works",
                            style = MaterialTheme.typography.titleSmall,
                            fontWeight = FontWeight.SemiBold,
                        )
                        Text(
                            text = "• Saves text you copy, cut, or paste (up to 25 unpinned, 64 KB max each).",
                            fontSize = 13.sp,
                            lineHeight = 18.sp,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                        )
                        Text(
                            text = "• Replaces the oldest unpinned item when full.",
                            fontSize = 13.sp,
                            lineHeight = 18.sp,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                        )
                        Text(
                            text = "• Up to 20 pinned items stay saved; unpinned clear on exit.",
                            fontSize = 13.sp,
                            lineHeight = 18.sp,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                        )
                    }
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
                        shape = RoundedCornerShape(20.dp),
                        color = MaterialTheme.colorScheme.surfaceContainer,
                        modifier = Modifier.fillMaxWidth(),
                    ) {
                        Column(
                            modifier = Modifier.padding(20.dp),
                            horizontalAlignment = Alignment.CenterHorizontally,
                            verticalArrangement = Arrangement.spacedBy(6.dp),
                        ) {
                            Icon(
                                AppIcons.ContentPaste,
                                contentDescription = null,
                                tint = MaterialTheme.colorScheme.primary,
                                modifier = Modifier.size(24.dp),
                            )
                            Text(
                                text = if (historyEnabled) "Nothing saved yet" else "Clipboard history is off",
                                fontSize = 15.sp,
                                fontWeight = FontWeight.SemiBold,
                            )
                            Text(
                                text = if (historyEnabled) {
                                    "Copy or cut text and it will appear here automatically."
                                } else {
                                    "Toggle Save clipboard history above to start saving."
                                },
                                fontSize = 13.sp,
                                lineHeight = 18.sp,
                                color = MaterialTheme.colorScheme.onSurfaceVariant,
                                textAlign = TextAlign.Center,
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
                                    .padding(12.dp),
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
                                        if (entry.truncated) append(" · trunc.")
                                    }
                                    Text(
                                        text = meta,
                                        style = MaterialTheme.typography.labelSmall,
                                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                                    )
                                    Row {
                                        val canTogglePin = entry.pinned || !pinnedLimitReached
                                        IconButton(
                                            onClick = { onTogglePin(entry.id) },
                                            enabled = canTogglePin,
                                            modifier = Modifier.size(30.dp),
                                        ) {
                                            Icon(
                                                AppIcons.PushPin,
                                                contentDescription = if (entry.pinned) "Unpin item" else "Pin item",
                                                tint = when {
                                                    entry.pinned -> MaterialTheme.colorScheme.primary
                                                    !canTogglePin -> MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.35f)
                                                    else -> MaterialTheme.colorScheme.onSurfaceVariant
                                                },
                                                modifier = Modifier.size(16.dp),
                                            )
                                        }
                                        IconButton(
                                            onClick = { onCopy(entry.text) },
                                            modifier = Modifier.size(30.dp),
                                        ) {
                                            Icon(
                                                AppIcons.ContentCopy,
                                                contentDescription = "Copy item",
                                                modifier = Modifier.size(16.dp),
                                            )
                                        }
                                        IconButton(
                                            onClick = { onDelete(entry.id) },
                                            modifier = Modifier.size(30.dp),
                                        ) {
                                            Icon(
                                                AppIcons.Delete,
                                                contentDescription = "Delete item",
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

            if (hasUnpinned) {
                Surface(
                    shape = CircleShape,
                    color = MaterialTheme.colorScheme.secondaryContainer,
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(40.dp)
                        .clip(CircleShape)
                        .clickable { onClearUnpinned() },
                ) {
                    Box(contentAlignment = Alignment.Center) {
                        Text(
                            text = "Clear",
                            style = MaterialTheme.typography.labelLarge,
                            fontWeight = FontWeight.SemiBold,
                            color = MaterialTheme.colorScheme.onSecondaryContainer,
                        )
                    }
                }
            }
        }
    }
}

/**
 * Revamped Preferences bottom sheet matching the clean grouped card layout:
 * - App card: Theme segmented button, conditional Pure black toggle, Automatic backup toggle, Toolbar position segmented button.
 * - More settings card: Viewport & Toolbar rows that open full-screen settings pages.
 */
@Composable
private fun prefsCardColor(): Color {
    val cs = MaterialTheme.colorScheme
    return if (cs.background.luminance() > 0.5f) cs.surfaceContainerLowest else cs.surfaceContainerHigh
}

private fun prefsItemShape(index: Int, count: Int): RoundedCornerShape = when {
    count <= 1 -> RoundedCornerShape(24.dp)
    index == 0 -> RoundedCornerShape(topStart = 20.dp, topEnd = 20.dp, bottomStart = 4.dp, bottomEnd = 4.dp)
    index == count - 1 -> RoundedCornerShape(topStart = 4.dp, topEnd = 4.dp, bottomStart = 20.dp, bottomEnd = 20.dp)
    else -> RoundedCornerShape(4.dp)
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun PreferencesSheet(
    preferences: EditorPreferences,
    hasStoragePermission: Boolean,
    wrapAutoPaused: Boolean = false,
    onToggleWordWrap: ((Boolean) -> Unit)? = null,
    onRequestStoragePermission: () -> Unit,
    onPickDefaultFolder: () -> Unit = {},
    onUpdate: (EditorPreferences) -> Unit,
    onDismiss: () -> Unit,
) {
    val sheetState = rememberModalBottomSheetState(skipPartiallyExpanded = true)
    var fullPage by remember { mutableStateOf(FullScreenPreferencePage.NONE) }
    val maxSheetHeight = (LocalConfiguration.current.screenHeightDp * 0.75f).dp
    val cardColor = prefsCardColor()

    if (fullPage == FullScreenPreferencePage.NONE) {
        ModalBottomSheet(
            onDismissRequest = onDismiss,
            sheetState = sheetState,
            containerColor = MaterialTheme.colorScheme.surfaceContainerLow,
            shape = RoundedCornerShape(topStart = 28.dp, topEnd = 28.dp),
            dragHandle = {
                Box(
                    modifier = Modifier
                        .padding(top = 12.dp, bottom = 8.dp)
                        .width(32.dp)
                        .height(4.dp)
                        .clip(CircleShape)
                        .background(MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.4f)),
                )
            },
        ) {
            Column(
                modifier = Modifier
                    .fillMaxWidth()
                    .heightIn(max = maxSheetHeight)
                    .verticalScroll(rememberScrollState())
                    .padding(horizontal = 16.dp)
                    .padding(bottom = 20.dp),
                verticalArrangement = Arrangement.spacedBy(10.dp),
            ) {
                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .padding(horizontal = 4.dp),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    Text(
                        text = "Preferences",
                        style = MaterialTheme.typography.titleLarge,
                        fontWeight = FontWeight.Bold,
                    )
                    IconButton(onClick = onDismiss, modifier = Modifier.size(36.dp)) {
                        Icon(AppIcons.Close, contentDescription = "Close preferences", modifier = Modifier.size(20.dp))
                    }
                }

                Text(
                    text = "App",
                    style = MaterialTheme.typography.titleSmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                    modifier = Modifier.padding(start = 6.dp),
                )

                val appCount = if (preferences.themeMode == ThemeMode.DARK) 4 else 3
                var appIdx = 0
                Column(verticalArrangement = Arrangement.spacedBy(2.dp)) {
                    Surface(
                        shape = prefsItemShape(appIdx++, appCount),
                        color = cardColor,
                        modifier = Modifier.fillMaxWidth(),
                    ) {
                        Column(
                            modifier = Modifier.padding(horizontal = 16.dp, vertical = 12.dp),
                            verticalArrangement = Arrangement.spacedBy(8.dp),
                        ) {
                            Text(
                                text = "Theme",
                                style = MaterialTheme.typography.titleSmall,
                                fontWeight = FontWeight.SemiBold,
                            )
                            PillSelectorRow(
                                options = ThemeMode.entries.map { it.label },
                                selectedIndex = ThemeMode.entries.indexOf(preferences.themeMode).coerceAtLeast(0),
                                onSelect = { idx -> onUpdate(preferences.copy(themeMode = ThemeMode.entries[idx])) },
                            )
                        }
                    }

                    if (preferences.themeMode == ThemeMode.DARK) {
                        Surface(
                            shape = prefsItemShape(appIdx++, appCount),
                            color = cardColor,
                            modifier = Modifier.fillMaxWidth(),
                        ) {
                            Row(
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .clickable { onUpdate(preferences.copy(pureBlack = !preferences.pureBlack)) }
                                    .padding(horizontal = 16.dp, vertical = 10.dp),
                                horizontalArrangement = Arrangement.SpaceBetween,
                                verticalAlignment = Alignment.CenterVertically,
                            ) {
                                Text(
                                    text = "Pure black",
                                    style = MaterialTheme.typography.titleSmall,
                                    fontWeight = FontWeight.Medium,
                                )
                                Switch(
                                    checked = preferences.pureBlack,
                                    onCheckedChange = { onUpdate(preferences.copy(pureBlack = it)) },
                                )
                            }
                        }
                    }

                    Surface(
                        shape = prefsItemShape(appIdx++, appCount),
                        color = cardColor,
                        modifier = Modifier.fillMaxWidth(),
                    ) {
                        Row(
                            modifier = Modifier
                                .fillMaxWidth()
                                .clickable { onUpdate(preferences.copy(autoBackup = !preferences.autoBackup)) }
                                .padding(horizontal = 16.dp, vertical = 10.dp),
                            horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically,
                        ) {
                            Text(
                                text = "Automatic backup",
                                style = MaterialTheme.typography.titleSmall,
                                fontWeight = FontWeight.Medium,
                            )
                            Switch(
                                checked = preferences.autoBackup,
                                onCheckedChange = { onUpdate(preferences.copy(autoBackup = it)) },
                            )
                        }
                    }

                    Surface(
                        shape = prefsItemShape(appIdx, appCount),
                        color = cardColor,
                        modifier = Modifier.fillMaxWidth(),
                    ) {
                        Column(
                            modifier = Modifier.padding(horizontal = 16.dp, vertical = 12.dp),
                            verticalArrangement = Arrangement.spacedBy(8.dp),
                        ) {
                            Text(
                                text = "Toolbar position",
                                style = MaterialTheme.typography.titleSmall,
                                fontWeight = FontWeight.SemiBold,
                            )
                            M3SegmentedRow(
                                options = ToolbarMode.entries.map { it.label },
                                selectedIndex = ToolbarMode.entries.indexOf(preferences.toolbarMode).coerceAtLeast(0),
                                onSelect = { idx -> onUpdate(preferences.copy(toolbarMode = ToolbarMode.entries[idx])) },
                            )
                        }
                    }
                }

                Spacer(Modifier.height(2.dp))

                Text(
                    text = "More settings",
                    style = MaterialTheme.typography.titleSmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                    modifier = Modifier.padding(start = 6.dp),
                )

                Column(verticalArrangement = Arrangement.spacedBy(2.dp)) {
                    Surface(
                        shape = prefsItemShape(0, 2),
                        color = cardColor,
                        modifier = Modifier.fillMaxWidth(),
                    ) {
                        MoreSettingsRow(
                            icon = AppIcons.Article,
                            label = "Viewport",
                            onClick = { fullPage = FullScreenPreferencePage.VIEWPORT },
                        )
                    }
                    Surface(
                        shape = prefsItemShape(1, 2),
                        color = cardColor,
                        modifier = Modifier.fillMaxWidth(),
                    ) {
                        MoreSettingsRow(
                            icon = AppIcons.Toolbar,
                            label = "Toolbar",
                            onClick = { fullPage = FullScreenPreferencePage.TOOLBAR },
                        )
                    }
                }

                val folderSubtitle = preferences.defaultSaveFolder
                    .takeIf { it.isNotBlank() }
                    ?.let { File(it).name.ifEmpty { it } }
                    ?: "Documents"
                Surface(
                    shape = RoundedCornerShape(24.dp),
                    color = cardColor,
                    modifier = Modifier.fillMaxWidth(),
                ) {
                    Row(
                        modifier = Modifier
                            .fillMaxWidth()
                            .clickable { onPickDefaultFolder() }
                            .padding(horizontal = 16.dp, vertical = 14.dp),
                        verticalAlignment = Alignment.CenterVertically,
                        horizontalArrangement = Arrangement.spacedBy(14.dp),
                    ) {
                        Icon(
                            imageVector = AppIcons.Folder,
                            contentDescription = null,
                            tint = MaterialTheme.colorScheme.onSurfaceVariant,
                            modifier = Modifier.size(22.dp),
                        )
                        Text(
                            text = "Default save folder",
                            style = MaterialTheme.typography.titleSmall,
                            fontWeight = FontWeight.Medium,
                            modifier = Modifier.weight(1f),
                        )
                        Text(
                            text = folderSubtitle,
                            style = MaterialTheme.typography.bodySmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                            maxLines = 1,
                            overflow = TextOverflow.Ellipsis,
                            modifier = Modifier.padding(end = 2.dp),
                        )
                        Icon(
                            imageVector = AppIcons.ChevronRight,
                            contentDescription = null,
                            tint = MaterialTheme.colorScheme.onSurfaceVariant,
                            modifier = Modifier.size(20.dp),
                        )
                    }
                }

                if (!hasStoragePermission) {
                    Surface(
                        shape = RoundedCornerShape(24.dp),
                        color = cardColor,
                        modifier = Modifier.fillMaxWidth(),
                    ) {
                        Row(
                            modifier = Modifier
                                .fillMaxWidth()
                                .clickable { onRequestStoragePermission() }
                                .padding(horizontal = 16.dp, vertical = 12.dp),
                            horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically,
                        ) {
                            Column(modifier = Modifier.weight(1f)) {
                                Text(
                                    text = "Storage access",
                                    style = MaterialTheme.typography.titleSmall,
                                    fontWeight = FontWeight.Medium,
                                )
                                Text(
                                    text = "Needed for large files and ~ backups",
                                    style = MaterialTheme.typography.bodySmall,
                                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                                )
                            }
                            TextButton(onClick = onRequestStoragePermission) {
                                Text("Allow")
                            }
                        }
                    }
                }
            }
        }
    } else {
        Dialog(
            onDismissRequest = { fullPage = FullScreenPreferencePage.NONE },
            properties = DialogProperties(usePlatformDefaultWidth = false),
        ) {
            Scaffold(
                containerColor = MaterialTheme.colorScheme.surface,
                topBar = {
                    TopAppBar(
                        title = {
                            Text(
                                text = if (fullPage == FullScreenPreferencePage.VIEWPORT) "Viewport" else "Toolbar",
                                fontWeight = FontWeight.Bold,
                            )
                        },
                        navigationIcon = {
                            IconButton(onClick = { fullPage = FullScreenPreferencePage.NONE }) {
                                Icon(AppIcons.ArrowBack, contentDescription = "Back to Preferences")
                            }
                        },
                        colors = TopAppBarDefaults.topAppBarColors(
                            containerColor = MaterialTheme.colorScheme.surfaceContainerLow,
                        ),
                    )
                },
            ) { innerPadding ->
                Column(
                    modifier = Modifier
                        .fillMaxSize()
                        .padding(innerPadding)
                        .verticalScroll(rememberScrollState())
                        .padding(horizontal = 20.dp, vertical = 16.dp),
                    verticalArrangement = Arrangement.spacedBy(14.dp),
                ) {
                    if (fullPage == FullScreenPreferencePage.VIEWPORT) {
                        ViewportPreferencesContent(
                            preferences = preferences,
                            wrapAutoPaused = wrapAutoPaused,
                            onToggleWordWrap = onToggleWordWrap,
                            onUpdate = onUpdate,
                        )
                    } else {
                        ToolbarPreferencesContent(preferences, onUpdate)
                    }
                }
            }
        }
    }
}

@Composable
private fun MoreSettingsRow(
    icon: ImageVector,
    label: String,
    onClick: () -> Unit,
) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .clickable(onClick = onClick)
            .padding(horizontal = 16.dp, vertical = 14.dp),
        verticalAlignment = Alignment.CenterVertically,
        horizontalArrangement = Arrangement.spacedBy(14.dp),
    ) {
        Icon(
            imageVector = icon,
            contentDescription = null,
            tint = MaterialTheme.colorScheme.onSurfaceVariant,
            modifier = Modifier.size(22.dp),
        )
        Text(
            text = label,
            style = MaterialTheme.typography.titleSmall,
            fontWeight = FontWeight.Medium,
            modifier = Modifier.weight(1f),
        )
        Icon(
            imageVector = AppIcons.ChevronRight,
            contentDescription = null,
            tint = MaterialTheme.colorScheme.onSurfaceVariant,
            modifier = Modifier.size(20.dp),
        )
    }
}

@Composable
private fun ViewportPreferencesContent(
    preferences: EditorPreferences,
    wrapAutoPaused: Boolean,
    onToggleWordWrap: ((Boolean) -> Unit)?,
    onUpdate: (EditorPreferences) -> Unit,
) {
    Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
        Text(
            text = "Font family",
            style = MaterialTheme.typography.labelMedium,
            color = MaterialTheme.colorScheme.onSurfaceVariant,
        )
        M3SegmentedRow(
            options = ViewportFont.entries.map { it.label },
            selectedIndex = ViewportFont.entries.indexOf(preferences.fontFamily).coerceAtLeast(0),
            onSelect = { idx -> onUpdate(preferences.copy(fontFamily = ViewportFont.entries[idx])) },
        )
    }

    Surface(
        shape = RoundedCornerShape(18.dp),
        color = MaterialTheme.colorScheme.surfaceContainer,
        modifier = Modifier.fillMaxWidth(),
    ) {
        Column(modifier = Modifier.padding(horizontal = 16.dp, vertical = 12.dp)) {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
            ) {
                Text("Font size", style = MaterialTheme.typography.bodyMedium, fontWeight = FontWeight.Medium)
                Text(
                    "${preferences.fontSizeSp} sp",
                    style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                )
            }
            Slider(
                value = preferences.fontSizeSp.toFloat(),
                onValueChange = { onUpdate(preferences.copy(fontSizeSp = it.roundToInt().coerceIn(10, 24))) },
                valueRange = 10f..24f,
                steps = 13,
            )
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
            ) {
                Text("Line height", style = MaterialTheme.typography.bodyMedium, fontWeight = FontWeight.Medium)
                Text(
                    "%.2f×".format(preferences.lineHeight),
                    style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                )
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
    }

    Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
        Text(
            text = "Viewport theme",
            style = MaterialTheme.typography.labelMedium,
            color = MaterialTheme.colorScheme.onSurfaceVariant,
        )
        M3SegmentedRow(
            options = ViewportThemeMode.entries.map { it.label },
            selectedIndex = ViewportThemeMode.entries.indexOf(preferences.viewportThemeMode).coerceAtLeast(0),
            onSelect = { idx ->
                onUpdate(preferences.copy(viewportThemeMode = ViewportThemeMode.entries[idx]))
            },
        )
        if (preferences.viewportThemeMode == ViewportThemeMode.CUSTOM) {
            Surface(
                shape = RoundedCornerShape(18.dp),
                color = MaterialTheme.colorScheme.surfaceContainer,
                modifier = Modifier.fillMaxWidth(),
            ) {
                Column(
                    modifier = Modifier.padding(14.dp),
                    verticalArrangement = Arrangement.spacedBy(10.dp),
                ) {
                    val previewBg = parseHexColor(preferences.customBgHex, MaterialTheme.colorScheme.surfaceContainerLowest)
                    val previewFg = parseHexColor(preferences.customFgHex, MaterialTheme.colorScheme.onSurface)
                    Surface(
                        shape = RoundedCornerShape(12.dp),
                        color = previewBg,
                        modifier = Modifier
                            .fillMaxWidth()
                            .border(1.dp, MaterialTheme.colorScheme.outlineVariant, RoundedCornerShape(12.dp)),
                    ) {
                        Text(
                            text = "1  Sample preview text",
                            style = MaterialTheme.typography.bodySmall.copy(
                                fontFamily = FontFamily.Monospace,
                                color = previewFg,
                            ),
                            modifier = Modifier.padding(horizontal = 10.dp, vertical = 8.dp),
                        )
                    }
                    HexColorField(
                        label = "Background hex",
                        value = preferences.customBgHex,
                        onValueChange = { onUpdate(preferences.copy(customBgHex = it)) },
                    )
                    HexColorField(
                        label = "Text hex",
                        value = preferences.customFgHex,
                        onValueChange = { onUpdate(preferences.copy(customFgHex = it)) },
                    )
                    HexColorField(
                        label = "Selection hex",
                        value = preferences.customSelectionHex,
                        onValueChange = { onUpdate(preferences.copy(customSelectionHex = it)) },
                    )
                }
            }
        }
    }

    Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
        Text(
            text = "Tab key width",
            style = MaterialTheme.typography.labelMedium,
            color = MaterialTheme.colorScheme.onSurfaceVariant,
        )
        M3SegmentedRow(
            options = TabMode.entries.map { it.label },
            selectedIndex = TabMode.entries.indexOf(preferences.tabMode).coerceAtLeast(0),
            onSelect = { idx -> onUpdate(preferences.copy(tabMode = TabMode.entries[idx])) },
        )
    }

    val toggleCardColor = prefsCardColor()
    Column(verticalArrangement = Arrangement.spacedBy(2.dp)) {
        Surface(
            shape = prefsItemShape(0, 4),
            color = toggleCardColor,
            modifier = Modifier.fillMaxWidth(),
        ) {
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .clickable { onUpdate(preferences.copy(showLineNumbers = !preferences.showLineNumbers)) }
                    .padding(horizontal = 16.dp, vertical = 10.dp),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Text("Show line numbers", style = MaterialTheme.typography.bodyMedium, fontWeight = FontWeight.Medium)
                Switch(
                    checked = preferences.showLineNumbers,
                    onCheckedChange = { onUpdate(preferences.copy(showLineNumbers = it)) },
                )
            }
        }
        val shownWrap = preferences.wordWrap && !wrapAutoPaused
        val setWrap: (Boolean) -> Unit = { next ->
            if (onToggleWordWrap != null) {
                onToggleWordWrap(next)
            } else {
                onUpdate(preferences.copy(wordWrap = next))
            }
        }
        Surface(
            shape = prefsItemShape(1, 4),
            color = toggleCardColor,
            modifier = Modifier.fillMaxWidth(),
        ) {
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .clickable { setWrap(!shownWrap) }
                    .padding(horizontal = 16.dp, vertical = 10.dp),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Column(modifier = Modifier.weight(1f)) {
                    Text("Word wrap", style = MaterialTheme.typography.bodyMedium, fontWeight = FontWeight.Medium)
                    if (wrapAutoPaused) {
                        Text(
                            text = "Paused for files ≥ 5 MB · Turn on to override",
                            style = MaterialTheme.typography.labelSmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                        )
                    }
                }
                Switch(
                    checked = shownWrap,
                    onCheckedChange = setWrap,
                )
            }
        }
        Surface(
            shape = prefsItemShape(2, 4),
            color = toggleCardColor,
            modifier = Modifier.fillMaxWidth(),
        ) {
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .clickable { onUpdate(preferences.copy(rowUnderline = !preferences.rowUnderline)) }
                    .padding(horizontal = 16.dp, vertical = 10.dp),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Text("Row underline", style = MaterialTheme.typography.bodyMedium, fontWeight = FontWeight.Medium)
                Switch(
                    checked = preferences.rowUnderline,
                    onCheckedChange = { onUpdate(preferences.copy(rowUnderline = it)) },
                )
            }
        }
        Surface(
            shape = prefsItemShape(3, 4),
            color = toggleCardColor,
            modifier = Modifier.fillMaxWidth(),
        ) {
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = 16.dp, vertical = 10.dp),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Text(
                    text = "Syntax highlighting",
                    style = MaterialTheme.typography.bodyMedium,
                    fontWeight = FontWeight.Medium,
                    color = MaterialTheme.colorScheme.onSurface.copy(alpha = 0.45f),
                )
                Switch(
                    checked = false,
                    onCheckedChange = null,
                    enabled = false,
                )
            }
        }
    }
}

@Composable
private fun HexColorField(
    label: String,
    value: String,
    onValueChange: (String) -> Unit,
) {
    val valid = isValidHexColor(value)
    val swatch = parseHexColor(value, Color.Transparent)
    OutlinedTextField(
        value = value,
        onValueChange = { next ->
            if (next.length <= 9) onValueChange(next)
        },
        label = { Text(label) },
        singleLine = true,
        isError = !valid,
        leadingIcon = {
            Box(
                modifier = Modifier
                    .size(18.dp)
                    .clip(CircleShape)
                    .background(swatch)
                    .border(1.dp, MaterialTheme.colorScheme.outlineVariant, CircleShape),
            )
        },
        supportingText = if (!valid) {
            { Text("Use #RRGGBB format") }
        } else {
            null
        },
        shape = RoundedCornerShape(14.dp),
        modifier = Modifier.fillMaxWidth(),
    )
}

@Composable
private fun ToolbarPreferencesContent(
    preferences: EditorPreferences,
    onUpdate: (EditorPreferences) -> Unit,
) {
    Text(
        text = "Drag the handle to reorder or toggle buttons below.",
        style = MaterialTheme.typography.bodySmall,
        color = MaterialTheme.colorScheme.onSurfaceVariant,
    )

    val density = LocalDensity.current
    val rowHeightPx = with(density) { 58.dp.toPx() }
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
                    shape = RoundedCornerShape(16.dp),
                    color = if (isDragging) MaterialTheme.colorScheme.surfaceContainerHighest
                    else MaterialTheme.colorScheme.surfaceContainer,
                    tonalElevation = if (isDragging) 4.dp else 0.dp,
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(52.dp)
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
                            .padding(horizontal = 12.dp),
                        verticalAlignment = Alignment.CenterVertically,
                        horizontalArrangement = Arrangement.spacedBy(10.dp),
                    ) {
                        Icon(
                            imageVector = AppIcons.DragHandle,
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
                            modifier = Modifier.size(20.dp),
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
fun StoragePermissionDialog(
    onAllow: () -> Unit,
    onDismiss: () -> Unit,
) {
    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("Storage access") },
        text = {
            Text(
                "textEd works completely offline with no internet permission. Allowing storage access lets you open large files directly and save ~ backups next to them."
            )
        },
        dismissButton = {
            TextButton(onClick = onDismiss) { Text("Not now") }
        },
        confirmButton = {
            Button(onClick = onAllow) { Text("Allow") }
        },
    )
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
                Icon(AppIcons.History, contentDescription = null)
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
                                    AppIcons.Description,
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
                                        AppIcons.PushPin,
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
                                        AppIcons.Close,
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
    wordCount: Long,
    charCount: Long,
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
            Column(
                modifier = Modifier.verticalScroll(rememberScrollState()),
                verticalArrangement = Arrangement.spacedBy(10.dp),
            ) {
                rows.forEach { (label, value) ->
                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.SpaceBetween,
                    ) {
                        Text(
                            label,
                            style = MaterialTheme.typography.bodyMedium,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                        )
                        Spacer(Modifier.width(12.dp))
                        Text(
                            value,
                            style = MaterialTheme.typography.bodyMedium,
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
                shape = RoundedCornerShape(14.dp),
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
    quitting: Boolean = false,
    onSaveAndContinue: () -> Unit,
    onDiscardAndContinue: () -> Unit,
    onCancel: () -> Unit,
) {
    AlertDialog(
        onDismissRequest = onCancel,
        title = { Text("Unsaved changes") },
        text = {
            Text(
                if (quitting) "Save changes to $fileName before closing textEd?"
                else "Save changes to $fileName before continuing?"
            )
        },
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
            TextButton(onClick = onReadOnly) { Text("Open read only") }
        },
        dismissButton = {
            Row {
                TextButton(onClick = onCancel) { Text("Cancel") }
                TextButton(onClick = onEditAnyway) { Text("Edit anyway") }
            }
        },
    )
}

@Composable
fun SaveConfirmDialog(
    fileName: String,
    autoBackupActive: Boolean,
    hasStoragePermission: Boolean,
    onConfirm: () -> Unit,
    onDismiss: () -> Unit,
) {
    val note = when {
        autoBackupActive && hasStoragePermission ->
            "This will overwrite $fileName and keep the previous version as ${TextDocumentEngine.getBackupFileName(fileName)}."
        autoBackupActive && !hasStoragePermission ->
            "This will overwrite $fileName. Backup (~) will be skipped without storage access."
        else ->
            "This will overwrite $fileName with your latest edits."
    }
    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("Save file?") },
        text = { Text(note) },
        dismissButton = {
            TextButton(onClick = onDismiss) { Text("Cancel") }
        },
        confirmButton = {
            Button(onClick = onConfirm) { Text("Save") }
        },
    )
}

@Composable
fun SaveAsFilenameDialog(
    initialName: String,
    onConfirm: (String) -> Unit,
    onDismiss: () -> Unit,
) {
    var nameInput by remember(initialName) { mutableStateOf(initialName) }
    val cleanName = nameInput
        .replace(Regex("[\\\\/:*?\"<>|\\u0000-\\u001F]"), " ")
        .replace(Regex("\\s+"), " ")
        .trim(' ', '.')
    val valid = cleanName.isNotEmpty()
    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("Save as") },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                OutlinedTextField(
                    value = nameInput,
                    onValueChange = { nameInput = it },
                    label = { Text("File name") },
                    singleLine = true,
                    isError = !valid,
                    shape = RoundedCornerShape(14.dp),
                    modifier = Modifier.fillMaxWidth(),
                )
                Text(
                    text = "Next, choose where to save the file.",
                    style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                )
            }
        },
        dismissButton = {
            TextButton(onClick = onDismiss) { Text("Cancel") }
        },
        confirmButton = {
            Button(
                enabled = valid,
                onClick = {
                    val finalName = if (cleanName.contains('.')) cleanName else "$cleanName.txt"
                    onConfirm(finalName)
                },
            ) {
                Text("Continue")
            }
        },
    )
}

@Composable
fun ClipboardOptInDialog(
    onTurnOn: () -> Unit,
    onNotNow: (dontShowAgain: Boolean) -> Unit,
) {
    var dontShowAgain by remember { mutableStateOf(false) }
    AlertDialog(
        onDismissRequest = { onNotNow(dontShowAgain) },
        title = { Text("Turn on Clipboard?") },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                Text(
                    text = "Saves text you copy, cut, or paste while open. Keeps up to 25 unpinned items and up to 20 pinned items, capped at 64 KB each.",
                    style = MaterialTheme.typography.bodyMedium,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                )
                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .clip(RoundedCornerShape(8.dp))
                        .clickable { dontShowAgain = !dontShowAgain }
                        .padding(vertical = 2.dp),
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    Checkbox(
                        checked = dontShowAgain,
                        onCheckedChange = { dontShowAgain = it },
                    )
                    Text(
                        text = "Don't show again",
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurface,
                    )
                }
            }
        },
        dismissButton = {
            TextButton(onClick = { onNotNow(dontShowAgain) }) { Text("Not now") }
        },
        confirmButton = {
            Button(onClick = onTurnOn) { Text("Turn on") }
        },
    )
}

private fun resolveQuickFolders(defaultFolder: String, context: android.content.Context): List<Pair<String, File>> {
    val root = Environment.getExternalStorageDirectory()
    val list = mutableListOf<Pair<String, File>>()
    if (defaultFolder.isNotBlank()) {
        val df = File(defaultFolder)
        if (df.exists() && df.isDirectory) {
            list.add("Default (${df.name.ifEmpty { df.path }})" to df)
        }
    }
    val docs = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS)
    if (docs != null) list.add("Documents" to docs)
    val downloads = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS)
    if (downloads != null) list.add("Downloads" to downloads)
    list.add("Internal storage" to root)
    runCatching {
        context.getExternalFilesDirs(null)?.forEach { appDir ->
            if (appDir != null) {
                val path = appDir.absolutePath
                val androidIdx = path.indexOf("/Android/")
                if (androidIdx > 0) {
                    val volRoot = File(path.substring(0, androidIdx))
                    if (volRoot.absolutePath != root.absolutePath && volRoot.exists()) {
                        list.add("SD card (${volRoot.name})" to volRoot)
                    }
                }
            }
        }
    }
    return list.distinctBy { it.second.absolutePath }
}

private fun sanitizeFileName(raw: String): String = raw
    .replace(Regex("[\\\\/:*?\"<>|\\u0000-\\u001F]"), " ")
    .replace(Regex("\\s+"), " ")
    .trim(' ', '.')

@Composable
fun SaveAsBrowserDialog(
    initialFolder: String,
    initialName: String,
    initialEncoding: EncodingOption,
    initialLineBreak: LineBreakStyle,
    autoBackupActive: Boolean,
    onSaveToFile: (File, EncodingOption, LineBreakStyle) -> Unit,
    onUseSystemPicker: (String) -> Unit,
    onDismiss: () -> Unit,
) {
    val context = LocalContext.current
    val storageRoot = remember { Environment.getExternalStorageDirectory() }
    val dateFmt = remember { SimpleDateFormat("yyyy/MM/dd HH:mm", Locale.getDefault()) }
    val quickFolders = remember(initialFolder) { resolveQuickFolders(initialFolder, context) }

    val startDir = remember(initialFolder) {
        val candidate = if (initialFolder.isNotBlank()) File(initialFolder) else {
            Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS)
        }
        when {
            candidate != null && candidate.exists() && candidate.isDirectory -> candidate
            else -> storageRoot
        }
    }

    var currentPath by rememberSaveable(initialFolder) { mutableStateOf(startDir.absolutePath) }
    val currentDir = remember(currentPath) {
        File(currentPath).takeIf { it.exists() && it.isDirectory } ?: storageRoot
    }
    var refreshTick by remember { mutableIntStateOf(0) }
    var nameInput by remember(initialName) { mutableStateOf(initialName) }
    var selectedEncoding by remember(initialEncoding) { mutableStateOf(initialEncoding) }
    var selectedLineBreak by remember(initialLineBreak) { mutableStateOf(initialLineBreak) }

    var pathMenuOpen by remember { mutableStateOf(false) }
    var charsetMenuOpen by remember { mutableStateOf(false) }
    var lineBreakMenuOpen by remember { mutableStateOf(false) }
    var showNewFolder by remember { mutableStateOf(false) }
    var newFolderName by remember { mutableStateOf("") }
    var pendingOverwriteFile by remember { mutableStateOf<File?>(null) }

    val listState = rememberLazyListState()
    val scope = rememberCoroutineScope()

    val cleanName = sanitizeFileName(nameInput)
    val finalName = if (cleanName.contains('.')) cleanName else "$cleanName.txt"
    val validName = cleanName.isNotEmpty()

    val entries = remember(currentDir.absolutePath, refreshTick) {
        val raw = runCatching { currentDir.listFiles()?.toList().orEmpty() }.getOrDefault(emptyList())
        val dirs = raw.filter { it.isDirectory && !it.name.startsWith(".") }
            .sortedBy { it.name.lowercase(Locale.getDefault()) }
        val files = raw.filter { it.isFile && !it.name.startsWith(".") }
            .sortedBy { it.name.lowercase(Locale.getDefault()) }
        dirs + files
    }

    val showParentRow = remember(currentDir.absolutePath) {
        val parent = currentDir.parentFile
        parent != null && currentDir.absolutePath != storageRoot.absolutePath && parent.canRead()
    }

    val lineBreakOptions = remember {
        listOf(LineBreakStyle.LF, LineBreakStyle.CRLF, LineBreakStyle.CR)
    }

    Dialog(
        onDismissRequest = onDismiss,
        properties = DialogProperties(usePlatformDefaultWidth = false),
    ) {
        Surface(
            shape = RoundedCornerShape(28.dp),
            color = MaterialTheme.colorScheme.surfaceContainerLow,
            tonalElevation = 6.dp,
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 20.dp, vertical = 20.dp)
                .fillMaxHeight(0.84f),
        ) {
            Column(modifier = Modifier.fillMaxSize()) {
                // Header: clickable path dropdown (scaled 20dp dialog margin)
                Surface(
                    color = MaterialTheme.colorScheme.surfaceContainer,
                    modifier = Modifier.fillMaxWidth(),
                ) {
                    Box(
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(start = 20.dp, end = 20.dp, top = 20.dp, bottom = 14.dp),
                    ) {
                        Row(
                            modifier = Modifier
                                .fillMaxWidth()
                                .clip(RoundedCornerShape(12.dp))
                                .clickable { pathMenuOpen = true }
                                .padding(horizontal = 8.dp, vertical = 6.dp),
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.SpaceBetween,
                        ) {
                            Text(
                                text = currentDir.absolutePath,
                                style = MaterialTheme.typography.titleSmall,
                                fontWeight = FontWeight.SemiBold,
                                maxLines = 1,
                                overflow = TextOverflow.Ellipsis,
                                modifier = Modifier.weight(1f),
                            )
                            Icon(
                                imageVector = AppIcons.KeyboardArrowDown,
                                contentDescription = "Choose folder",
                                modifier = Modifier.size(20.dp),
                            )
                        }
                        DropdownMenu(
                            expanded = pathMenuOpen,
                            onDismissRequest = { pathMenuOpen = false },
                        ) {
                            quickFolders.forEach { (label, dir) ->
                                DropdownMenuItem(
                                    text = { Text(label) },
                                    leadingIcon = { Icon(AppIcons.Folder, contentDescription = null, modifier = Modifier.size(18.dp)) },
                                    onClick = {
                                        pathMenuOpen = false
                                        if (!dir.exists()) runCatching { dir.mkdirs() }
                                        currentPath = dir.absolutePath
                                        scope.launch { listState.scrollToItem(0) }
                                    },
                                )
                            }
                            HorizontalDivider()
                            DropdownMenuItem(
                                text = { Text("System file picker") },
                                leadingIcon = { Icon(AppIcons.FolderOpen, contentDescription = null, modifier = Modifier.size(18.dp)) },
                                onClick = {
                                    pathMenuOpen = false
                                    onUseSystemPicker(if (validName) finalName else "untitled.txt")
                                },
                            )
                        }
                    }
                }

                HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant.copy(alpha = 0.6f))

                // File & folder list with draggable vertical scrollbar
                BoxWithConstraints(
                    modifier = Modifier
                        .weight(1f)
                        .fillMaxWidth()
                        .background(MaterialTheme.colorScheme.surfaceContainerLowest),
                ) {
                    val density = LocalDensity.current
                    val listHeightPx = with(density) { maxHeight.toPx() }
                    val totalRowCount = (if (showParentRow) 1 else 0) + entries.size

                    val showScrollbar by remember(totalRowCount) {
                        derivedStateOf {
                            val visible = listState.layoutInfo.visibleItemsInfo.size
                            totalRowCount > visible && visible > 0
                        }
                    }

                    val scrollMetrics by remember(totalRowCount) {
                        derivedStateOf {
                            val info = listState.layoutInfo
                            val visible = info.visibleItemsInfo
                            if (visible.isEmpty() || totalRowCount <= visible.size) {
                                0f to 1f
                            } else {
                                val avgItemPx = visible.sumOf { it.size }.toFloat() / visible.size
                                val firstIndex = listState.firstVisibleItemIndex
                                val firstOffset = listState.firstVisibleItemScrollOffset
                                val totalPx = (totalRowCount * avgItemPx).coerceAtLeast(1f)
                                val scrolledPx = (firstIndex * avgItemPx + firstOffset).coerceAtLeast(0f)
                                val maxScrollPx = (totalPx - listHeightPx).coerceAtLeast(1f)
                                val progress = (scrolledPx / maxScrollPx).coerceIn(0f, 1f)
                                val thumbFraction = (listHeightPx / totalPx).coerceIn(0.10f, 0.85f)
                                progress to thumbFraction
                            }
                        }
                    }

                    LazyColumn(
                        state = listState,
                        modifier = Modifier.fillMaxSize(),
                    ) {
                        val parent = currentDir.parentFile
                        if (showParentRow && parent != null) {
                            item(key = "__parent__") {
                                Row(
                                    modifier = Modifier
                                        .fillMaxWidth()
                                        .clickable {
                                            currentPath = parent.absolutePath
                                            scope.launch { listState.scrollToItem(0) }
                                        }
                                        .padding(start = 20.dp, end = if (showScrollbar) 24.dp else 20.dp, top = 11.dp, bottom = 11.dp),
                                    verticalAlignment = Alignment.CenterVertically,
                                    horizontalArrangement = Arrangement.spacedBy(12.dp),
                                ) {
                                    Icon(
                                        imageVector = AppIcons.Folder,
                                        contentDescription = null,
                                        tint = MaterialTheme.colorScheme.primary,
                                        modifier = Modifier.size(22.dp),
                                    )
                                    Text(
                                        text = "..",
                                        style = MaterialTheme.typography.bodyMedium,
                                        fontWeight = FontWeight.Medium,
                                    )
                                }
                                HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant.copy(alpha = 0.35f))
                            }
                        }

                        if (entries.isEmpty()) {
                            item(key = "__empty__") {
                                Box(
                                    modifier = Modifier
                                        .fillMaxWidth()
                                        .padding(horizontal = 20.dp, vertical = 36.dp),
                                    contentAlignment = Alignment.Center,
                                ) {
                                    Text(
                                        text = "Empty folder",
                                        style = MaterialTheme.typography.bodySmall,
                                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                                    )
                                }
                            }
                        } else {
                            items(entries, key = { it.absolutePath }) { entry ->
                                val modified = remember(entry.absolutePath, refreshTick) {
                                    runCatching { dateFmt.format(Date(entry.lastModified())) }.getOrDefault("")
                                }
                                Row(
                                    modifier = Modifier
                                        .fillMaxWidth()
                                        .clickable {
                                            if (entry.isDirectory) {
                                                currentPath = entry.absolutePath
                                                scope.launch { listState.scrollToItem(0) }
                                            } else {
                                                nameInput = entry.name
                                            }
                                        }
                                        .padding(start = 20.dp, end = if (showScrollbar) 24.dp else 20.dp, top = 10.dp, bottom = 10.dp),
                                    verticalAlignment = Alignment.CenterVertically,
                                    horizontalArrangement = Arrangement.spacedBy(12.dp),
                                ) {
                                    Icon(
                                        imageVector = if (entry.isDirectory) AppIcons.Folder else AppIcons.Description,
                                        contentDescription = null,
                                        tint = if (entry.isDirectory) {
                                            MaterialTheme.colorScheme.primary
                                        } else {
                                            MaterialTheme.colorScheme.onSurfaceVariant
                                        },
                                        modifier = Modifier.size(22.dp),
                                    )
                                    Column(modifier = Modifier.weight(1f)) {
                                        Text(
                                            text = entry.name,
                                            style = MaterialTheme.typography.bodyMedium,
                                            maxLines = 1,
                                            overflow = TextOverflow.Ellipsis,
                                        )
                                        if (modified.isNotEmpty()) {
                                            Text(
                                                text = modified,
                                                fontSize = 11.sp,
                                                color = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.72f),
                                            )
                                        }
                                    }
                                }
                                HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant.copy(alpha = 0.30f))
                            }
                        }
                    }

                    if (showScrollbar && listHeightPx > 0f) {
                        val (progress, thumbFraction) = scrollMetrics
                        val verticalPadPx = with(density) { 8.dp.toPx() }
                        val trackHeightPx = (listHeightPx - verticalPadPx * 2f).coerceAtLeast(1f)
                        val minThumbPx = with(density) { 32.dp.toPx() }
                        val thumbHeightPx = (trackHeightPx * thumbFraction).coerceIn(minThumbPx, trackHeightPx)
                        val maxThumbOffsetPx = (trackHeightPx - thumbHeightPx).coerceAtLeast(0f)
                        val thumbOffsetPx = (progress * maxThumbOffsetPx).roundToInt()

                        Box(
                            modifier = Modifier
                                .align(Alignment.CenterEnd)
                                .fillMaxHeight()
                                .width(20.dp)
                                .padding(vertical = 8.dp, horizontal = 4.dp)
                                .pointerInput(totalRowCount) {
                                    detectVerticalDragGestures { change, _ ->
                                        change.consume()
                                        if (totalRowCount <= 1) return@detectVerticalDragGestures
                                        val frac = (change.position.y / trackHeightPx).coerceIn(0f, 1f)
                                        val targetIdx = (frac * (totalRowCount - 1)).roundToInt().coerceIn(0, totalRowCount - 1)
                                        scope.launch { listState.scrollToItem(targetIdx) }
                                    }
                                },
                        ) {
                            Box(
                                modifier = Modifier
                                    .align(Alignment.TopEnd)
                                    .offset { IntOffset(0, thumbOffsetPx) }
                                    .width(4.dp)
                                    .height(with(density) { thumbHeightPx.toDp() })
                                    .clip(CircleShape)
                                    .background(MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.38f)),
                            )
                        }
                    }
                }

                HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant.copy(alpha = 0.6f))

                // Bottom form: Name, Charset, LineBreak + action buttons (scaled 20dp margins, 14dp/20dp gaps)
                Surface(
                    color = MaterialTheme.colorScheme.surfaceContainerLow,
                    modifier = Modifier.fillMaxWidth(),
                ) {
                    Column(
                        modifier = Modifier.padding(start = 20.dp, end = 20.dp, top = 14.dp, bottom = 20.dp),
                        verticalArrangement = Arrangement.spacedBy(8.dp),
                    ) {
                        Row(
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.spacedBy(10.dp),
                        ) {
                            Text(
                                text = "Name",
                                style = MaterialTheme.typography.bodyMedium,
                                fontWeight = FontWeight.Medium,
                                modifier = Modifier.width(74.dp),
                            )
                            OutlinedTextField(
                                value = nameInput,
                                onValueChange = { nameInput = it },
                                singleLine = true,
                                isError = !validName,
                                shape = RoundedCornerShape(14.dp),
                                modifier = Modifier.weight(1f),
                            )
                        }

                        Row(
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.spacedBy(10.dp),
                        ) {
                            Text(
                                text = "Charset",
                                style = MaterialTheme.typography.bodyMedium,
                                fontWeight = FontWeight.Medium,
                                modifier = Modifier.width(74.dp),
                            )
                            Box(modifier = Modifier.weight(1f)) {
                                Row(
                                    modifier = Modifier
                                        .fillMaxWidth()
                                        .clip(RoundedCornerShape(10.dp))
                                        .clickable { charsetMenuOpen = true }
                                        .padding(horizontal = 8.dp, vertical = 8.dp),
                                    horizontalArrangement = Arrangement.SpaceBetween,
                                    verticalAlignment = Alignment.CenterVertically,
                                ) {
                                    Text(selectedEncoding.label, style = MaterialTheme.typography.bodyMedium)
                                    Icon(AppIcons.KeyboardArrowDown, contentDescription = null, modifier = Modifier.size(18.dp))
                                }
                                DropdownMenu(
                                    expanded = charsetMenuOpen,
                                    onDismissRequest = { charsetMenuOpen = false },
                                ) {
                                    EncodingOption.entries.forEach { enc ->
                                        DropdownMenuItem(
                                            text = { Text(enc.label) },
                                            onClick = {
                                                selectedEncoding = enc
                                                charsetMenuOpen = false
                                            },
                                        )
                                    }
                                }
                            }
                        }

                        Row(
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.spacedBy(10.dp),
                        ) {
                            Text(
                                text = "LineBreak",
                                style = MaterialTheme.typography.bodyMedium,
                                fontWeight = FontWeight.Medium,
                                modifier = Modifier.width(74.dp),
                            )
                            Box(modifier = Modifier.weight(1f)) {
                                Row(
                                    modifier = Modifier
                                        .fillMaxWidth()
                                        .clip(RoundedCornerShape(10.dp))
                                        .clickable { lineBreakMenuOpen = true }
                                        .padding(horizontal = 8.dp, vertical = 8.dp),
                                    horizontalArrangement = Arrangement.SpaceBetween,
                                    verticalAlignment = Alignment.CenterVertically,
                                ) {
                                    val lbLabel = when (selectedLineBreak) {
                                        LineBreakStyle.LF -> "LF (Android / Linux)"
                                        LineBreakStyle.CRLF -> "CRLF (Windows)"
                                        LineBreakStyle.CR -> "CR (Classic Mac)"
                                        LineBreakStyle.MIXED -> "LF (Android / Linux)"
                                    }
                                    Text(lbLabel, style = MaterialTheme.typography.bodyMedium)
                                    Icon(AppIcons.KeyboardArrowDown, contentDescription = null, modifier = Modifier.size(18.dp))
                                }
                                DropdownMenu(
                                    expanded = lineBreakMenuOpen,
                                    onDismissRequest = { lineBreakMenuOpen = false },
                                ) {
                                    lineBreakOptions.forEach { lb ->
                                        DropdownMenuItem(
                                            text = {
                                                Text(
                                                    when (lb) {
                                                        LineBreakStyle.LF -> "LF (Android / Linux)"
                                                        LineBreakStyle.CRLF -> "CRLF (Windows)"
                                                        LineBreakStyle.CR -> "CR (Classic Mac)"
                                                        LineBreakStyle.MIXED -> lb.label
                                                    }
                                                )
                                            },
                                            onClick = {
                                                selectedLineBreak = lb
                                                lineBreakMenuOpen = false
                                            },
                                        )
                                    }
                                }
                            }
                        }

                        Spacer(Modifier.height(12.dp))

                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically,
                        ) {
                            Row(horizontalArrangement = Arrangement.spacedBy(2.dp)) {
                                IconButton(
                                    onClick = {
                                        newFolderName = ""
                                        showNewFolder = true
                                    },
                                    modifier = Modifier.size(40.dp),
                                ) {
                                    Icon(
                                        AppIcons.CreateNewFolder,
                                        contentDescription = "New folder",
                                        tint = MaterialTheme.colorScheme.onSurfaceVariant,
                                    )
                                }
                                IconButton(
                                    onClick = {
                                        onUseSystemPicker(if (validName) finalName else "untitled.txt")
                                    },
                                    modifier = Modifier.size(40.dp),
                                ) {
                                    Icon(
                                        AppIcons.FolderOpen,
                                        contentDescription = "System picker",
                                        tint = MaterialTheme.colorScheme.onSurfaceVariant,
                                    )
                                }
                            }
                            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                                TextButton(onClick = onDismiss) { Text("Cancel") }
                                Button(
                                    enabled = validName,
                                    onClick = {
                                        if (!currentDir.exists()) runCatching { currentDir.mkdirs() }
                                        val target = File(currentDir, finalName)
                                        if (target.exists()) {
                                            pendingOverwriteFile = target
                                        } else {
                                            onSaveToFile(target, selectedEncoding, selectedLineBreak)
                                        }
                                    },
                                ) {
                                    Text("Save")
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    if (showNewFolder) {
        val cleanDir = sanitizeFileName(newFolderName)
        AlertDialog(
            onDismissRequest = { showNewFolder = false },
            title = { Text("New folder") },
            text = {
                OutlinedTextField(
                    value = newFolderName,
                    onValueChange = { newFolderName = it },
                    label = { Text("Folder name") },
                    singleLine = true,
                    shape = RoundedCornerShape(14.dp),
                    modifier = Modifier.fillMaxWidth(),
                )
            },
            dismissButton = {
                TextButton(onClick = { showNewFolder = false }) { Text("Cancel") }
            },
            confirmButton = {
                Button(
                    enabled = cleanDir.isNotEmpty(),
                    onClick = {
                        val created = File(currentDir, cleanDir)
                        if (runCatching { created.mkdirs() }.getOrDefault(false) || created.isDirectory) {
                            currentPath = created.absolutePath
                            refreshTick++
                        }
                        showNewFolder = false
                    },
                ) { Text("Create") }
            },
        )
    }

    pendingOverwriteFile?.let { target ->
        SaveConfirmDialog(
            fileName = target.name,
            autoBackupActive = autoBackupActive,
            hasStoragePermission = true,
            onConfirm = {
                pendingOverwriteFile = null
                onSaveToFile(target, selectedEncoding, selectedLineBreak)
            },
            onDismiss = { pendingOverwriteFile = null },
        )
    }
}

@Composable
fun DefaultFolderPickerDialog(
    currentDefault: String,
    onSelectFolder: (String) -> Unit,
    onResetDefault: () -> Unit,
    onDismiss: () -> Unit,
) {
    val context = LocalContext.current
    val storageRoot = remember { Environment.getExternalStorageDirectory() }
    val quickFolders = remember(currentDefault) { resolveQuickFolders(currentDefault, context) }
    val initialPath = remember(currentDefault) {
        val candidate = if (currentDefault.isNotBlank()) File(currentDefault) else {
            Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS)
        }
        if (candidate != null && candidate.exists() && candidate.isDirectory) candidate.absolutePath else storageRoot.absolutePath
    }
    var currentPath by rememberSaveable(currentDefault) { mutableStateOf(initialPath) }
    val currentDir = remember(currentPath) {
        val f = File(currentPath)
        if (f.exists() && f.isDirectory) f else storageRoot
    }
    var pathMenuOpen by remember { mutableStateOf(false) }
    var showNewFolder by remember { mutableStateOf(false) }
    var newFolderName by remember { mutableStateOf("") }
    var refreshTick by remember { mutableIntStateOf(0) }

    val folders = remember(currentDir.absolutePath, refreshTick) {
        runCatching {
            currentDir.listFiles()
                ?.filter { it.isDirectory && !it.name.startsWith(".") }
                ?.sortedBy { it.name.lowercase(Locale.getDefault()) }
                .orEmpty()
        }.getOrDefault(emptyList())
    }

    Dialog(
        onDismissRequest = onDismiss,
        properties = DialogProperties(usePlatformDefaultWidth = false),
    ) {
        Surface(
            shape = RoundedCornerShape(24.dp),
            color = MaterialTheme.colorScheme.surfaceContainerLow,
            tonalElevation = 6.dp,
            modifier = Modifier
                .fillMaxWidth(0.92f)
                .fillMaxHeight(0.75f),
        ) {
            Column(modifier = Modifier.fillMaxSize()) {
                Surface(color = MaterialTheme.colorScheme.surfaceContainer, modifier = Modifier.fillMaxWidth()) {
                    Row(
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(horizontal = 12.dp, vertical = 10.dp),
                        verticalAlignment = Alignment.CenterVertically,
                    ) {
                        Box(modifier = Modifier.weight(1f)) {
                            Row(
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .clip(RoundedCornerShape(10.dp))
                                    .clickable { pathMenuOpen = true }
                                    .padding(horizontal = 8.dp, vertical = 6.dp),
                                verticalAlignment = Alignment.CenterVertically,
                            ) {
                                Text(
                                    text = currentDir.absolutePath,
                                    style = MaterialTheme.typography.titleSmall,
                                    fontWeight = FontWeight.SemiBold,
                                    maxLines = 1,
                                    overflow = TextOverflow.Ellipsis,
                                    modifier = Modifier.weight(1f),
                                )
                                Icon(AppIcons.KeyboardArrowDown, contentDescription = null, modifier = Modifier.size(20.dp))
                            }
                            DropdownMenu(expanded = pathMenuOpen, onDismissRequest = { pathMenuOpen = false }) {
                                quickFolders.forEach { (label, dir) ->
                                    DropdownMenuItem(
                                        text = { Text(label) },
                                        leadingIcon = { Icon(AppIcons.Folder, contentDescription = null, modifier = Modifier.size(18.dp)) },
                                        onClick = {
                                            pathMenuOpen = false
                                            if (!dir.exists()) runCatching { dir.mkdirs() }
                                            currentPath = dir.absolutePath
                                        },
                                    )
                                }
                            }
                        }
                        IconButton(onClick = { newFolderName = ""; showNewFolder = true }, modifier = Modifier.size(38.dp)) {
                            Icon(AppIcons.CreateNewFolder, contentDescription = "New folder", modifier = Modifier.size(20.dp))
                        }
                    }
                }
                HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant.copy(alpha = 0.6f))
                LazyColumn(
                    modifier = Modifier
                        .weight(1f)
                        .fillMaxWidth()
                        .background(MaterialTheme.colorScheme.surfaceContainerLowest),
                ) {
                    val parent = currentDir.parentFile
                    if (parent != null && currentDir.absolutePath != storageRoot.absolutePath && parent.canRead()) {
                        item(key = "__parent__") {
                            Row(
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .clickable { currentPath = parent.absolutePath }
                                    .padding(horizontal = 14.dp, vertical = 11.dp),
                                verticalAlignment = Alignment.CenterVertically,
                                horizontalArrangement = Arrangement.spacedBy(12.dp),
                            ) {
                                Icon(AppIcons.Folder, contentDescription = null, tint = MaterialTheme.colorScheme.primary, modifier = Modifier.size(22.dp))
                                Text("..", style = MaterialTheme.typography.bodyMedium, fontWeight = FontWeight.Medium)
                            }
                            HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant.copy(alpha = 0.35f))
                        }
                    }
                    items(folders, key = { it.absolutePath }) { dir ->
                        Row(
                            modifier = Modifier
                                .fillMaxWidth()
                                .clickable { currentPath = dir.absolutePath }
                                .padding(horizontal = 14.dp, vertical = 11.dp),
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.spacedBy(12.dp),
                        ) {
                            Icon(AppIcons.Folder, contentDescription = null, tint = MaterialTheme.colorScheme.primary, modifier = Modifier.size(22.dp))
                            Text(dir.name, style = MaterialTheme.typography.bodyMedium, maxLines = 1, overflow = TextOverflow.Ellipsis)
                        }
                        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant.copy(alpha = 0.30f))
                    }
                }
                HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant.copy(alpha = 0.6f))
                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .padding(horizontal = 12.dp, vertical = 10.dp),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    TextButton(onClick = onResetDefault) { Text("Reset") }
                    Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        TextButton(onClick = onDismiss) { Text("Cancel") }
                        Button(onClick = { onSelectFolder(currentDir.absolutePath) }) { Text("Use folder") }
                    }
                }
            }
        }
    }

    if (showNewFolder) {
        val cleanDir = sanitizeFileName(newFolderName)
        AlertDialog(
            onDismissRequest = { showNewFolder = false },
            title = { Text("New folder") },
            text = {
                OutlinedTextField(
                    value = newFolderName,
                    onValueChange = { newFolderName = it },
                    label = { Text("Folder name") },
                    singleLine = true,
                    shape = RoundedCornerShape(14.dp),
                    modifier = Modifier.fillMaxWidth(),
                )
            },
            dismissButton = { TextButton(onClick = { showNewFolder = false }) { Text("Cancel") } },
            confirmButton = {
                Button(
                    enabled = cleanDir.isNotEmpty(),
                    onClick = {
                        val created = File(currentDir, cleanDir)
                        if (runCatching { created.mkdirs() }.getOrDefault(false) || created.isDirectory) {
                            currentPath = created.absolutePath
                            refreshTick++
                        }
                        showNewFolder = false
                    },
                ) { Text("Create") }
            },
        )
    }
}

@Composable
fun HelpDialog(onDismiss: () -> Unit) {
    val sections = listOf(
        "Auto-backup (~)" to "When turned on and storage access is granted, every save keeps the previous saved version next to your file with another ~ at the end (e.g. notes.txt~ → notes.txt~~).",
        "Character codes" to "UTF-8 is standard for modern text. UTF-8 BOM adds a byte-order marker some Windows tools expect. UTF-16 LE/BE store 2-byte characters. Windows-1252 and ISO-8859-1 cover legacy Western text.",
        "Line breaks" to "LF (\\n) is standard on Android, Linux, and macOS. CRLF (\\r\\n) is used on Windows. CR (\\r) is for legacy Classic Mac files.",
        "Clipboard" to "Turning it on saves text you copy, cut, or paste in textEd. It keeps up to 25 unpinned items at a time, replacing the oldest one when full. Each item is capped at 64 KB, and longer entries are marked trunc. Up to 20 pinned items stay saved after closing the app. Tap any item to paste it at the cursor.",
        "Selection" to "Tap once to place the cursor. Double-tap a word (or tap Select on the toolbar) to open draggable start/end handles across multiple lines. Tap inside the highlight for Copy, Cut, Paste, All, or Cancel; tap outside to dismiss.",
        "Large files" to "Files 5 MB and larger pause word wrap and highlighting automatically to stay responsive. Dismiss the banner or enable word wrap in Preferences → Viewport to override. Files over 200 MB ask before opening so you can pick Read only.",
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
        title = {
            Row(
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.spacedBy(12.dp),
            ) {
                Box(
                    modifier = Modifier
                        .size(40.dp)
                        .clip(RoundedCornerShape(10.dp)),
                    contentAlignment = Alignment.Center,
                ) {
                    Image(
                        painter = painterResource(id = R.mipmap.ic_launcher_foreground),
                        contentDescription = null,
                        contentScale = ContentScale.Fit,
                        colorFilter = ColorFilter.tint(MaterialTheme.colorScheme.onSurface),
                        modifier = Modifier
                            .fillMaxSize()
                            .graphicsLayer {
                                scaleX = 1.45f
                                scaleY = 1.45f
                            },
                    )
                }
                Column(verticalArrangement = Arrangement.spacedBy(0.dp)) {
                    Text(
                        text = "textEd",
                        style = MaterialTheme.typography.titleLarge,
                        fontWeight = FontWeight.SemiBold,
                    )
                    Text(
                        text = "${BuildConfig.VERSION_NAME} • weaked",
                        style = MaterialTheme.typography.bodySmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                    )
                }
            }
        },
        text = {
            Text(
                text = "A lightweight, fast, private, offline-only text editor built for Android—made to handle everything from quick notes to massive logs and data files effortlessly, with zero ads, accounts, or bloat.",
                style = MaterialTheme.typography.bodyMedium.copy(
                    textAlign = TextAlign.Justify,
                    textIndent = TextIndent(firstLine = 24.sp),
                ),
                color = MaterialTheme.colorScheme.onSurfaceVariant,
            )
        },
        dismissButton = {
            TextButton(onClick = onOpenHelp) { Text("Help") }
        },
        confirmButton = {
            TextButton(onClick = onDismiss) { Text("Close") }
        },
    )
}
