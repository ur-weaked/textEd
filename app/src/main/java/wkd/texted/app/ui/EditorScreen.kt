package wkd.texted.app.ui

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.provider.OpenableColumns
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.selection.LocalTextSelectionColors
import androidx.compose.foundation.text.selection.TextSelectionColors
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.outlined.ArrowBack
import androidx.compose.material.icons.outlined.Check
import androidx.compose.material.icons.outlined.ChevronRight
import androidx.compose.material.icons.outlined.Close
import androidx.compose.material.icons.outlined.Code
import androidx.compose.material.icons.outlined.ContentCopy
import androidx.compose.material.icons.outlined.ContentCut
import androidx.compose.material.icons.outlined.ContentPaste
import androidx.compose.material.icons.outlined.Description
import androidx.compose.material.icons.outlined.Deselect
import androidx.compose.material.icons.outlined.Edit
import androidx.compose.material.icons.outlined.FindReplace
import androidx.compose.material.icons.outlined.FolderOpen
import androidx.compose.material.icons.outlined.History
import androidx.compose.material.icons.outlined.Info
import androidx.compose.material.icons.outlined.KeyboardArrowDown
import androidx.compose.material.icons.outlined.KeyboardArrowUp
import androidx.compose.material.icons.outlined.Lock
import androidx.compose.material.icons.outlined.LockOpen
import androidx.compose.material.icons.outlined.MoreVert
import androidx.compose.material.icons.outlined.NoteAdd
import androidx.compose.material.icons.outlined.Save
import androidx.compose.material.icons.outlined.SaveAs
import androidx.compose.material.icons.outlined.Search
import androidx.compose.material.icons.outlined.SelectAll
import androidx.compose.material.icons.outlined.SwapVert
import androidx.compose.material.icons.outlined.Tag
import androidx.compose.material.icons.outlined.Tune
import androidx.compose.material3.DrawerValue
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.ModalNavigationDrawer
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.SnackbarHost
import androidx.compose.material3.SnackbarHostState
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.material3.rememberDrawerState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.TextRange
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.TextFieldValue
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import kotlinx.coroutines.launch
import wkd.texted.app.data.EditorPreferences
import wkd.texted.app.data.PreferencesStore
import wkd.texted.app.data.RecentFileEntry
import wkd.texted.app.data.ToolbarActionId
import wkd.texted.app.data.ToolbarMode
import wkd.texted.app.data.ViewportFont
import wkd.texted.app.data.ViewportThemeMode
import wkd.texted.app.engine.ClipboardEntry
import wkd.texted.app.engine.EncodingOption
import wkd.texted.app.engine.FileTier
import wkd.texted.app.engine.LineBreakStyle
import wkd.texted.app.engine.TextDocumentEngine

private enum class MenuView {
    ROOT,
    FILE,
    EDIT,
}

