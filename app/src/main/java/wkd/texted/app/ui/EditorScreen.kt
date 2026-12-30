package wkd.texted.app.ui

import android.content.ClipboardManager
import android.content.Context
import android.net.Uri
import android.provider.OpenableColumns
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.background
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.outlined.Close
import androidx.compose.material.icons.outlined.ContentPaste
import androidx.compose.material.icons.outlined.Delete
import androidx.compose.material.icons.outlined.FolderOpen
import androidx.compose.material.icons.outlined.HelpOutline
import androidx.compose.material.icons.outlined.Info
import androidx.compose.material.icons.outlined.KeyboardArrowDown
import androidx.compose.material.icons.outlined.KeyboardArrowUp
import androidx.compose.material.icons.outlined.MoreVert
import androidx.compose.material.icons.outlined.PushPin
import androidx.compose.material.icons.outlined.Save
import androidx.compose.material.icons.outlined.Tune
import androidx.compose.material.icons.outlined.Undo
import androidx.compose.material.icons.outlined.Redo
import androidx.compose.material.icons.outlined.WrapText
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.ModalDrawerSheet
import androidx.compose.material3.ModalNavigationDrawer
import androidx.compose.material3.Scaffold
import androidx.compose.material3.SnackbarHost
import androidx.compose.material3.SnackbarHostState
import androidx.compose.material3.Surface
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.material3.DrawerValue
import androidx.compose.material3.rememberDrawerState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import kotlinx.coroutines.launch
import wkd.texted.app.BuildConfig
import wkd.texted.app.data.EditorPreferences
import wkd.texted.app.data.PreferencesStore
import wkd.texted.app.data.ToolbarMode
import wkd.texted.app.engine.ClipboardEntry
import wkd.texted.app.engine.EncodingOption
import wkd.texted.app.engine.FileTier
import wkd.texted.app.engine.LineBreakStyle
import wkd.texted.app.engine.TextDocumentEngine
import wkd.texted.app.ui.theme.AppPalette
import wkd.texted.app.ui.theme.ThemeMode

private data class PendingLargeFile(
    val uri: Uri,
    val name: String,
    val byteSize: Long,
)

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun EditorApp(
    preferences: EditorPreferences,
    onUpdatePreferences: (EditorPreferences) -> Unit,
    store: PreferencesStore,
    incomingUri: Uri?,
    onConsumeIncomingUri: () -> Unit,
) {
    val context = LocalContext.current
    val scope = rememberCoroutineScope()
    val snackbarHostState = remember { SnackbarHostState() }
    val drawerState = rememberDrawerState(DrawerValue.Closed)

    var fileUri by remember { mutableStateOf<Uri?>(null) }
    var fileName by remember { mutableStateOf("textEd") }
    var text by remember { mutableStateOf("") }
    var savedText by remember { mutableStateOf("") }
    var encoding by remember { mutableStateOf(EncodingOption.UTF_8) }
    var lineBreak by remember { mutableStateOf(LineBreakStyle.LF) }
    var byteSize by remember { mutableStateOf(0L) }
    var readOnly by remember { mutableStateOf(false) }
    var largeBannerDismissed by remember { mutableStateOf(false) }
    var lastVisibleToolbarMode by remember {
        mutableStateOf(
            if (preferences.toolbarMode == ToolbarMode.HIDDEN) ToolbarMode.DOCKED
            else preferences.toolbarMode
        )
    }

    val undoStack = remember { mutableStateListOf<String>() }
    val redoStack = remember { mutableStateListOf<String>() }
    val clipboardItems = remember {
        mutableStateListOf<ClipboardEntry>().apply { addAll(store.loadPinnedClipboard()) }
    }

    var menuExpanded by remember { mutableStateOf(false) }
    var showPreferences by remember { mutableStateOf(false) }
    var showInfo by remember { mutableStateOf(false) }
    var showHelp by remember { mutableStateOf(false) }
    var pendingLargeFile by remember { mutableStateOf<PendingLargeFile?>(null) }

    val isDirty = text != savedText
    val isUntitled = fileUri == null
    val isLargeFile = byteSize >= TextDocumentEngine.LARGE_FILE_BYTES

    fun queryMeta(uri: Uri): Pair<String, Long> {
        var name = uri.lastPathSegment ?: "document.txt"
        var size = 0L
        context.contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME, OpenableColumns.SIZE), null, null, null)
            ?.use { cursor ->
                if (cursor.moveToFirst()) {
                    val nameIdx = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                    val sizeIdx = cursor.getColumnIndex(OpenableColumns.SIZE)
                    if (nameIdx >= 0 && !cursor.isNull(nameIdx)) name = cursor.getString(nameIdx)
                    if (sizeIdx >= 0 && !cursor.isNull(sizeIdx)) size = cursor.getLong(sizeIdx)
                }
            }
        return name to size
    }

    fun loadUri(uri: Uri, name: String, openReadOnly: Boolean) {
        runCatching {
            val bytes = context.contentResolver.openInputStream(uri)?.use { it.readBytes() } ?: ByteArray(0)
            val detectedEncoding = TextDocumentEngine.detectEncoding(bytes)
            val decoded = TextDocumentEngine.decodeBytes(bytes, detectedEncoding)
            fileUri = uri
            fileName = name
            text = decoded
            savedText = decoded
            encoding = detectedEncoding
            lineBreak = TextDocumentEngine.detectLineBreakStyle(decoded)
            byteSize = bytes.size.toLong()
            readOnly = openReadOnly
            largeBannerDismissed = false
            undoStack.clear()
            redoStack.clear()
        }.onFailure {
            scope.launch { snackbarHostState.showSnackbar("Could not open file") }
        }
    }

    fun requestOpenUri(uri: Uri) {
        val (name, size) = queryMeta(uri)
        if (TextDocumentEngine.classifyFileTier(size) == FileTier.VERY_LARGE) {
            pendingLargeFile = PendingLargeFile(uri, name, size)
        } else {
            loadUri(uri, name, openReadOnly = false)
        }
    }

    val openLauncher = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { uri ->
        if (uri != null) requestOpenUri(uri)
    }

    val saveAsLauncher = rememberLauncherForActivityResult(ActivityResultContracts.CreateDocument("text/plain")) { uri ->
        if (uri != null) {
            val (name, _) = queryMeta(uri)
            val payload = TextDocumentEngine.convertLineBreaks(text, lineBreak)
                .toByteArray(charset(encoding.charsetName))
            runCatching {
                context.contentResolver.openOutputStream(uri, "wt")?.use { it.write(payload) }
                fileUri = uri
                fileName = name
                savedText = text
                byteSize = payload.size.toLong()
                scope.launch { snackbarHostState.showSnackbar("Saved $name") }
            }.onFailure {
                scope.launch { snackbarHostState.showSnackbar("Could not save file") }
            }
        }
    }

    LaunchedEffect(incomingUri) {
        val uri = incomingUri ?: return@LaunchedEffect
        requestOpenUri(uri)
        onConsumeIncomingUri()
    }

    fun saveCurrent() {
        val uri = fileUri ?: run {
            saveAsLauncher.launch("untitled.txt")
            return
        }
        val payload = TextDocumentEngine.convertLineBreaks(text, lineBreak)
            .toByteArray(charset(encoding.charsetName))
        runCatching {
            context.contentResolver.openOutputStream(uri, "wt")?.use { it.write(payload) }
            savedText = text
            byteSize = payload.size.toLong()
            // Sibling ~ backup file writing wires in with direct file/tree access when autoBackup is enabled.
            val label = if (preferences.autoBackup) "Saved $fileName (backup ready)" else "Saved $fileName"
            scope.launch { snackbarHostState.showSnackbar(label) }
        }.onFailure {
            scope.launch { snackbarHostState.showSnackbar("Could not save file") }
        }
    }

    fun addFromSystemClipboard() {
        val cm = context.getSystemService(Context.CLIPBOARD_SERVICE) as? ClipboardManager
        val clipText = cm?.primaryClip?.getItemAt(0)?.coerceToText(context)?.toString().orEmpty()
        if (clipText.isEmpty()) {
            scope.launch { snackbarHostState.showSnackbar("System clipboard is empty") }
            return
        }
        val updated = TextDocumentEngine.upsertClipboardItem(
            existing = clipboardItems.toList(),
            rawText = clipText,
            id = System.currentTimeMillis().toString(),
            createdAt = "Just now",
        )
        clipboardItems.clear()
        clipboardItems.addAll(updated)
        store.savePinnedClipboard(updated)
        scope.launch { snackbarHostState.showSnackbar("Added from clipboard") }
    }

    ModalNavigationDrawer(
        drawerState = drawerState,
        drawerContent = {
            ModalDrawerSheet(modifier = Modifier.width(300.dp)) {
                Column(
                    modifier = Modifier
                        .fillMaxHeight()
                        .padding(16.dp),
                    verticalArrangement = Arrangement.spacedBy(12.dp),
                ) {
                    Text(
                        text = "Clipboard",
                        style = MaterialTheme.typography.titleMedium,
                        fontWeight = FontWeight.Bold,
                    )
                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        verticalAlignment = Alignment.CenterVertically,
                        horizontalArrangement = Arrangement.SpaceBetween,
                    ) {
                        Text("Save clipboard history", style = MaterialTheme.typography.bodyMedium)
                        Switch(
                            checked = preferences.saveClipboardHistory,
                            onCheckedChange = { enabled ->
                                onUpdatePreferences(preferences.copy(saveClipboardHistory = enabled))
                            },
                        )
                    }
                    if (!preferences.saveClipboardHistory) {
                        Surface(
                            shape = RoundedCornerShape(16.dp),
                            color = MaterialTheme.colorScheme.surfaceContainer,
                        ) {
                            Text(
                                text = "History stays off until you turn it on. Keeps up to 25 recent items (64 KB max). Only pinned items stay saved after you close textEd.",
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
                        if (clipboardItems.isEmpty()) {
                            Text(
                                text = if (preferences.saveClipboardHistory) {
                                    "No snippets yet. Tap Add from clipboard below."
                                } else {
                                    "Turn on history above or add one item manually."
                                },
                                style = MaterialTheme.typography.bodySmall,
                                color = MaterialTheme.colorScheme.onSurfaceVariant,
                                modifier = Modifier.padding(top = 8.dp),
                            )
                        } else {
                            clipboardItems.forEach { entry ->
                                Surface(
                                    shape = RoundedCornerShape(14.dp),
                                    color = MaterialTheme.colorScheme.surfaceContainer,
                                    modifier = Modifier.fillMaxWidth(),
                                ) {
                                    Row(
                                        modifier = Modifier.padding(10.dp),
                                        verticalAlignment = Alignment.CenterVertically,
                                    ) {
                                        Text(
                                            text = entry.text,
                                            style = MaterialTheme.typography.bodySmall.copy(fontFamily = FontFamily.Monospace),
                                            maxLines = 2,
                                            modifier = Modifier.weight(1f),
                                        )
                                        IconButton(onClick = {
                                            val updated = clipboardItems.map {
                                                if (it.id == entry.id) it.copy(pinned = !it.pinned) else it
                                            }
                                            clipboardItems.clear()
                                            clipboardItems.addAll(updated)
                                            store.savePinnedClipboard(updated)
                                        }) {
                                            Icon(
                                                Icons.Outlined.PushPin,
                                                contentDescription = if (entry.pinned) "Unpin snippet" else "Pin snippet",
                                                tint = if (entry.pinned) MaterialTheme.colorScheme.primary
                                                else MaterialTheme.colorScheme.onSurfaceVariant,
                                            )
                                        }
                                        IconButton(onClick = {
                                            clipboardItems.removeAll { it.id == entry.id }
                                            store.savePinnedClipboard(clipboardItems.toList())
                                        }) {
                                            Icon(Icons.Outlined.Delete, contentDescription = "Delete snippet")
                                        }
                                    }
                                }
                            }
                        }
                    }
                    TextButton(
                        onClick = { addFromSystemClipboard() },
                        modifier = Modifier.fillMaxWidth(),
                    ) {
                        Icon(Icons.Outlined.ContentPaste, contentDescription = null, modifier = Modifier.size(18.dp))
                        Spacer(Modifier.width(8.dp))
                        Text("Add from clipboard")
                    }
                }
            }
        },
    ) {
        Scaffold(
            snackbarHost = { SnackbarHost(snackbarHostState) },
            topBar = {
                TopAppBar(
                    title = {
                        Text(
                            text = (if (isDirty) "*" else "") + (if (isUntitled) "textEd" else fileName),
                            fontWeight = FontWeight.Bold,
                            maxLines = 1,
                        )
                    },
                    colors = TopAppBarDefaults.topAppBarColors(
                        containerColor = MaterialTheme.colorScheme.surfaceContainerLow,
                    ),
                    actions = {
                        if (preferences.toolbarMode == ToolbarMode.HIDDEN) {
                            IconButton(onClick = {
                                onUpdatePreferences(preferences.copy(toolbarMode = lastVisibleToolbarMode))
                            }) {
                                Icon(Icons.Outlined.KeyboardArrowUp, contentDescription = "Show toolbar")
                            }
                        }
                        Box {
                            IconButton(onClick = { menuExpanded = true }) {
                                Icon(Icons.Outlined.MoreVert, contentDescription = "More options")
                            }
                            DropdownMenu(
                                expanded = menuExpanded,
                                onDismissRequest = { menuExpanded = false },
                            ) {
                                DropdownMenuItem(
                                    text = { Text("Open file") },
                                    leadingIcon = { Icon(Icons.Outlined.FolderOpen, contentDescription = null) },
                                    onClick = {
                                        menuExpanded = false
                                        openLauncher.launch(arrayOf("text/*", "application/json", "application/xml"))
                                    },
                                )
                                DropdownMenuItem(
                                    text = { Text("Save") },
                                    leadingIcon = { Icon(Icons.Outlined.Save, contentDescription = null) },
                                    onClick = {
                                        menuExpanded = false
                                        saveCurrent()
                                    },
                                )
                                DropdownMenuItem(
                                    text = { Text("Clipboard") },
                                    leadingIcon = { Icon(Icons.Outlined.ContentPaste, contentDescription = null) },
                                    onClick = {
                                        menuExpanded = false
                                        scope.launch { drawerState.open() }
                                    },
                                )
                                DropdownMenuItem(
                                    text = { Text("Preferences") },
                                    leadingIcon = { Icon(Icons.Outlined.Tune, contentDescription = null) },
                                    onClick = {
                                        menuExpanded = false
                                        showPreferences = true
                                    },
                                )
                                DropdownMenuItem(
                                    text = { Text("Help") },
                                    leadingIcon = { Icon(Icons.Outlined.HelpOutline, contentDescription = null) },
                                    onClick = {
                                        menuExpanded = false
                                        showHelp = true
                                    },
                                )
                                DropdownMenuItem(
                                    text = { Text("Info") },
                                    leadingIcon = { Icon(Icons.Outlined.Info, contentDescription = null) },
                                    onClick = {
                                        menuExpanded = false
                                        showInfo = true
                                    },
                                )
                            }
                        }
                    },
                )
            },
        ) { innerPadding ->
            Box(
                modifier = Modifier
                    .fillMaxSize()
                    .padding(innerPadding)
                    .imePadding()
                    .navigationBarsPadding(),
            ) {
                Column(modifier = Modifier.fillMaxSize()) {
                    if (isLargeFile && !largeBannerDismissed) {
                        Surface(
                            color = MaterialTheme.colorScheme.secondaryContainer,
                            modifier = Modifier.fillMaxWidth(),
                        ) {
                            Row(
                                modifier = Modifier.padding(horizontal = 12.dp, vertical = 6.dp),
                                verticalAlignment = Alignment.CenterVertically,
                                horizontalArrangement = Arrangement.SpaceBetween,
                            ) {
                                Text(
                                    text = "Wrap & highlighting paused",
                                    style = MaterialTheme.typography.bodySmall,
                                    color = MaterialTheme.colorScheme.onSecondaryContainer,
                                    modifier = Modifier.weight(1f),
                                )
                                IconButton(
                                    onClick = { largeBannerDismissed = true },
                                    modifier = Modifier.size(28.dp),
                                ) {
                                    Icon(
                                        Icons.Outlined.Close,
                                        contentDescription = "Dismiss notice",
                                        modifier = Modifier.size(16.dp),
                                    )
                                }
                            }
                        }
                    }

                    val effectiveWrap = preferences.wordWrap && !isLargeFile
                    val editorModifier = Modifier
                        .weight(1f)
                        .fillMaxWidth()
                        .background(MaterialTheme.colorScheme.surfaceContainerLowest)
                        .verticalScroll(rememberScrollState())
                        .let { if (effectiveWrap) it else it.horizontalScroll(rememberScrollState()) }
                        .padding(
                            start = 14.dp,
                            end = 14.dp,
                            top = 12.dp,
                            bottom = if (preferences.toolbarMode == ToolbarMode.FLOATING) 84.dp else 16.dp,
                        )

                    BasicTextField(
                        value = text,
                        onValueChange = { next ->
                            if (!readOnly) {
                                undoStack.add(text)
                                redoStack.clear()
                                text = next
                            }
                        },
                        readOnly = readOnly,
                        textStyle = TextStyle(
                            color = MaterialTheme.colorScheme.onSurface,
                            fontFamily = FontFamily.Monospace,
                            fontSize = 14.sp,
                            lineHeight = 22.sp,
                        ),
                        cursorBrush = SolidColor(MaterialTheme.colorScheme.primary),
                        modifier = editorModifier,
                        decorationBox = { inner ->
                            if (text.isEmpty()) {
                                Text(
                                    text = "Tap to start typing…",
                                    color = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.6f),
                                    fontFamily = FontFamily.Monospace,
                                    fontSize = 14.sp,
                                )
                            }
                            inner()
                        },
                    )

                    Row(
                        modifier = Modifier
                            .fillMaxWidth()
                            .background(MaterialTheme.colorScheme.surfaceContainerLow)
                            .padding(horizontal = 12.dp, vertical = 4.dp),
                        horizontalArrangement = Arrangement.SpaceBetween,
                    ) {
                        Text(
                            text = TextDocumentEngine.formatBytes(byteSize),
                            style = MaterialTheme.typography.labelSmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                        )
                        Text(
                            text = "${encoding.label} · ${lineBreak.label}",
                            style = MaterialTheme.typography.labelSmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                        )
                    }

                    if (preferences.toolbarMode == ToolbarMode.DOCKED) {
                        EditorToolbarRow(
                            canUndo = undoStack.isNotEmpty(),
                            canRedo = redoStack.isNotEmpty(),
                            wordWrap = preferences.wordWrap,
                            onUndo = {
                                if (undoStack.isNotEmpty()) {
                                    redoStack.add(text)
                                    text = undoStack.removeAt(undoStack.lastIndex)
                                }
                            },
                            onRedo = {
                                if (redoStack.isNotEmpty()) {
                                    undoStack.add(text)
                                    text = redoStack.removeAt(redoStack.lastIndex)
                                }
                            },
                            onInsertTab = {
                                if (!readOnly) {
                                    undoStack.add(text)
                                    text += "  "
                                }
                            },
                            onOpenClipboard = { scope.launch { drawerState.open() } },
                            onToggleWrap = {
                                onUpdatePreferences(preferences.copy(wordWrap = !preferences.wordWrap))
                            },
                            onHide = {
                                lastVisibleToolbarMode = ToolbarMode.DOCKED
                                onUpdatePreferences(preferences.copy(toolbarMode = ToolbarMode.HIDDEN))
                            },
                        )
                    }
                }

                if (preferences.toolbarMode == ToolbarMode.FLOATING) {
                    Surface(
                        shape = RoundedCornerShape(28.dp),
                        shadowElevation = 6.dp,
                        color = MaterialTheme.colorScheme.surfaceContainerHigh,
                        modifier = Modifier
                            .align(Alignment.BottomCenter)
                            .padding(horizontal = 14.dp, vertical = 12.dp),
                    ) {
                        EditorToolbarRow(
                            canUndo = undoStack.isNotEmpty(),
                            canRedo = redoStack.isNotEmpty(),
                            wordWrap = preferences.wordWrap,
                            onUndo = {
                                if (undoStack.isNotEmpty()) {
                                    redoStack.add(text)
                                    text = undoStack.removeAt(undoStack.lastIndex)
                                }
                            },
                            onRedo = {
                                if (redoStack.isNotEmpty()) {
                                    undoStack.add(text)
                                    text = redoStack.removeAt(redoStack.lastIndex)
                                }
                            },
                            onInsertTab = {
                                if (!readOnly) {
                                    undoStack.add(text)
                                    text += "  "
                                }
                            },
                            onOpenClipboard = { scope.launch { drawerState.open() } },
                            onToggleWrap = {
                                onUpdatePreferences(preferences.copy(wordWrap = !preferences.wordWrap))
                            },
                            onHide = {
                                lastVisibleToolbarMode = ToolbarMode.FLOATING
                                onUpdatePreferences(preferences.copy(toolbarMode = ToolbarMode.HIDDEN))
                            },
                        )
                    }
                }
            }
        }
    }

    pendingLargeFile?.let { pending ->
        AlertDialog(
            onDismissRequest = { pendingLargeFile = null },
            title = { Text("Very large file") },
            text = {
                Text("${pending.name} is ${TextDocumentEngine.formatBytes(pending.byteSize)}. Opening it read only keeps navigation smooth.")
            },
            confirmButton = {
                TextButton(onClick = {
                    pendingLargeFile = null
                    loadUri(pending.uri, pending.name, openReadOnly = true)
                }) {
                    Text("Open read only (Recommended)")
                }
            },
            dismissButton = {
                Row {
                    TextButton(onClick = { pendingLargeFile = null }) { Text("Cancel") }
                    TextButton(onClick = {
                        pendingLargeFile = null
                        loadUri(pending.uri, pending.name, openReadOnly = false)
                    }) {
                        Text("Open for editing")
                    }
                }
            },
        )
    }

    if (showPreferences) {
        AlertDialog(
            onDismissRequest = { showPreferences = false },
            title = { Text("Preferences") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                    Text("Theme", style = MaterialTheme.typography.labelLarge)
                    Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        ThemeMode.entries.forEach { mode ->
                            TextButton(onClick = { onUpdatePreferences(preferences.copy(themeMode = mode)) }) {
                                Text(
                                    mode.label,
                                    fontWeight = if (preferences.themeMode == mode) FontWeight.Bold else FontWeight.Normal,
                                )
                            }
                        }
                    }
                    if (preferences.themeMode == ThemeMode.DARK) {
                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically,
                        ) {
                            Text("Pure black")
                            Switch(
                                checked = preferences.pureBlack,
                                onCheckedChange = { onUpdatePreferences(preferences.copy(pureBlack = it)) },
                            )
                        }
                    }
                    Text("Palette", style = MaterialTheme.typography.labelLarge)
                    Row(horizontalArrangement = Arrangement.spacedBy(4.dp)) {
                        AppPalette.entries.forEach { pal ->
                            TextButton(onClick = { onUpdatePreferences(preferences.copy(palette = pal)) }) {
                                Text(
                                    pal.label,
                                    fontWeight = if (preferences.palette == pal) FontWeight.Bold else FontWeight.Normal,
                                )
                            }
                        }
                    }
                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.SpaceBetween,
                        verticalAlignment = Alignment.CenterVertically,
                    ) {
                        Text("Auto-backup (~)")
                        Switch(
                            checked = preferences.autoBackup,
                            onCheckedChange = { onUpdatePreferences(preferences.copy(autoBackup = it)) },
                        )
                    }
                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.SpaceBetween,
                        verticalAlignment = Alignment.CenterVertically,
                    ) {
                        Text("Floating toolbar")
                        Switch(
                            checked = preferences.toolbarMode == ToolbarMode.FLOATING,
                            onCheckedChange = { floating ->
                                val next = if (floating) ToolbarMode.FLOATING else ToolbarMode.DOCKED
                                lastVisibleToolbarMode = next
                                onUpdatePreferences(preferences.copy(toolbarMode = next))
                            },
                        )
                    }
                }
            },
            confirmButton = {
                TextButton(onClick = { showPreferences = false }) { Text("Done") }
            },
        )
    }

    if (showHelp) {
        AlertDialog(
            onDismissRequest = { showHelp = false },
            title = { Text("Help") },
            text = {
                Column(
                    modifier = Modifier.verticalScroll(rememberScrollState()),
                    verticalArrangement = Arrangement.spacedBy(10.dp),
                ) {
                    HelpCard(
                        "Auto-backup (~)",
                        "When turned on, every save keeps the previous saved version next to your file with a ~ at the end. Only the latest backup is kept.",
                    )
                    HelpCard(
                        "Clipboard",
                        "Clipboard history is optional and keeps up to 25 recent items (64 KB max each). Only pinned snippets stay saved after exiting the app; unpinned items clear when you close textEd. Text copied in other apps is only read when you tap Paste or Add from clipboard.",
                    )
                    HelpCard(
                        "Large files",
                        "Large files pause word wrap and syntax highlighting automatically to stay responsive. Files over 200 MB ask before opening so you can pick Read only.",
                    )
                }
            },
            confirmButton = {
                TextButton(onClick = { showHelp = false }) { Text("Close") }
            },
        )
    }

    if (showInfo) {
        AlertDialog(
            onDismissRequest = { showInfo = false },
            title = { Text("textEd") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(6.dp)) {
                    Text(
                        text = "v${BuildConfig.VERSION_NAME} • weaked",
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                    )
                    Text(
                        text = "Lightweight, offline-only text editor for Android. No internet permission, no ads, and no tracking.",
                        style = MaterialTheme.typography.bodySmall,
                    )
                }
            },
            confirmButton = {
                TextButton(onClick = { showInfo = false }) { Text("Close") }
            },
        )
    }
}