private sealed class PendingGuardAction {
    data object NewFile : PendingGuardAction()
    data object OpenPicker : PendingGuardAction()
    data class OpenRecent(val entry: RecentFileEntry) : PendingGuardAction()
}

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
    var editorValue by remember { mutableStateOf(TextFieldValue("")) }
    var savedText by remember { mutableStateOf("") }
    var rawBytes by remember { mutableStateOf<ByteArray?>(null) }
    var encoding by remember { mutableStateOf(EncodingOption.UTF_8) }
    var lineBreak by remember { mutableStateOf(LineBreakStyle.LF) }
    var byteSize by remember { mutableStateOf(0L) }
    var readOnly by remember { mutableStateOf(false) }
    var selectMode by remember { mutableStateOf(false) }
    var largeBannerDismissed by remember { mutableStateOf(false) }
    var lastVisibleToolbarMode by remember {
        mutableStateOf(
            if (preferences.toolbarMode == ToolbarMode.HIDDEN) ToolbarMode.DOCKED
            else preferences.toolbarMode
        )
    }
    var lastCopiedSnippet by remember { mutableStateOf("") }

    val undoStack = remember { mutableStateListOf<TextFieldValue>() }
    val redoStack = remember { mutableStateListOf<TextFieldValue>() }
    val clipboardItems = remember {
        mutableStateListOf<ClipboardEntry>().apply { addAll(store.loadPinnedClipboard()) }
    }
    val recentFiles = remember {
        mutableStateListOf<RecentFileEntry>().apply { addAll(store.loadRecentFiles()) }
    }

    // Find & Replace state
    var findOpen by remember { mutableStateOf(false) }
    var replaceOpen by remember { mutableStateOf(false) }
    var findQuery by remember { mutableStateOf("") }
    var replaceQuery by remember { mutableStateOf("") }
    var caseSensitive by remember { mutableStateOf(false) }
    var wholeWord by remember { mutableStateOf(false) }
    var useRegex by remember { mutableStateOf(false) }
    var activeMatchIndex by remember { mutableIntStateOf(0) }

    // Menus & overlays
    var menuExpanded by remember { mutableStateOf(false) }
    var menuView by remember { mutableStateOf(MenuView.ROOT) }
    var showPreferences by remember { mutableStateOf(false) }
    var showHistory by remember { mutableStateOf(false) }
    var showProperties by remember { mutableStateOf(false) }
    var showEncoding by remember { mutableStateOf(false) }
    var showLineBreak by remember { mutableStateOf(false) }
    var showGoToLine by remember { mutableStateOf(false) }
    var showHelp by remember { mutableStateOf(false) }
    var showInfo by remember { mutableStateOf(false) }
    var pendingLargeFile by remember { mutableStateOf<PendingLargeFile?>(null) }
    var pendingGuardAction by remember { mutableStateOf<PendingGuardAction?>(null) }

    val currentText = editorValue.text
    val isDirty = currentText != savedText
    val isUntitled = fileUri == null
    val isLargeFile = byteSize >= TextDocumentEngine.LARGE_FILE_BYTES
    val lineCount = remember(currentText) { TextDocumentEngine.countLines(currentText) }
    val wordCount = remember(currentText) { TextDocumentEngine.countWords(currentText) }
    val (cursorLine, cursorCol) = remember(currentText, editorValue.selection.start) {
        TextDocumentEngine.offsetToLineCol(currentText, editorValue.selection.start)
    }

    val searchResult = remember(findOpen, currentText, findQuery, caseSensitive, wholeWord, useRegex) {
        if (!findOpen || findQuery.isEmpty()) null
        else TextDocumentEngine.findMatches(currentText, findQuery, caseSensitive, wholeWord, useRegex)
    }

    fun showMessage(msg: String) {
        scope.launch { snackbarHostState.showSnackbar(msg) }
    }

    fun pushEdit(next: TextFieldValue) {
        if (next.text != editorValue.text) {
            undoStack.add(editorValue)
            if (undoStack.size > 150) undoStack.removeAt(0)
            redoStack.clear()
        }
        editorValue = next
    }

    fun recordRecent(uri: Uri, name: String, enc: EncodingOption, lb: LineBreakStyle, size: Long, line: Int) {
        val existing = recentFiles.firstOrNull { it.uriString == uri.toString() }
        val entry = RecentFileEntry(
            uriString = uri.toString(),
            name = name,
            encoding = enc.label,
            lineBreak = lb.label,
            byteSize = size,
            lastLine = line,
            pinned = existing?.pinned ?: false,
            lastOpenedMillis = System.currentTimeMillis(),
        )
        recentFiles.removeAll { it.uriString == uri.toString() }
        recentFiles.add(0, entry)
        store.saveRecentFiles(recentFiles.toList())
    }

    fun queryMeta(uri: Uri): Pair<String, Long> {
        var name = uri.lastPathSegment ?: "document.txt"
        var size = 0L
        context.contentResolver.query(
            uri,
            arrayOf(OpenableColumns.DISPLAY_NAME, OpenableColumns.SIZE),
            null,
            null,
            null,
        )?.use { cursor ->
            if (cursor.moveToFirst()) {
                val nameIdx = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                val sizeIdx = cursor.getColumnIndex(OpenableColumns.SIZE)
                if (nameIdx >= 0 && !cursor.isNull(nameIdx)) name = cursor.getString(nameIdx)
                if (sizeIdx >= 0 && !cursor.isNull(sizeIdx)) size = cursor.getLong(sizeIdx)
            }
        }
        return name to size
    }

    fun resetToEmpty() {
        fileUri = null
        fileName = "textEd"
        editorValue = TextFieldValue("")
        savedText = ""
        rawBytes = null
        encoding = EncodingOption.UTF_8
        lineBreak = LineBreakStyle.LF
        byteSize = 0L
        readOnly = false
        largeBannerDismissed = false
        undoStack.clear()
        redoStack.clear()
    }

    fun loadUri(uri: Uri, name: String, openReadOnly: Boolean, initialLine: Int = 1) {
        runCatching {
            runCatching {
                context.contentResolver.takePersistableUriPermission(
                    uri,
                    Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION,
                )
            }
            val bytes = context.contentResolver.openInputStream(uri)?.use { it.readBytes() } ?: ByteArray(0)
            val detectedEncoding = TextDocumentEngine.detectEncoding(bytes)
            val decoded = TextDocumentEngine.decodeBytes(bytes, detectedEncoding)
            val targetOffset = TextDocumentEngine.lineToOffset(decoded, initialLine)
            fileUri = uri
            fileName = name
            rawBytes = bytes
            editorValue = TextFieldValue(decoded, selection = TextRange(targetOffset))
            savedText = decoded
            encoding = detectedEncoding
            lineBreak = TextDocumentEngine.detectLineBreakStyle(decoded)
            byteSize = bytes.size.toLong()
            readOnly = openReadOnly
            largeBannerDismissed = false
            undoStack.clear()
            redoStack.clear()
            recordRecent(uri, name, detectedEncoding, lineBreak, byteSize, initialLine)
        }.onFailure {
            showMessage("Could not open file")
        }
    }

    fun requestOpenUri(uri: Uri, initialLine: Int = 1) {
        val (name, size) = queryMeta(uri)
        if (TextDocumentEngine.classifyFileTier(size) == FileTier.VERY_LARGE) {
            pendingLargeFile = PendingLargeFile(uri, name, size)
        } else {
            loadUri(uri, name, openReadOnly = false, initialLine = initialLine)
        }
    }

    fun writeToUri(uri: Uri, name: String): Boolean {
        val payload = TextDocumentEngine.encodeText(currentText, encoding, lineBreak)
        return runCatching {
            context.contentResolver.openOutputStream(uri, "wt")?.use { it.write(payload) }
                ?: error("Output stream unavailable")
            rawBytes = payload
            fileUri = uri
            fileName = name
            savedText = currentText
            byteSize = payload.size.toLong()
            recordRecent(uri, name, encoding, lineBreak, byteSize, cursorLine)
            val backupNote = if (preferences.autoBackup) {
                " · ${TextDocumentEngine.getBackupFileName(name)} pending folder grant"
            } else {
                ""
            }
            showMessage("Saved $name$backupNote")
            true
        }.getOrElse {
            showMessage("Could not save file")
            false
        }
    }

    val openLauncher = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { uri ->
        if (uri != null) requestOpenUri(uri)
    }

    val saveAsLauncher = rememberLauncherForActivityResult(ActivityResultContracts.CreateDocument("text/plain")) { uri ->
        if (uri != null) {
            val (name, _) = queryMeta(uri)
            writeToUri(uri, name)
        }
    }

    fun saveCurrent(): Boolean {
        val uri = fileUri
        if (uri == null) {
            saveAsLauncher.launch("untitled.txt")
            return false
        }
        return writeToUri(uri, fileName)
    }

    fun executeGuardAction(action: PendingGuardAction) {
        when (action) {
            PendingGuardAction.NewFile -> resetToEmpty()
            PendingGuardAction.OpenPicker -> openLauncher.launch(
                arrayOf("text/*", "application/json", "application/xml", "application/javascript")
            )
            is PendingGuardAction.OpenRecent -> {
                requestOpenUri(Uri.parse(action.entry.uriString), initialLine = action.entry.lastLine)
            }
        }
    }

    fun requestGuarded(action: PendingGuardAction) {
        if (isDirty) pendingGuardAction = action else executeGuardAction(action)
    }

    fun recordClipboardHistory(snippet: String) {
        if (!preferences.saveClipboardHistory || snippet.isEmpty()) return
        val updated = TextDocumentEngine.upsertClipboardItem(
            existing = clipboardItems.toList(),
            rawText = snippet,
            id = System.currentTimeMillis().toString(),
            createdAt = "Just now",
        )
        clipboardItems.clear()
        clipboardItems.addAll(updated)
        store.savePinnedClipboard(updated)
    }

    fun copyTextToSystem(text: String) {
        if (text.isEmpty()) {
            showMessage("Nothing to copy")
            return
        }
        lastCopiedSnippet = text
        val cm = context.getSystemService(Context.CLIPBOARD_SERVICE) as? ClipboardManager
        cm?.setPrimaryClip(ClipData.newPlainText("textEd", text))
        recordClipboardHistory(text)
    }

    fun insertAtSelection(snippet: String) {
        if (readOnly) return
        val start = editorValue.selection.min.coerceIn(0, currentText.length)
        val end = editorValue.selection.max.coerceIn(start, currentText.length)
        val nextText = currentText.replaceRange(start, end, snippet)
        val cursor = start + snippet.length
        pushEdit(TextFieldValue(nextText, selection = TextRange(cursor)))
    }

    fun copySelection() {
        val sel = editorValue.selection
        val selected = if (!sel.collapsed) {
            currentText.substring(sel.min.coerceIn(0, currentText.length), sel.max.coerceIn(0, currentText.length))
        } else {
            val lineStart = TextDocumentEngine.lineToOffset(currentText, cursorLine)
            val lineEnd = TextDocumentEngine.lineToOffset(currentText, cursorLine + 1).let {
                if (it > lineStart && currentText.getOrNull(it - 1) == '\n') it - 1 else it
            }
            currentText.substring(lineStart, lineEnd)
        }
        if (selected.isEmpty()) {
            showMessage("Nothing to copy")
        } else {
            copyTextToSystem(selected)
            showMessage("Copied")
        }
    }

    fun cutSelection() {
        if (readOnly) return
        val sel = editorValue.selection
        if (sel.collapsed) {
            showMessage("Select text to cut")
            return
        }
        val selected = currentText.substring(sel.min, sel.max)
        copyTextToSystem(selected)
        val nextText = currentText.removeRange(sel.min, sel.max)
        pushEdit(TextFieldValue(nextText, selection = TextRange(sel.min)))
        showMessage("Cut")
    }

    fun pasteAtCursor() {
        if (readOnly) return
        val cm = context.getSystemService(Context.CLIPBOARD_SERVICE) as? ClipboardManager
        val fromSystem = cm?.primaryClip?.getItemAt(0)?.coerceToText(context)?.toString().orEmpty()
        val payload = fromSystem.ifEmpty { lastCopiedSnippet }
        if (payload.isEmpty()) {
            showMessage("Clipboard is empty")
            return
        }
        insertAtSelection(payload)
        recordClipboardHistory(payload)
    }

    fun addFromSystemClipboard() {
        val cm = context.getSystemService(Context.CLIPBOARD_SERVICE) as? ClipboardManager
        val clipText = cm?.primaryClip?.getItemAt(0)?.coerceToText(context)?.toString().orEmpty()
        if (clipText.isEmpty()) {
            showMessage("System clipboard is empty")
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
        showMessage("Added from clipboard")
    }

    fun jumpToMatch(targetIndex: Int) {
        val matches = searchResult?.matches ?: return
        if (matches.isEmpty()) return
        val wrapped = ((targetIndex % matches.size) + matches.size) % matches.size
        activeMatchIndex = wrapped
        val match = matches[wrapped]
        editorValue = editorValue.copy(selection = TextRange(match.start, match.end))
    }

    LaunchedEffect(incomingUri) {
        val uri = incomingUri ?: return@LaunchedEffect
        requestOpenUri(uri)
        onConsumeIncomingUri()
    }

    LaunchedEffect(preferences.toolbarMode) {
        if (preferences.toolbarMode != ToolbarMode.HIDDEN) {
            lastVisibleToolbarMode = preferences.toolbarMode
        }
    }

    val viewportBg = if (preferences.viewportThemeMode == ViewportThemeMode.CUSTOM) {
        parseHexColor(preferences.customBgHex, MaterialTheme.colorScheme.surfaceContainerLowest)
    } else {
        MaterialTheme.colorScheme.surfaceContainerLowest
    }
    val viewportFg = if (preferences.viewportThemeMode == ViewportThemeMode.CUSTOM) {
        parseHexColor(preferences.customFgHex, MaterialTheme.colorScheme.onSurface)
    } else {
        MaterialTheme.colorScheme.onSurface
    }
    val selectionAccent = if (preferences.viewportThemeMode == ViewportThemeMode.CUSTOM) {
        parseHexColor(preferences.customSelectionHex, MaterialTheme.colorScheme.primary)
    } else {
        MaterialTheme.colorScheme.primary
    }
    val selectionColors = remember(selectionAccent) {
        TextSelectionColors(
            handleColor = selectionAccent,
            backgroundColor = selectionAccent.copy(alpha = 0.28f),
        )
    }
    val editorFontFamily = when (preferences.fontFamily) {
        ViewportFont.SANS -> FontFamily.SansSerif
        ViewportFont.MONO -> FontFamily.Monospace
        ViewportFont.SERIF -> FontFamily.Serif
    }

    ModalNavigationDrawer(
        drawerState = drawerState,
        drawerContent = {
            ClipboardDrawerContent(
                items = clipboardItems.toList(),
                historyEnabled = preferences.saveClipboardHistory,
                onToggleHistory = { enabled ->
                    onUpdatePreferences(preferences.copy(saveClipboardHistory = enabled))
                    showMessage(if (enabled) "Clipboard history on" else "Clipboard history off")
                },
                onAddFromSystemClipboard = { addFromSystemClipboard() },
                onInsert = { snippet ->
                    insertAtSelection(snippet)
                    showMessage("Inserted snippet")
                },
                onCopy = { snippet ->
                    copyTextToSystem(snippet)
                    showMessage("Copied snippet")
                },
                onTogglePin = { id ->
                    val updated = clipboardItems.map {
                        if (it.id == id) it.copy(pinned = !it.pinned) else it
                    }
                    clipboardItems.clear()
                    clipboardItems.addAll(updated)
                    store.savePinnedClipboard(updated)
                },
                onDelete = { id ->
                    clipboardItems.removeAll { it.id == id }
                    store.savePinnedClipboard(clipboardItems.toList())
                },
                onClearUnpinned = {
                    clipboardItems.removeAll { !it.pinned }
                    store.savePinnedClipboard(clipboardItems.toList())
                    showMessage("Cleared unpinned snippets")
                },
                onClose = { scope.launch { drawerState.close() } },
            )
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
                            overflow = TextOverflow.Ellipsis,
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
                            IconButton(onClick = {
                                menuView = MenuView.ROOT
                                menuExpanded = true
                            }) {
                                Icon(Icons.Outlined.MoreVert, contentDescription = "More options")
                            }
                            DropdownMenu(
                                expanded = menuExpanded,
                                onDismissRequest = {
                                    menuExpanded = false
                                    menuView = MenuView.ROOT
                                },
                            ) {
                                when (menuView) {
                                    MenuView.ROOT -> {
                                        DropdownMenuItem(
                                            text = { Text("File") },
                                            leadingIcon = { Icon(Icons.Outlined.FolderOpen, contentDescription = null) },
                                            trailingIcon = { Icon(Icons.Outlined.ChevronRight, contentDescription = null) },
                                            onClick = { menuView = MenuView.FILE },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Edit") },
                                            leadingIcon = { Icon(Icons.Outlined.Edit, contentDescription = null) },
                                            trailingIcon = { Icon(Icons.Outlined.ChevronRight, contentDescription = null) },
                                            onClick = { menuView = MenuView.EDIT },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Go to line") },
                                            leadingIcon = { Icon(Icons.Outlined.Tag, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                showGoToLine = true
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Search") },
                                            leadingIcon = { Icon(Icons.Outlined.Search, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                findOpen = true
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Read only") },
                                            leadingIcon = {
                                                Icon(
                                                    if (readOnly) Icons.Outlined.Lock else Icons.Outlined.LockOpen,
                                                    contentDescription = null,
                                                )
                                            },
                                            trailingIcon = {
                                                if (readOnly) Icon(Icons.Outlined.Check, contentDescription = null)
                                            },
                                            onClick = {
                                                readOnly = !readOnly
                                                largeBannerDismissed = false
                                                menuExpanded = false
                                            },
                                        )
                                        HorizontalDivider()
                                        DropdownMenuItem(
                                            text = { Text("Preferences") },
                                            leadingIcon = { Icon(Icons.Outlined.Tune, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                showPreferences = true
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

                                    MenuView.FILE -> {
                                        DropdownMenuItem(
                                            text = { Text("File", fontWeight = FontWeight.SemiBold) },
                                            leadingIcon = {
                                                Icon(Icons.AutoMirrored.Outlined.ArrowBack, contentDescription = "Back")
                                            },
                                            onClick = { menuView = MenuView.ROOT },
                                        )
                                        HorizontalDivider()
                                        DropdownMenuItem(
                                            text = { Text("History") },
                                            leadingIcon = { Icon(Icons.Outlined.History, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                showHistory = true
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Save") },
                                            leadingIcon = { Icon(Icons.Outlined.Save, contentDescription = null) },
                                            enabled = !readOnly,
                                            onClick = {
                                                menuExpanded = false
                                                saveCurrent()
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Save as") },
                                            leadingIcon = { Icon(Icons.Outlined.SaveAs, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                saveAsLauncher.launch(if (isUntitled) "untitled.txt" else fileName)
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Open") },
                                            leadingIcon = { Icon(Icons.Outlined.FolderOpen, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                requestGuarded(PendingGuardAction.OpenPicker)
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("New") },
                                            leadingIcon = { Icon(Icons.Outlined.NoteAdd, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                requestGuarded(PendingGuardAction.NewFile)
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Properties") },
                                            leadingIcon = { Icon(Icons.Outlined.Description, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                showProperties = true
                                            },
                                        )
                                    }

                                    MenuView.EDIT -> {
                                        DropdownMenuItem(
                                            text = { Text("Edit", fontWeight = FontWeight.SemiBold) },
                                            leadingIcon = {
                                                Icon(Icons.AutoMirrored.Outlined.ArrowBack, contentDescription = "Back")
                                            },
                                            onClick = { menuView = MenuView.ROOT },
                                        )
                                        HorizontalDivider()
                                        DropdownMenuItem(
                                            text = { Text("Select all") },
                                            leadingIcon = { Icon(Icons.Outlined.SelectAll, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                editorValue = editorValue.copy(selection = TextRange(0, currentText.length))
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Unselect all") },
                                            leadingIcon = { Icon(Icons.Outlined.Deselect, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                editorValue = editorValue.copy(selection = TextRange(editorValue.selection.end))
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Copy") },
                                            leadingIcon = { Icon(Icons.Outlined.ContentCopy, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                copySelection()
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Cut") },
                                            leadingIcon = { Icon(Icons.Outlined.ContentCut, contentDescription = null) },
                                            enabled = !readOnly,
                                            onClick = {
                                                menuExpanded = false
                                                cutSelection()
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Paste") },
                                            leadingIcon = { Icon(Icons.Outlined.ContentPaste, contentDescription = null) },
                                            enabled = !readOnly,
                                            onClick = {
                                                menuExpanded = false
                                                pasteAtCursor()
                                            },
                                        )
                                        HorizontalDivider()
                                        DropdownMenuItem(
                                            text = { Text("Character code (${encoding.label})") },
                                            leadingIcon = { Icon(Icons.Outlined.Code, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                showEncoding = true
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Line breaks (${lineBreak.label})") },
                                            leadingIcon = { Icon(Icons.Outlined.SwapVert, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                showLineBreak = true
                                            },
                                        )
                                    }
                                }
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
                    if (!largeBannerDismissed && (isLargeFile || readOnly)) {
                        Surface(
                            color = if (readOnly) MaterialTheme.colorScheme.secondaryContainer
                            else MaterialTheme.colorScheme.tertiaryContainer,
                            modifier = Modifier.fillMaxWidth(),
                        ) {
                            Row(
                                modifier = Modifier.padding(horizontal = 12.dp, vertical = 6.dp),
                                verticalAlignment = Alignment.CenterVertically,
                                horizontalArrangement = Arrangement.SpaceBetween,
                            ) {
                                Text(
                                    text = if (isLargeFile) "Wrap & highlighting paused" else "Read only mode",
                                    style = MaterialTheme.typography.bodySmall,
                                    color = if (readOnly) MaterialTheme.colorScheme.onSecondaryContainer
                                    else MaterialTheme.colorScheme.onTertiaryContainer,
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

                    if (findOpen) {
                        FindReplaceBar(
                            findQuery = findQuery,
                            replaceQuery = replaceQuery,
                            replaceOpen = replaceOpen,
                            caseSensitive = caseSensitive,
                            wholeWord = wholeWord,
                            useRegex = useRegex,
                            matchCount = searchResult?.matches?.size ?: 0,
                            activeMatchIndex = activeMatchIndex,
                            error = searchResult?.error,
                            readOnly = readOnly,
                            onFindQueryChange = {
                                findQuery = it
                                activeMatchIndex = 0
                            },
                            onReplaceQueryChange = { replaceQuery = it },
                            onToggleReplace = { replaceOpen = !replaceOpen },
                            onToggleCase = { caseSensitive = !caseSensitive },
                            onToggleWholeWord = { wholeWord = !wholeWord },
                            onToggleRegex = { useRegex = !useRegex },
                            onPrev = { jumpToMatch(activeMatchIndex - 1) },
                            onNext = { jumpToMatch(activeMatchIndex + 1) },
                            onReplaceOne = {
                                if (!readOnly && searchResult != null && searchResult.matches.isNotEmpty()) {
                                    val idx = activeMatchIndex.coerceIn(0, searchResult.matches.lastIndex)
                                    val m = searchResult.matches[idx]
                                    val nextText = currentText.replaceRange(m.start, m.end, replaceQuery)
                                    pushEdit(
                                        TextFieldValue(
                                            nextText,
                                            selection = TextRange(m.start, m.start + replaceQuery.length),
                                        )
                                    )
                                }
                            },
                            onReplaceAll = {
                                if (!readOnly && findQuery.isNotEmpty()) {
                                    val (replaced, count) = TextDocumentEngine.replaceAllSinglePass(
                                        source = currentText,
                                        query = findQuery,
                                        replacement = replaceQuery,
                                        ignoreCase = !caseSensitive,
                                        wholeWord = wholeWord,
                                        useRegex = useRegex,
                                    )
                                    if (count > 0) {
                                        pushEdit(TextFieldValue(replaced, selection = TextRange(0)))
                                        showMessage("Replaced $count occurrence(s)")
                                    } else {
                                        showMessage("No matches found")
                                    }
                                }
                            },
                            onClose = {
                                findOpen = false
                                replaceOpen = false
                            },
                        )
                    }

                    val effectiveWrap = preferences.wordWrap && !isLargeFile
                    val vScroll = rememberScrollState()
                    val hScroll = rememberScrollState()
                    val textStyle = TextStyle(
                        color = viewportFg,
                        fontFamily = editorFontFamily,
                        fontSize = preferences.fontSizeSp.sp,
                        lineHeight = (preferences.fontSizeSp * preferences.lineHeight).sp,
                    )

                    CompositionLocalProvider(LocalTextSelectionColors provides selectionColors) {
                        Row(
                            modifier = Modifier
                                .weight(1f)
                                .fillMaxWidth()
                                .background(viewportBg)
                                .verticalScroll(vScroll)
                                .padding(
                                    top = 10.dp,
                                    bottom = if (preferences.toolbarMode == ToolbarMode.FLOATING) 84.dp else 16.dp,
                                ),
                        ) {
                            if (preferences.showLineNumbers) {
                                val gutterText = remember(lineCount) {
                                    (1..lineCount).joinToString("\n")
                                }
                                Text(
                                    text = gutterText,
                                    style = textStyle.copy(
                                        color = viewportFg.copy(alpha = 0.42f),
                                        textAlign = TextAlign.End,
                                    ),
                                    modifier = Modifier
                                        .padding(start = 8.dp, end = 10.dp)
                                        .width((lineCount.toString().length.coerceAtLeast(2) * 10 + 8).dp),
                                )
                            }

                            BasicTextField(
                                value = editorValue,
                                onValueChange = { next ->
                                    if (!readOnly) pushEdit(next)
                                    else editorValue = editorValue.copy(selection = next.selection)
                                },
                                readOnly = readOnly,
                                textStyle = textStyle,
                                cursorBrush = SolidColor(selectionAccent),
                                modifier = Modifier
                                    .weight(1f)
                                    .let { if (effectiveWrap) it else it.horizontalScroll(hScroll) }
                                    .padding(
                                        start = if (preferences.showLineNumbers) 0.dp else 14.dp,
                                        end = 14.dp,
                                    ),
                                decorationBox = { inner ->
                                    Box {
                                        if (currentText.isEmpty()) {
                                            Text(
                                                text = "Tap to start typing…",
                                                style = textStyle.copy(color = viewportFg.copy(alpha = 0.4f)),
                                            )
                                        }
                                        inner()
                                    }
                                },
                            )
                        }
                    }

                    // Clickable Status Bar
                    Row(
                        modifier = Modifier
                            .fillMaxWidth()
                            .background(MaterialTheme.colorScheme.surfaceContainerLow)
                            .padding(horizontal = 10.dp, vertical = 4.dp),
                        horizontalArrangement = Arrangement.SpaceBetween,
                        verticalAlignment = Alignment.CenterVertically,
                    ) {
                        Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                            Text(
                                text = "Ln $cursorLine, Col $cursorCol",
                                style = MaterialTheme.typography.labelSmall,
                                color = MaterialTheme.colorScheme.onSurfaceVariant,
                                modifier = Modifier.clickable { showGoToLine = true },
                            )
                            Text("·", style = MaterialTheme.typography.labelSmall)
                            Text(
                                text = TextDocumentEngine.formatBytes(byteSize),
                                style = MaterialTheme.typography.labelSmall,
                                color = MaterialTheme.colorScheme.onSurfaceVariant,
                            )
                        }
                        Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                            Text(
                                text = encoding.label,
                                style = MaterialTheme.typography.labelSmall,
                                fontWeight = FontWeight.Medium,
                                color = MaterialTheme.colorScheme.onSurfaceVariant,
                                modifier = Modifier.clickable { showEncoding = true },
                            )
                            Text("·", style = MaterialTheme.typography.labelSmall)
                            Text(
                                text = lineBreak.label,
                                style = MaterialTheme.typography.labelSmall,
                                fontWeight = FontWeight.Medium,
                                color = MaterialTheme.colorScheme.onSurfaceVariant,
                                modifier = Modifier.clickable { showLineBreak = true },
                            )
                        }
                    }

                    if (preferences.toolbarMode == ToolbarMode.DOCKED) {
                        DynamicEditorToolbar(
                            order = preferences.toolbarOrder,
                            enabled = preferences.enabledToolbarActions,
                            canUndo = undoStack.isNotEmpty(),
                            canRedo = redoStack.isNotEmpty(),
                            tabLabel = preferences.tabMode.shortLabel,
                            selectMode = selectMode,
                            wordWrap = preferences.wordWrap,
                            readOnly = readOnly,
                            onAction = { action ->
                                when (action) {
                                    ToolbarActionId.UNDO -> if (undoStack.isNotEmpty()) {
                                        redoStack.add(editorValue)
                                        editorValue = undoStack.removeAt(undoStack.lastIndex)
                                    }
                                    ToolbarActionId.REDO -> if (redoStack.isNotEmpty()) {
                                        undoStack.add(editorValue)
                                        editorValue = redoStack.removeAt(redoStack.lastIndex)
                                    }
                                    ToolbarActionId.TAB -> insertAtSelection(preferences.tabMode.text)
                                    ToolbarActionId.SELECT -> selectMode = !selectMode
                                    ToolbarActionId.SELECT_ALL -> {
                                        val isAll = editorValue.selection.start == 0 &&
                                            editorValue.selection.end == currentText.length &&
                                            currentText.isNotEmpty()
                                        editorValue = if (isAll) {
                                            editorValue.copy(selection = TextRange(currentText.length))
                                        } else {
                                            editorValue.copy(selection = TextRange(0, currentText.length))
                                        }
                                    }
                                    ToolbarActionId.FIND -> findOpen = !findOpen
                                    ToolbarActionId.CLIPBOARD -> scope.launch { drawerState.open() }
                                    ToolbarActionId.WRAP -> {
                                        onUpdatePreferences(preferences.copy(wordWrap = !preferences.wordWrap))
                                    }
                                    ToolbarActionId.CUT -> cutSelection()
                                    ToolbarActionId.COPY -> copySelection()
                                    ToolbarActionId.PASTE -> pasteAtCursor()
                                    ToolbarActionId.SAVE -> saveCurrent()
                                    ToolbarActionId.COLLAPSE -> {
                                        lastVisibleToolbarMode = ToolbarMode.DOCKED
                                        onUpdatePreferences(preferences.copy(toolbarMode = ToolbarMode.HIDDEN))
                                    }
                                }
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
                            .padding(horizontal = 12.dp, vertical = 12.dp),
                    ) {
                        DynamicEditorToolbar(
                            order = preferences.toolbarOrder,
                            enabled = preferences.enabledToolbarActions,
                            canUndo = undoStack.isNotEmpty(),
                            canRedo = redoStack.isNotEmpty(),
                            tabLabel = preferences.tabMode.shortLabel,
                            selectMode = selectMode,
                            wordWrap = preferences.wordWrap,
                            readOnly = readOnly,
                            floating = true,
                            onAction = { action ->
                                when (action) {
                                    ToolbarActionId.UNDO -> if (undoStack.isNotEmpty()) {
                                        redoStack.add(editorValue)
                                        editorValue = undoStack.removeAt(undoStack.lastIndex)
                                    }
                                    ToolbarActionId.REDO -> if (redoStack.isNotEmpty()) {
                                        undoStack.add(editorValue)
                                        editorValue = redoStack.removeAt(redoStack.lastIndex)
                                    }
                                    ToolbarActionId.TAB -> insertAtSelection(preferences.tabMode.text)
                                    ToolbarActionId.SELECT -> selectMode = !selectMode
                                    ToolbarActionId.SELECT_ALL -> {
                                        val isAll = editorValue.selection.start == 0 &&
                                            editorValue.selection.end == currentText.length &&
                                            currentText.isNotEmpty()
                                        editorValue = if (isAll) {
                                            editorValue.copy(selection = TextRange(currentText.length))
                                        } else {
                                            editorValue.copy(selection = TextRange(0, currentText.length))
                                        }
                                    }
                                    ToolbarActionId.FIND -> findOpen = !findOpen
                                    ToolbarActionId.CLIPBOARD -> scope.launch { drawerState.open() }
                                    ToolbarActionId.WRAP -> {
                                        onUpdatePreferences(preferences.copy(wordWrap = !preferences.wordWrap))
                                    }
                                    ToolbarActionId.CUT -> cutSelection()
                                    ToolbarActionId.COPY -> copySelection()
                                    ToolbarActionId.PASTE -> pasteAtCursor()
                                    ToolbarActionId.SAVE -> saveCurrent()
                                    ToolbarActionId.COLLAPSE -> {
                                        lastVisibleToolbarMode = ToolbarMode.FLOATING
                                        onUpdatePreferences(preferences.copy(toolbarMode = ToolbarMode.HIDDEN))
                                    }
                                }
                            },
                        )
                    }
                }
            }
        }
    }

    if (showPreferences) {
        PreferencesSheet(
            preferences = preferences,
            onUpdate = onUpdatePreferences,
            onDismiss = { showPreferences = false },
        )
    }

    if (showHistory) {
        HistoryDialog(
            items = recentFiles.toList(),
            onOpen = { entry -> requestGuarded(PendingGuardAction.OpenRecent(entry)) },
            onTogglePin = { uriStr ->
                val updated = recentFiles.map {
                    if (it.uriString == uriStr) it.copy(pinned = !it.pinned) else it
                }
                recentFiles.clear()
                recentFiles.addAll(updated)
                store.saveRecentFiles(updated)
            },
            onRemove = { uriStr ->
                recentFiles.removeAll { it.uriString == uriStr }
                store.saveRecentFiles(recentFiles.toList())
            },
            onClearAll = {
                recentFiles.clear()
                store.saveRecentFiles(emptyList())
                showMessage("History cleared")
            },
            onDismiss = { showHistory = false },
        )
    }

    if (showProperties) {
        PropertiesDialog(
            fileName = if (isUntitled) "textEd (unsaved)" else fileName,
            uriLabel = fileUri?.toString() ?: "Not saved yet",
            byteSize = byteSize,
            lineCount = lineCount,
            wordCount = wordCount,
            charCount = currentText.length,
            encoding = encoding,
            lineBreak = lineBreak,
            onDismiss = { showProperties = false },
        )
    }

    if (showEncoding) {
        EncodingDialog(
            current = encoding,
            onSelect = { nextEnc, reopen ->
                encoding = nextEnc
                val bytes = rawBytes
                if (reopen && bytes != null) {
                    val decoded = TextDocumentEngine.decodeBytes(bytes, nextEnc)
                    editorValue = TextFieldValue(decoded)
                    savedText = decoded
                    showMessage("Reopened with ${nextEnc.label}")
                } else {
                    showMessage("Will save as ${nextEnc.label}")
                }
            },
            onDismiss = { showEncoding = false },
        )
    }

    if (showLineBreak) {
        LineBreakDialog(
            current = lineBreak,
            onSelect = { nextLb ->
                lineBreak = nextLb
                showMessage("Line breaks set to ${nextLb.label}")
            },
            onDismiss = { showLineBreak = false },
        )
    }

    if (showGoToLine) {
        GoToLineDialog(
            maxLine = lineCount,
            currentLine = cursorLine,
            onJump = { line ->
                val offset = TextDocumentEngine.lineToOffset(currentText, line)
                editorValue = editorValue.copy(selection = TextRange(offset))
                showMessage("Jumped to line $line")
            },
            onDismiss = { showGoToLine = false },
        )
    }

    if (showHelp) {
        HelpDialog(onDismiss = { showHelp = false })
    }

    if (showInfo) {
        InfoDialog(
            onOpenHelp = {
                showInfo = false
                showHelp = true
            },
            onDismiss = { showInfo = false },
        )
    }

    pendingLargeFile?.let { pending ->
        VeryLargeFileDialog(
            fileName = pending.name,
            byteSize = pending.byteSize,
            onReadOnly = {
                pendingLargeFile = null
                loadUri(pending.uri, pending.name, openReadOnly = true)
            },
            onEditAnyway = {
                pendingLargeFile = null
                loadUri(pending.uri, pending.name, openReadOnly = false)
            },
            onCancel = { pendingLargeFile = null },
        )
    }

    pendingGuardAction?.let { action ->
        UnsavedChangesDialog(
            fileName = if (isUntitled) "textEd" else fileName,
            onSaveAndContinue = {
                val saved = saveCurrent()
                pendingGuardAction = null
                if (saved) executeGuardAction(action)
            },
            onDiscardAndContinue = {
                pendingGuardAction = null
                executeGuardAction(action)
            },
            onCancel = { pendingGuardAction = null },
        )
    }
}

@Composable
private fun FindReplaceBar(
    findQuery: String,
    replaceQuery: String,
    replaceOpen: Boolean,
    caseSensitive: Boolean,
    wholeWord: Boolean,
    useRegex: Boolean,
    matchCount: Int,
    activeMatchIndex: Int,
    error: String?,
    readOnly: Boolean,
    onFindQueryChange: (String) -> Unit,
    onReplaceQueryChange: (String) -> Unit,
    onToggleReplace: () -> Unit,
    onToggleCase: () -> Unit,
    onToggleWholeWord: () -> Unit,
    onToggleRegex: () -> Unit,
    onPrev: () -> Unit,
    onNext: () -> Unit,
    onReplaceOne: () -> Unit,
    onReplaceAll: () -> Unit,
    onClose: () -> Unit,
) {
    Surface(
        color = MaterialTheme.colorScheme.surfaceContainer,
        modifier = Modifier.fillMaxWidth(),
    ) {
        Column(
            modifier = Modifier.padding(horizontal = 10.dp, vertical = 6.dp),
            verticalArrangement = Arrangement.spacedBy(6.dp),
        ) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                OutlinedTextField(
                    value = findQuery,
                    onValueChange = onFindQueryChange,
                    placeholder = { Text("Find") },
                    singleLine = true,
                    isError = error != null,
                    modifier = Modifier.weight(1f),
                )
                IconButton(onClick = onPrev, enabled = matchCount > 0) {
                    Icon(Icons.Outlined.KeyboardArrowUp, contentDescription = "Previous match")
                }
                IconButton(onClick = onNext, enabled = matchCount > 0) {
                    Icon(Icons.Outlined.KeyboardArrowDown, contentDescription = "Next match")
                }
                IconButton(onClick = onToggleReplace) {
                    Icon(Icons.Outlined.FindReplace, contentDescription = "Toggle replace")
                }
                IconButton(onClick = onClose) {
                    Icon(Icons.Outlined.Close, contentDescription = "Close find")
                }
            }
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Row(horizontalArrangement = Arrangement.spacedBy(4.dp)) {
                    TextButton(onClick = onToggleCase) {
                        Text("Aa", fontWeight = if (caseSensitive) FontWeight.Bold else FontWeight.Normal)
                    }
                    TextButton(onClick = onToggleWholeWord) {
                        Text("ab", fontWeight = if (wholeWord) FontWeight.Bold else FontWeight.Normal)
                    }
                    TextButton(onClick = onToggleRegex) {
                        Text(".*", fontWeight = if (useRegex) FontWeight.Bold else FontWeight.Normal)
                    }
                }
                val statusLabel = when {
                    error != null -> error
                    findQuery.isEmpty() -> ""
                    matchCount == 0 -> "No matches"
                    else -> "${activeMatchIndex.coerceIn(0, matchCount - 1) + 1} / $matchCount"
                }
                Text(
                    text = statusLabel,
                    style = MaterialTheme.typography.labelSmall,
                    color = if (error != null) MaterialTheme.colorScheme.error
                    else MaterialTheme.colorScheme.onSurfaceVariant,
                )
            }
            if (replaceOpen) {
                Row(
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.spacedBy(6.dp),
                ) {
                    OutlinedTextField(
                        value = replaceQuery,
                        onValueChange = onReplaceQueryChange,
                        placeholder = { Text("Replace") },
                        singleLine = true,
                        modifier = Modifier.weight(1f),
                    )
                    TextButton(onClick = onReplaceOne, enabled = !readOnly && matchCount > 0) {
                        Text("One")
                    }
                    TextButton(onClick = onReplaceAll, enabled = !readOnly && findQuery.isNotEmpty()) {
                        Text("All")
                    }
                }
            }
        }
    }
}

@Composable
private fun DynamicEditorToolbar(
    order: List<ToolbarActionId>,
    enabled: Set<ToolbarActionId>,
    canUndo: Boolean,
    canRedo: Boolean,
    tabLabel: String,
    selectMode: Boolean,
    wordWrap: Boolean,
    readOnly: Boolean,
    floating: Boolean = false,
    onAction: (ToolbarActionId) -> Unit,
) {
    val visible = order.filter { it in enabled }
    Row(
        modifier = Modifier
            .then(if (floating) Modifier else Modifier.fillMaxWidth().background(MaterialTheme.colorScheme.surfaceContainer))
            .horizontalScroll(rememberScrollState())
            .padding(horizontal = if (floating) 8.dp else 4.dp, vertical = 2.dp),
        horizontalArrangement = Arrangement.spacedBy(2.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        visible.forEach { action ->
            val isEnabled = when (action) {
                ToolbarActionId.UNDO -> canUndo && !readOnly
                ToolbarActionId.REDO -> canRedo && !readOnly
                ToolbarActionId.TAB, ToolbarActionId.CUT, ToolbarActionId.PASTE, ToolbarActionId.SAVE -> !readOnly
                else -> true
            }
            val highlighted = (action == ToolbarActionId.WRAP && wordWrap) ||
                (action == ToolbarActionId.SELECT && selectMode)

            if (action == ToolbarActionId.TAB) {
                TextButton(
                    onClick = { onAction(action) },
                    enabled = isEnabled,
                    modifier = Modifier.height(40.dp),
                ) {
                    Text(tabLabel, fontSize = 12.sp, fontWeight = FontWeight.SemiBold)
                }
            } else {
                IconButton(
                    onClick = { onAction(action) },
                    enabled = isEnabled,
                    modifier = Modifier.size(40.dp),
                ) {
                    Icon(
                        imageVector = toolbarActionIcon(action),
                        contentDescription = action.label,
                        tint = when {
                            !isEnabled -> MaterialTheme.colorScheme.onSurface.copy(alpha = 0.32f)
                            highlighted -> MaterialTheme.colorScheme.primary
                            else -> MaterialTheme.colorScheme.onSurfaceVariant
                        },
                        modifier = Modifier.size(20.dp),
                    )
                }
            }
        }
    }
}