@Composable
private fun EditorToolbarRow(
    canUndo: Boolean,
    canRedo: Boolean,
    wordWrap: Boolean,
    onUndo: () -> Unit,
    onRedo: () -> Unit,
    onInsertTab: () -> Unit,
    onOpenClipboard: () -> Unit,
    onToggleWrap: () -> Unit,
    onHide: () -> Unit,
) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .background(MaterialTheme.colorScheme.surfaceContainer)
            .padding(horizontal = 4.dp, vertical = 2.dp),
        horizontalArrangement = Arrangement.SpaceEvenly,
        verticalAlignment = Alignment.CenterVertically,
    ) {
        IconButton(onClick = onUndo, enabled = canUndo) {
            Icon(Icons.Outlined.Undo, contentDescription = "Undo")
        }
        IconButton(onClick = onRedo, enabled = canRedo) {
            Icon(Icons.Outlined.Redo, contentDescription = "Redo")
        }
        TextButton(onClick = onInsertTab) {
            Text("Tab", fontSize = 12.sp, fontWeight = FontWeight.SemiBold)
        }
        IconButton(onClick = onOpenClipboard) {
            Icon(Icons.Outlined.ContentPaste, contentDescription = "Clipboard")
        }
        IconButton(onClick = onToggleWrap) {
            Icon(
                Icons.Outlined.WrapText,
                contentDescription = "Word wrap",
                tint = if (wordWrap) MaterialTheme.colorScheme.primary
                else MaterialTheme.colorScheme.onSurfaceVariant,
            )
        }
        IconButton(onClick = onHide) {
            Icon(Icons.Outlined.KeyboardArrowDown, contentDescription = "Hide toolbar")
        }
    }
}

@Composable
private fun HelpCard(title: String, body: String) {
    Surface(
        shape = RoundedCornerShape(14.dp),
        color = MaterialTheme.colorScheme.surfaceContainer,
        modifier = Modifier.fillMaxWidth(),
    ) {
        Column(modifier = Modifier.padding(12.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
            Text(title, style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.SemiBold)
            Text(body, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
    }
}
