package wkd.texted.app.ui

import android.Manifest
import android.app.Activity
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.provider.DocumentsContract
import android.provider.OpenableColumns
import android.provider.Settings
import androidx.activity.compose.BackHandler
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.gestures.detectVerticalDragGestures
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.selection.LocalTextSelectionColors
import androidx.compose.foundation.text.selection.TextSelectionColors
import androidx.compose.material3.DrawerValue
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.ModalNavigationDrawer
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.SnackbarDuration
import androidx.compose.material3.SnackbarHost
import androidx.compose.material3.SnackbarHostState
import androidx.compose.material3.SnackbarResult
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.material3.rememberDrawerState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableLongStateOf
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.clipToBounds
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.focus.focusRequester
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.graphics.compositeOver
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.input.key.Key
import androidx.compose.ui.input.key.KeyEventType
import androidx.compose.ui.input.key.key
import androidx.compose.ui.input.key.onPreviewKeyEvent
import androidx.compose.ui.input.key.type
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalSoftwareKeyboardController
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.TextLayoutResult
import androidx.compose.ui.text.TextRange
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.TextFieldValue
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.zIndex
import androidx.core.content.ContextCompat
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleEventObserver
import androidx.lifecycle.compose.LocalLifecycleOwner
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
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
import wkd.texted.app.engine.LineBuffer
import wkd.texted.app.engine.LineBreakStyle
import wkd.texted.app.engine.LineEditPatch
import wkd.texted.app.engine.LineSearchResult
import wkd.texted.app.engine.TextDelta
import wkd.texted.app.engine.TextDocumentEngine
import java.io.File
import java.io.FilterInputStream
import java.io.InputStream
import kotlin.math.roundToInt

private enum class MenuView {
    ROOT,
    FILE,
    EDIT,
}

private sealed class UndoEntry {
    data class Segment(val patch: LineEditPatch) : UndoEntry()
    data class WordDelta(val delta: TextDelta) : UndoEntry()
}

private data class SelectionPos(
    val lineIndex: Int,
    val col: Int,
)

private data class NormalizedSelection(
    val startLine: Int,
    val startCol: Int,
    val endLine: Int,
    val endCol: Int,
)

private sealed class PendingGuardAction {
    data object NewFile : PendingGuardAction()
    data object OpenPicker : PendingGuardAction()
    data object QuitApp : PendingGuardAction()
    data class OpenRecent(val entry: RecentFileEntry) : PendingGuardAction()
}

private data class PendingLargeFile(
    val uri: Uri,
    val name: String,
    val byteSize: Long,
)

private class CountingInputStream(input: InputStream) : FilterInputStream(input) {
    var bytesRead: Long = 0L
        private set

    override fun read(): Int {
        val b = super.read()
        if (b >= 0) bytesRead++
        return b
    }

    override fun read(b: ByteArray, off: Int, len: Int): Int {
        val n = super.read(b, off, len)
        if (n > 0) bytesRead += n
        return n
    }
}

private fun hasFullStorageAccess(context: Context): Boolean =
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
        Environment.isExternalStorageManager()
    } else {
        val readGranted = ContextCompat.checkSelfPermission(
            context,
            Manifest.permission.READ_EXTERNAL_STORAGE,
        ) == PackageManager.PERMISSION_GRANTED
        val writeGranted = ContextCompat.checkSelfPermission(
            context,
            Manifest.permission.WRITE_EXTERNAL_STORAGE,
        ) == PackageManager.PERMISSION_GRANTED
        readGranted && writeGranted
    }

private fun resolvePrimaryExternalFile(uri: Uri): File? {
    if (uri.scheme == "file") return uri.path?.let { File(it) }
    val authority = uri.authority ?: return null
    if (authority == "com.android.externalstorage.documents") {
        val docId = runCatching { DocumentsContract.getDocumentId(uri) }.getOrNull() ?: return null
        val parts = docId.split(":", limit = 2)
        if (parts.size == 2 && parts[0].equals("primary", ignoreCase = true)) {
            return File(Environment.getExternalStorageDirectory(), parts[1])
        }
    }
    if (authority == "com.android.providers.downloads.documents") {
        val docId = runCatching { DocumentsContract.getDocumentId(uri) }.getOrNull() ?: return null
        if (docId.startsWith("raw:")) {
            return File(docId.removePrefix("raw:"))
        }
    }
    return null
}

private fun computeMaxSegmentLength(lines: List<String>): Int {
    var maxLen = 0
    for (i in lines.indices) {
        val len = lines[i].length
        if (len > maxLen) maxLen = len
    }
    return maxLen
}

private fun resolveLogicalLine(logicalNumbers: IntArray, segmentIndex: Int): Int {
    if (logicalNumbers.isEmpty()) return 1
    var i = segmentIndex.coerceIn(0, logicalNumbers.lastIndex)
    while (i >= 0) {
        val num = logicalNumbers[i]
        if (num > 0) return num
        i--
    }
    return 1
}

private fun normalizeSelection(a: SelectionPos?, b: SelectionPos?): NormalizedSelection? {
    if (a == null || b == null) return null
    return if (a.lineIndex < b.lineIndex || (a.lineIndex == b.lineIndex && a.col <= b.col)) {
        NormalizedSelection(a.lineIndex, a.col, b.lineIndex, b.col)
    } else {
        NormalizedSelection(b.lineIndex, b.col, a.lineIndex, a.col)
    }
}

private fun extractClipText(context: Context, cm: ClipboardManager?): String {
    val clip = runCatching { cm?.primaryClip }.getOrNull() ?: return ""
    if (clip.itemCount <= 0) return ""
    if (clip.itemCount == 1) {
        return runCatching { clip.getItemAt(0)?.coerceToText(context)?.toString().orEmpty() }
            .getOrDefault("")
    }
    val sb = StringBuilder()
    for (i in 0 until clip.itemCount) {
        val piece = runCatching { clip.getItemAt(i)?.coerceToText(context)?.toString().orEmpty() }
            .getOrDefault("")
        if (piece.isNotEmpty()) {
            if (sb.isNotEmpty()) sb.append('\n')
            sb.append(piece)
        }
    }
    return sb.toString()
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun EditorScreen(
    preferences: EditorPreferences,
    store: PreferencesStore,
    incomingUri: Uri?,
    onConsumeIncomingUri: () -> Unit,
    onUpdatePreferences: (EditorPreferences) -> Unit,
) {
    val context = LocalContext.current
    val lifecycleOwner = LocalLifecycleOwner.current
    val scope = rememberCoroutineScope()
    val snackbarHostState = remember { SnackbarHostState() }
    val drawerState = rememberDrawerState(DrawerValue.Closed)
    val lazyListState = rememberLazyListState()
    val hScroll = rememberScrollState()
    val activeFocusRequester = remember { FocusRequester() }
    val keyboardController = LocalSoftwareKeyboardController.current

    val latestPreferences by rememberUpdatedState(preferences)

    var fileUri by remember { mutableStateOf<Uri?>(null) }
    var fileName by remember { mutableStateOf("textEd") }
    var encoding by remember { mutableStateOf(EncodingOption.UTF_8) }
    var lineBreak by remember { mutableStateOf(LineBreakStyle.LF) }
    var byteSize by remember { mutableLongStateOf(0L) }
    var readOnly by remember { mutableStateOf(false) }
    var isDirty by remember { mutableStateOf(false) }
    var isBusy by remember { mutableStateOf(false) }
    var largeBannerDismissed by remember { mutableStateOf(false) }
    var wrapOverrideUnlocked by remember { mutableStateOf(false) }

    // Plain backing buffers instead of SnapshotStateList to avoid Compose snapshot churn on large files.
    // Every segment is strictly <= LineBuffer.MAX_SEGMENT_CHARS (4,096 chars); continuations rejoin with "".
    var docLines by remember { mutableStateOf(arrayListOf("")) }
    var docContinuations by remember { mutableStateOf(booleanArrayOf(false)) }
    var logicalLineNumbers by remember { mutableStateOf(intArrayOf(1)) }
    var logicalLineCount by remember { mutableIntStateOf(1) }
    var maxSegmentLen by remember { mutableIntStateOf(0) }
    var docVersion by remember { mutableIntStateOf(0) }

    var activeLineIndex by remember { mutableIntStateOf(0) }
    var activeLineField by remember { mutableStateOf(TextFieldValue("")) }
    var focusTrigger by remember { mutableIntStateOf(0) }
    var selectAllActive by remember { mutableStateOf(false) }
    var selectMode by remember { mutableStateOf(false) }
    var rangeAnchorStart by remember { mutableStateOf<SelectionPos?>(null) }
    var rangeAnchorEnd by remember { mutableStateOf<SelectionPos?>(null) }

    // Compact undo/redo supporting both line-level patches and per-word Replace All deltas.
    val undoStack = remember { mutableStateListOf<UndoEntry>() }
    val redoStack = remember { mutableStateListOf<UndoEntry>() }
    var savedUndoDepth by remember { mutableIntStateOf(0) }

    // Cached stats for Properties dialog (computed lazily off the main thread).
    var propWordCount by remember { mutableLongStateOf(0L) }
    var propCharCount by remember { mutableLongStateOf(0L) }

    val recentFiles = remember {
        mutableStateListOf<RecentFileEntry>().apply { addAll(store.loadRecentFiles()) }
    }
    val clipboardItems = remember {
        mutableStateListOf<ClipboardEntry>().apply { addAll(store.loadPinnedClipboard()) }
    }
    var lastCopiedSnippet by remember { mutableStateOf("") }
    var lastRecordedClip by remember { mutableStateOf("") }
    var lastRecordedAtMs by remember { mutableLongStateOf(0L) }

    var menuExpanded by remember { mutableStateOf(false) }
    var menuView by remember { mutableStateOf(MenuView.ROOT) }
    var findOpen by remember { mutableStateOf(false) }
    var replaceOpen by remember { mutableStateOf(false) }
    var findQuery by remember { mutableStateOf("") }
    var replaceQuery by remember { mutableStateOf("") }
    var caseSensitive by remember { mutableStateOf(false) }
    var wholeWord by remember { mutableStateOf(false) }
    var useRegex by remember { mutableStateOf(false) }
    var activeMatchIndex by remember { mutableIntStateOf(0) }
    var searchResult by remember { mutableStateOf<LineSearchResult?>(null) }
    var searchVersion by remember { mutableIntStateOf(0) }

    var showPreferences by remember { mutableStateOf(false) }
    var showHistory by remember { mutableStateOf(false) }
    var showProperties by remember { mutableStateOf(false) }
    var showEncoding by remember { mutableStateOf(false) }
    var showLineBreak by remember { mutableStateOf(false) }
    var showGoToLine by remember { mutableStateOf(false) }
    var showHelp by remember { mutableStateOf(false) }
    var showInfo by remember { mutableStateOf(false) }
    var showSaveConfirm by remember { mutableStateOf(false) }
    var showSaveAsDialog by remember { mutableStateOf(false) }
    var showStoragePrompt by remember { mutableStateOf(false) }
    var hasStoragePermission by remember { mutableStateOf(hasFullStorageAccess(context)) }
    var pendingLargeFile by remember { mutableStateOf<PendingLargeFile?>(null) }
    var pendingGuardAction by remember { mutableStateOf<PendingGuardAction?>(null) }
    var lastVisibleToolbarMode by remember {
        mutableStateOf(
            if (preferences.toolbarMode == ToolbarMode.HIDDEN) ToolbarMode.DOCKED else preferences.toolbarMode
        )
    }

    val legacyPermissionLauncher = rememberLauncherForActivityResult(
        ActivityResultContracts.RequestMultiplePermissions()
    ) {
        hasStoragePermission = hasFullStorageAccess(context)
        onUpdatePreferences(latestPreferences.copy(storagePromptSeen = true))
    }

    fun requestStoragePermission() {
        onUpdatePreferences(latestPreferences.copy(storagePromptSeen = true))
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            val intent = Intent(
                Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,
                Uri.parse("package:${context.packageName}"),
            )
            runCatching { context.startActivity(intent) }.onFailure {
                runCatching {
                    context.startActivity(Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION))
                }
            }
        } else {
            legacyPermissionLauncher.launch(
                arrayOf(
                    Manifest.permission.READ_EXTERNAL_STORAGE,
                    Manifest.permission.WRITE_EXTERNAL_STORAGE,
                )
            )
        }
    }

    fun clearRangeSelection() {
        selectMode = false
        rangeAnchorStart = null
        rangeAnchorEnd = null
    }

    fun refreshLineMetadata(nextContinuations: BooleanArray, recomputeMaxLen: Boolean = false) {
        val numbers = LineBuffer.buildLogicalLineNumbers(nextContinuations)
        docContinuations = nextContinuations
        logicalLineNumbers = numbers
        var count = 0
        for (i in nextContinuations.indices) {
            if (!nextContinuations[i]) count++
        }
        logicalLineCount = count.coerceAtLeast(1)
        if (recomputeMaxLen) {
            maxSegmentLen = computeMaxSegmentLength(docLines)
        }
    }

    fun recordClipboardHistory(snippet: String) {
        if (!latestPreferences.saveClipboardHistory || snippet.isEmpty()) return
        val now = System.currentTimeMillis()
        if (snippet == lastRecordedClip && now - lastRecordedAtMs < 300L) return
        lastRecordedClip = snippet
        lastRecordedAtMs = now
        val updated = TextDocumentEngine.upsertClipboardItem(
            existing = clipboardItems.toList(),
            rawText = snippet,
            id = now.toString(),
            createdAt = "Just now",
        )
        clipboardItems.clear()
        clipboardItems.addAll(updated)
        store.savePinnedClipboard(updated)
    }

    // Listen to system clipboard changes while history is ON so native Copy/Cut popups also save.
    DisposableEffect(preferences.saveClipboardHistory) {
        if (!preferences.saveClipboardHistory) {
            onDispose {}
        } else {
            val cm = context.getSystemService(Context.CLIPBOARD_SERVICE) as? ClipboardManager
            val listener = ClipboardManager.OnPrimaryClipChangedListener {
                val clipText = extractClipText(context, cm)
                if (clipText.isNotEmpty()) {
                    lastCopiedSnippet = clipText
                    recordClipboardHistory(clipText)
                }
            }
            cm?.addPrimaryClipChangedListener(listener)
            onDispose { cm?.removePrimaryClipChangedListener(listener) }
        }
    }

    DisposableEffect(lifecycleOwner) {
        val observer = LifecycleEventObserver { _, event ->
            if (event == Lifecycle.Event.ON_RESUME) {
                hasStoragePermission = hasFullStorageAccess(context)
            }
        }
        lifecycleOwner.lifecycle.addObserver(observer)
        onDispose { lifecycleOwner.lifecycle.removeObserver(observer) }
    }

    LaunchedEffect(Unit) {
        if (!hasStoragePermission && !preferences.storagePromptSeen) {
            showStoragePrompt = true
        }
    }

    LaunchedEffect(focusTrigger) {
        if (focusTrigger > 0 && !readOnly) {
            runCatching { activeFocusRequester.requestFocus() }
            keyboardController?.show()
        }
    }

    // Run search asynchronously off the main thread with a short debounce.
    LaunchedEffect(findOpen, findQuery, caseSensitive, wholeWord, useRegex, searchVersion) {
        if (!findOpen || findQuery.isEmpty()) {
            searchResult = null
            return@LaunchedEffect
        }
        delay(180)
        val snapshot = ArrayList(docLines)
        val result = withContext(Dispatchers.Default) {
            LineBuffer.findMatches(snapshot, findQuery, caseSensitive, wholeWord, useRegex)
        }
        searchResult = result
        activeMatchIndex = if (result.matches.isEmpty()) 0 else activeMatchIndex.coerceIn(0, result.matches.lastIndex)
    }

    // Compute word/char counts lazily only when Properties dialog opens.
    LaunchedEffect(showProperties) {
        if (showProperties) {
            val snapshot = ArrayList(docLines)
            val contSnapshot = docContinuations.copyOf()
            val (words, chars) = withContext(Dispatchers.Default) {
                LineBuffer.countWords(snapshot) to LineBuffer.countChars(snapshot, contSnapshot)
            }
            propWordCount = words
            propCharCount = chars
        }
    }

    val isUntitled = fileUri == null
    val isLargeFile = byteSize >= LineBuffer.AUTO_DISABLE_WRAP_BYTES
    val wrapAutoPaused = isLargeFile && !wrapOverrideUnlocked
    val cursorLogicalLine = resolveLogicalLine(logicalLineNumbers, activeLineIndex).coerceIn(1, logicalLineCount)
    val cursorCol = (activeLineField.selection.start + 1).coerceAtLeast(1)
    val activeRange = normalizeSelection(rangeAnchorStart, rangeAnchorEnd)

    BackHandler(enabled = drawerState.isOpen || menuExpanded || findOpen || showPreferences || selectMode || isDirty) {
        when {
            drawerState.isOpen -> scope.launch { drawerState.close() }
            menuExpanded -> {
                menuExpanded = false
                menuView = MenuView.ROOT
            }
            findOpen -> {
                findOpen = false
                replaceOpen = false
            }
            showPreferences -> showPreferences = false
            selectMode -> clearRangeSelection()
            isDirty -> pendingGuardAction = PendingGuardAction.QuitApp
        }
    }

    fun showNotice(msg: String) {
        scope.launch { snackbarHostState.showSnackbar(msg) }
    }

    fun showBackupSkippedNotice() {
        scope.launch {
            val outcome = snackbarHostState.showSnackbar(
                message = "Saved · Backup skipped (no storage access)",
                actionLabel = "Allow",
                duration = SnackbarDuration.Long,
            )
            if (outcome == SnackbarResult.ActionPerformed) {
                requestStoragePermission()
            }
        }
    }

    fun activateLine(
        index: Int,
        col: Int? = null,
        selectionRange: TextRange? = null,
        requestFocus: Boolean = true,
    ) {
        val safeIdx = index.coerceIn(0, (docLines.size - 1).coerceAtLeast(0))
        val text = docLines.getOrElse(safeIdx) { "" }
        val range = if (selectionRange != null) {
            TextRange(
                selectionRange.start.coerceIn(0, text.length),
                selectionRange.end.coerceIn(0, text.length),
            )
        } else {
            val safeCol = (col ?: text.length).coerceIn(0, text.length)
            TextRange(safeCol)
        }
        activeLineIndex = safeIdx
        activeLineField = TextFieldValue(text, selection = range)
        if (requestFocus && !readOnly) {
            focusTrigger++
        }
    }

    fun pushUndo(entry: UndoEntry) {
        if (undoStack.size < savedUndoDepth) {
            savedUndoDepth = -1
        }
        undoStack.add(entry)
        if (undoStack.size > LineBuffer.MAX_UNDO_PATCHES) {
            undoStack.removeAt(0)
            if (savedUndoDepth > 0) savedUndoDepth-- else savedUndoDepth = -1
        }
        redoStack.clear()
        isDirty = true
        selectAllActive = false
        if (findOpen) searchVersion++
    }

    fun pushPatch(patch: LineEditPatch) = pushUndo(UndoEntry.Segment(patch))

    fun applyLineEdit(nextField: TextFieldValue) {
        if (readOnly) {
            activeLineField = activeLineField.copy(selection = nextField.selection)
            return
        }
        val oldIdx = activeLineIndex.coerceIn(0, (docLines.size - 1).coerceAtLeast(0))
        val oldLine = docLines.getOrElse(oldIdx) { "" }
        if (nextField.text == oldLine) {
            activeLineField = nextField
            return
        }

        val oldCol = activeLineField.selection.start.coerceIn(0, oldLine.length)
        val oldCont = docContinuations.getOrElse(oldIdx) { false }
        val needsResplit = nextField.text.indexOf('\n') >= 0 ||
            nextField.text.indexOf('\r') >= 0 ||
            nextField.text.length > LineBuffer.MAX_SEGMENT_CHARS

        if (needsResplit) {
            val (inserted, insertedCont) = LineBuffer.splitNormalizedLines(nextField.text)
            if (insertedCont.isNotEmpty()) {
                insertedCont[0] = oldCont
            }
            val rawSelEnd = nextField.selection.end.coerceIn(0, nextField.text.length)
            val prefix = nextField.text.substring(0, rawSelEnd)
            val (prefixLines, _) = LineBuffer.splitNormalizedLines(prefix)
            val targetLine = (oldIdx + prefixLines.lastIndex).coerceIn(0, oldIdx + inserted.lastIndex)
            val targetCol = prefixLines.last().length

            val nextCont = LineBuffer.applySegmentPatch(
                lines = docLines,
                continuations = docContinuations,
                startLine = oldIdx,
                removeCount = 1,
                insertLines = inserted,
                insertContinuations = insertedCont,
            )
            refreshLineMetadata(nextCont, recomputeMaxLen = false)
            val insertedMax = computeMaxSegmentLength(inserted)
            if (insertedMax > maxSegmentLen) maxSegmentLen = insertedMax
            byteSize = (byteSize + (nextField.text.length - oldLine.length)).coerceAtLeast(0L)
            pushPatch(
                LineEditPatch(
                    startLine = oldIdx,
                    oldLines = listOf(oldLine),
                    oldContinuations = booleanArrayOf(oldCont),
                    newLines = inserted,
                    newContinuations = insertedCont,
                    oldLineIndex = oldIdx,
                    oldCol = oldCol,
                    newLineIndex = targetLine,
                    newCol = targetCol,
                )
            )
            docVersion++
            val placedText = docLines.getOrElse(targetLine) { "" }
            activeLineIndex = targetLine
            activeLineField = TextFieldValue(
                placedText,
                selection = TextRange(targetCol.coerceIn(0, placedText.length)),
            )
            scope.launch {
                val visible = lazyListState.layoutInfo.visibleItemsInfo
                if (visible.none { it.index == targetLine }) {
                    lazyListState.scrollToItem(targetLine)
                }
            }
            return
        }

        // Fast path: single segment edit within MAX_SEGMENT_CHARS (zero array reallocations).
        docLines[oldIdx] = nextField.text
        if (nextField.text.length > maxSegmentLen) maxSegmentLen = nextField.text.length
        byteSize = (byteSize + (nextField.text.length - oldLine.length)).coerceAtLeast(0L)
        pushPatch(
            LineEditPatch(
                startLine = oldIdx,
                oldLines = listOf(oldLine),
                oldContinuations = booleanArrayOf(oldCont),
                newLines = listOf(nextField.text),
                newContinuations = booleanArrayOf(oldCont),
                oldLineIndex = oldIdx,
                oldCol = oldCol,
                newLineIndex = oldIdx,
                newCol = nextField.selection.start.coerceIn(0, nextField.text.length),
            )
        )
        docVersion++
        activeLineField = nextField
    }

    fun deleteNormalizedRange(range: NormalizedSelection) {
        if (readOnly) return
        val sLine = range.startLine.coerceIn(0, (docLines.size - 1).coerceAtLeast(0))
        val eLine = range.endLine.coerceIn(sLine, (docLines.size - 1).coerceAtLeast(0))
        val oldLines = ArrayList<String>(eLine - sLine + 1)
        val oldCont = BooleanArray(eLine - sLine + 1)
        for (i in sLine..eLine) {
            oldLines.add(docLines[i])
            oldCont[i - sLine] = docContinuations.getOrElse(i) { false }
        }
        val firstLine = docLines[sLine]
        val lastLine = docLines[eLine]
        val sCol = range.startCol.coerceIn(0, firstLine.length)
        val eCol = range.endCol.coerceIn(0, lastLine.length)
        val prefix = firstLine.substring(0, sCol)
        val suffix = lastLine.substring(eCol)
        val merged = prefix + suffix

        val (inserted, insertedCont) = LineBuffer.splitNormalizedLines(merged)
        if (insertedCont.isNotEmpty()) {
            insertedCont[0] = oldCont.firstOrNull() ?: false
        }
        val (prefixLines, _) = LineBuffer.splitNormalizedLines(prefix)
        val targetLine = (sLine + prefixLines.lastIndex).coerceIn(0, sLine + inserted.lastIndex)
        val targetCol = prefixLines.last().length

        val oldCharLen = LineBuffer.countChars(oldLines, oldCont)
        val newCharLen = LineBuffer.countChars(inserted, insertedCont)
        val nextCont = LineBuffer.applySegmentPatch(
            lines = docLines,
            continuations = docContinuations,
            startLine = sLine,
            removeCount = eLine - sLine + 1,
            insertLines = inserted,
            insertContinuations = insertedCont,
        )
        refreshLineMetadata(nextCont, recomputeMaxLen = false)
        byteSize = (byteSize + (newCharLen - oldCharLen)).coerceAtLeast(0L)
        pushPatch(
            LineEditPatch(
                startLine = sLine,
                oldLines = oldLines,
                oldContinuations = oldCont,
                newLines = inserted,
                newContinuations = insertedCont,
                oldLineIndex = sLine,
                oldCol = sCol,
                newLineIndex = targetLine,
                newCol = targetCol,
            )
        )
        clearRangeSelection()
        docVersion++
        activateLine(targetLine, targetCol, requestFocus = true)
    }

    fun mergeCurrentLineUp() {
        if (readOnly || activeLineIndex <= 0 || docLines.size <= 1) return
        val curIdx = activeLineIndex
        val prevIdx = curIdx - 1
        val prevLine = docLines[prevIdx]
        val curLine = docLines[curIdx]
        val prevCont = docContinuations.getOrElse(prevIdx) { false }
        val curCont = docContinuations.getOrElse(curIdx) { false }
        val mergedRaw = prevLine + curLine
        val joinCol = prevLine.length

        val (inserted, insertedCont) = LineBuffer.splitNormalizedLines(mergedRaw)
        if (insertedCont.isNotEmpty()) {
            insertedCont[0] = prevCont
        }
        val (prefixLines, _) = LineBuffer.splitNormalizedLines(prevLine)
        val targetLine = (prevIdx + prefixLines.lastIndex).coerceIn(0, prevIdx + inserted.lastIndex)
        val targetCol = prefixLines.last().length

        val nextCont = LineBuffer.applySegmentPatch(
            lines = docLines,
            continuations = docContinuations,
            startLine = prevIdx,
            removeCount = 2,
            insertLines = inserted,
            insertContinuations = insertedCont,
        )
        refreshLineMetadata(nextCont, recomputeMaxLen = false)
        val insertedMax = computeMaxSegmentLength(inserted)
        if (insertedMax > maxSegmentLen) maxSegmentLen = insertedMax
        if (!curCont) {
            byteSize = (byteSize - 1L).coerceAtLeast(0L)
        }
        pushPatch(
            LineEditPatch(
                startLine = prevIdx,
                oldLines = listOf(prevLine, curLine),
                oldContinuations = booleanArrayOf(prevCont, curCont),
                newLines = inserted,
                newContinuations = insertedCont,
                oldLineIndex = curIdx,
                oldCol = 0,
                newLineIndex = targetLine,
                newCol = targetCol.coerceAtLeast(0).coerceAtMost(inserted.lastOrNull()?.length ?: joinCol),
            )
        )
        docVersion++
        val placedText = docLines.getOrElse(targetLine) { "" }
        activeLineIndex = targetLine
        activeLineField = TextFieldValue(
            placedText,
            selection = TextRange(targetCol.coerceIn(0, placedText.length)),
        )
    }

    fun undoEdit() {
        if (undoStack.isEmpty() || readOnly) return
        when (val entry = undoStack.removeAt(undoStack.lastIndex)) {
            is UndoEntry.Segment -> {
                val patch = entry.patch
                val nextCont = LineBuffer.applySegmentPatch(
                    lines = docLines,
                    continuations = docContinuations,
                    startLine = patch.startLine,
                    removeCount = patch.newLines.size,
                    insertLines = patch.oldLines,
                    insertContinuations = patch.oldContinuations,
                )
                refreshLineMetadata(nextCont, recomputeMaxLen = false)
                val oldMax = computeMaxSegmentLength(patch.oldLines)
                if (oldMax > maxSegmentLen) maxSegmentLen = oldMax
                redoStack.add(entry)
                isDirty = (savedUndoDepth != undoStack.size)
                selectAllActive = false
                clearRangeSelection()
                docVersion++
                activateLine(patch.oldLineIndex, patch.oldCol, requestFocus = false)
            }
            is UndoEntry.WordDelta -> {
                val d = entry.delta
                if (d.lineIndex in docLines.indices) {
                    val line = docLines[d.lineIndex]
                    val start = d.col.coerceIn(0, line.length)
                    val end = (start + d.newText.length).coerceIn(start, line.length)
                    val reverted = line.replaceRange(start, end, d.oldText)
                    docLines[d.lineIndex] = reverted
                    if (reverted.length > maxSegmentLen) maxSegmentLen = reverted.length
                    byteSize = (byteSize + (d.oldText.length - d.newText.length)).coerceAtLeast(0L)
                    redoStack.add(entry)
                    isDirty = (savedUndoDepth != undoStack.size)
                    selectAllActive = false
                    clearRangeSelection()
                    docVersion++
                    activateLine(
                        d.lineIndex,
                        selectionRange = TextRange(start, start + d.oldText.length),
                        requestFocus = false,
                    )
                    scope.launch {
                        val visible = lazyListState.layoutInfo.visibleItemsInfo
                        if (visible.none { it.index == d.lineIndex }) {
                            lazyListState.scrollToItem(d.lineIndex)
                        }
                    }
                }
            }
        }
        if (findOpen) searchVersion++
    }

    fun redoEdit() {
        if (redoStack.isEmpty() || readOnly) return
        when (val entry = redoStack.removeAt(redoStack.lastIndex)) {
            is UndoEntry.Segment -> {
                val patch = entry.patch
                val nextCont = LineBuffer.applySegmentPatch(
                    lines = docLines,
                    continuations = docContinuations,
                    startLine = patch.startLine,
                    removeCount = patch.oldLines.size,
                    insertLines = patch.newLines,
                    insertContinuations = patch.newContinuations,
                )
                refreshLineMetadata(nextCont, recomputeMaxLen = false)
                val newMax = computeMaxSegmentLength(patch.newLines)
                if (newMax > maxSegmentLen) maxSegmentLen = newMax
                undoStack.add(entry)
                isDirty = (savedUndoDepth != undoStack.size)
                selectAllActive = false
                clearRangeSelection()
                docVersion++
                activateLine(patch.newLineIndex, patch.newCol, requestFocus = false)
            }
            is UndoEntry.WordDelta -> {
                val d = entry.delta
                if (d.lineIndex in docLines.indices) {
                    val line = docLines[d.lineIndex]
                    val start = d.col.coerceIn(0, line.length)
                    val end = (start + d.oldText.length).coerceIn(start, line.length)
                    val reapplied = line.replaceRange(start, end, d.newText)
                    docLines[d.lineIndex] = reapplied
                    if (reapplied.length > maxSegmentLen) maxSegmentLen = reapplied.length
                    byteSize = (byteSize + (d.newText.length - d.oldText.length)).coerceAtLeast(0L)
                    undoStack.add(entry)
                    isDirty = (savedUndoDepth != undoStack.size)
                    selectAllActive = false
                    clearRangeSelection()
                    docVersion++
                    activateLine(
                        d.lineIndex,
                        selectionRange = TextRange(start, start + d.newText.length),
                        requestFocus = false,
                    )
                    scope.launch {
                        val visible = lazyListState.layoutInfo.visibleItemsInfo
                        if (visible.none { it.index == d.lineIndex }) {
                            lazyListState.scrollToItem(d.lineIndex)
                        }
                    }
                }
            }
        }
        if (findOpen) searchVersion++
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

    fun queryMeta(
        uri: Uri,
        fallbackName: String? = null,
        fallbackSize: Long = 0L,
    ): Pair<String, Long> {
        var name = fallbackName?.takeIf { it.isNotBlank() } ?: uri.lastPathSegment ?: "document.txt"
        var size = fallbackSize.coerceAtLeast(0L)
        runCatching {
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
        }
        return name to size
    }

    fun showBrokenHistoryNotice(uriString: String, displayName: String) {
        scope.launch {
            val outcome = snackbarHostState.showSnackbar(
                message = "Can't open $displayName — permission expired or moved",
                actionLabel = "Remove",
                duration = SnackbarDuration.Long,
            )
            if (outcome == SnackbarResult.ActionPerformed) {
                recentFiles.removeAll { it.uriString == uriString }
                store.saveRecentFiles(recentFiles.toList())
            }
        }
    }

    fun resetToEmpty() {
        fileUri = null
        fileName = "textEd"
        docLines = arrayListOf("")
        docContinuations = booleanArrayOf(false)
        logicalLineNumbers = intArrayOf(1)
        logicalLineCount = 1
        maxSegmentLen = 0
        docVersion++
        activeLineIndex = 0
        activeLineField = TextFieldValue("")
        encoding = EncodingOption.UTF_8
        lineBreak = LineBreakStyle.LF
        byteSize = 0L
        readOnly = false
        isDirty = false
        selectAllActive = false
        clearRangeSelection()
        largeBannerDismissed = false
        wrapOverrideUnlocked = false
        undoStack.clear()
        redoStack.clear()
        savedUndoDepth = 0
        searchResult = null
        scope.launch {
            lazyListState.scrollToItem(0)
            hScroll.scrollTo(0)
        }
    }

    fun loadUri(
        uri: Uri,
        name: String,
        openReadOnly: Boolean,
        initialLine: Int = 1,
        forcedEncoding: EncodingOption? = null,
        fromHistory: Boolean = false,
    ) {
        scope.launch {
            isBusy = true
            val result = withContext(Dispatchers.IO) {
                runCatching {
                    runCatching {
                        context.contentResolver.takePersistableUriPermission(
                            uri,
                            Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION,
                        )
                    }
                    val (_, queriedSize) = queryMeta(uri, fallbackName = name)
                    var readBytesCount = 0L
                    val stream = runCatching {
                        context.contentResolver.openInputStream(uri)
                    }.getOrNull() ?: if (hasFullStorageAccess(context)) {
                        resolvePrimaryExternalFile(uri)
                            ?.takeIf { it.exists() && it.canRead() }
                            ?.let { runCatching { it.inputStream() }.getOrNull() }
                    } else {
                        null
                    } ?: error("Input stream unavailable")
                    val loaded = stream.use { raw ->
                        val counting = CountingInputStream(raw)
                        val doc = LineBuffer.readDocumentStream(counting, forcedEncoding)
                        readBytesCount = counting.bytesRead
                        doc
                    }
                    val numbers = LineBuffer.buildLogicalLineNumbers(loaded.isContinuation)
                    val resolvedSize = if (queriedSize > 0L) queriedSize else readBytesCount
                    Triple(loaded, numbers, resolvedSize)
                }
            }
            isBusy = false
            result.onSuccess { (loaded, numbers, resolvedSize) ->
                fileUri = uri
                fileName = name
                encoding = loaded.encoding
                lineBreak = loaded.lineBreak
                byteSize = resolvedSize
                readOnly = openReadOnly
                isDirty = false
                selectAllActive = false
                clearRangeSelection()
                largeBannerDismissed = false
                wrapOverrideUnlocked = false
                undoStack.clear()
                redoStack.clear()
                savedUndoDepth = 0
                docLines = loaded.lines
                docContinuations = loaded.isContinuation
                logicalLineNumbers = numbers
                logicalLineCount = loaded.logicalLineCount
                maxSegmentLen = loaded.maxLineLength
                docVersion++

                val mappedIdx = if (initialLine <= 1) {
                    0
                } else {
                    numbers.indexOfFirst { it == initialLine }.takeIf { it >= 0 }
                        ?: (initialLine - 1).coerceIn(0, (loaded.lines.size - 1).coerceAtLeast(0))
                }
                activateLine(mappedIdx, 0, requestFocus = false)
                lazyListState.scrollToItem(mappedIdx)
                hScroll.scrollTo(0)
                recordRecent(uri, name, loaded.encoding, loaded.lineBreak, resolvedSize, resolveLogicalLine(numbers, mappedIdx))
                if (findOpen) searchVersion++
            }.onFailure {
                if (fromHistory) {
                    showBrokenHistoryNotice(uri.toString(), name)
                } else {
                    showNotice("Could not open file")
                }
            }
        }
    }

    fun requestOpenUri(
        uri: Uri,
        initialLine: Int = 1,
        fallbackName: String? = null,
        fallbackSize: Long = 0L,
        fromHistory: Boolean = false,
    ) {
        scope.launch {
            val (name, size) = withContext(Dispatchers.IO) {
                queryMeta(uri, fallbackName = fallbackName, fallbackSize = fallbackSize)
            }
            if (TextDocumentEngine.classifyFileTier(size) == FileTier.VERY_LARGE) {
                pendingLargeFile = PendingLargeFile(uri, name, size)
            } else {
                loadUri(
                    uri = uri,
                    name = name,
                    openReadOnly = false,
                    initialLine = initialLine,
                    fromHistory = fromHistory,
                )
            }
        }
    }

    fun writeSiblingBackupIfPossibleSync(uri: Uri, name: String): Boolean {
        if (!latestPreferences.autoBackup) return false
        if (!hasFullStorageAccess(context)) return true // skipped due to missing permission
        val localFile = resolvePrimaryExternalFile(uri) ?: return false
        val parent = localFile.parentFile ?: return false
        val backupFile = File(parent, TextDocumentEngine.getBackupFileName(localFile.name.ifEmpty { name }))
        val copied = runCatching {
            context.contentResolver.openInputStream(uri)?.use { input ->
                backupFile.outputStream().use { output ->
                    input.copyTo(output, bufferSize = 64 * 1024)
                }
                true
            } ?: false
        }.getOrDefault(false)
        if (!copied && localFile.exists()) {
            runCatching {
                localFile.inputStream().use { input ->
                    backupFile.outputStream().use { output ->
                        input.copyTo(output, bufferSize = 64 * 1024)
                    }
                }
            }
        }
        return false
    }

    fun writeToUri(
        uri: Uri,
        name: String,
        isExistingFile: Boolean = (fileUri != null && fileUri == uri),
        onSuccess: (() -> Unit)? = null,
    ) {
        val linesSnapshot = ArrayList(docLines)
        val contSnapshot = docContinuations.copyOf()
        val enc = encoding
        val lb = lineBreak
        val savedLine = cursorLogicalLine
        scope.launch {
            isBusy = true
            val result = withContext(Dispatchers.IO) {
                runCatching {
                    // Stream sibling ~ backup BEFORE truncating/overwriting the target file.
                    val backupSkipped = if (isExistingFile) {
                        writeSiblingBackupIfPossibleSync(uri, name)
                    } else {
                        false
                    }
                    val written = context.contentResolver.openOutputStream(uri, "wt")?.use { out ->
                        LineBuffer.writeDocumentStream(linesSnapshot, contSnapshot, enc, lb, out)
                    } ?: error("Output stream unavailable")
                    written to backupSkipped
                }
            }
            isBusy = false
            result.onSuccess { (writtenBytes, backupSkipped) ->
                fileUri = uri
                fileName = name
                byteSize = writtenBytes
                isDirty = false
                savedUndoDepth = undoStack.size
                recordRecent(uri, name, enc, lb, writtenBytes, savedLine)
                if (backupSkipped) {
                    showBackupSkippedNotice()
                }
                onSuccess?.invoke()
            }.onFailure {
                showNotice("Could not save file")
            }
        }
    }

    var pendingSaveCallback by remember { mutableStateOf<(() -> Unit)?>(null) }

    val openLauncher = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { uri ->
        if (uri != null) requestOpenUri(uri)
    }

    val saveAsLauncher = rememberLauncherForActivityResult(ActivityResultContracts.CreateDocument("text/plain")) { uri ->
        if (uri != null) {
            val cb = pendingSaveCallback
            pendingSaveCallback = null
            scope.launch {
                val (name, _) = withContext(Dispatchers.IO) {
                    runCatching {
                        context.contentResolver.takePersistableUriPermission(
                            uri,
                            Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION,
                        )
                    }
                    queryMeta(uri)
                }
                writeToUri(uri, name, isExistingFile = false, onSuccess = cb)
            }
        } else {
            pendingSaveCallback = null
        }
    }

    fun launchSaveAs(onSuccess: (() -> Unit)? = null) {
        pendingSaveCallback = onSuccess
        showSaveAsDialog = true
    }

    fun requestSaveWithConfirmation() {
        val uri = fileUri
        if (uri == null) {
            launchSaveAs()
        } else {
            showSaveConfirm = true
        }
    }

    fun saveCurrentDirect(onSuccess: (() -> Unit)? = null) {
        val uri = fileUri
        if (uri == null) {
            launchSaveAs(onSuccess = onSuccess)
            return
        }
        writeToUri(uri, fileName, isExistingFile = true, onSuccess = onSuccess)
    }

    fun executeGuardAction(action: PendingGuardAction) {
        when (action) {
            PendingGuardAction.NewFile -> resetToEmpty()
            PendingGuardAction.OpenPicker -> openLauncher.launch(
                arrayOf("text/*", "application/json", "application/xml", "application/javascript")
            )
            PendingGuardAction.QuitApp -> (context as? Activity)?.finish()
            is PendingGuardAction.OpenRecent -> {
                runCatching { Uri.parse(action.entry.uriString) }
                    .onSuccess { parsedUri ->
                        requestOpenUri(
                            uri = parsedUri,
                            initialLine = action.entry.lastLine,
                            fallbackName = action.entry.name,
                            fallbackSize = action.entry.byteSize,
                            fromHistory = true,
                        )
                    }
                    .onFailure {
                        showBrokenHistoryNotice(action.entry.uriString, action.entry.name)
                    }
            }
        }
    }

    fun requestGuarded(action: PendingGuardAction) {
        if (isDirty) pendingGuardAction = action else executeGuardAction(action)
    }

    fun copyTextToSystem(text: String) {
        if (text.isEmpty()) return
        val safe = LineBuffer.safeSystemClipboardText(text)
        lastCopiedSnippet = safe.text
        recordClipboardHistory(safe.text)
        val cm = context.getSystemService(Context.CLIPBOARD_SERVICE) as? ClipboardManager
        runCatching {
            cm?.setPrimaryClip(ClipData.newPlainText("textEd", safe.text))
        }
    }

    fun insertAtSelection(snippet: String) {
        if (readOnly) return
        if (selectAllActive) {
            val oldLines = ArrayList(docLines)
            val oldCont = docContinuations.copyOf()
            val (inserted, insertedCont) = LineBuffer.splitNormalizedLines(snippet)
            docLines = inserted
            refreshLineMetadata(insertedCont, recomputeMaxLen = true)
            byteSize = snippet.length.toLong()
            pushPatch(
                LineEditPatch(
                    startLine = 0,
                    oldLines = oldLines,
                    oldContinuations = oldCont,
                    newLines = ArrayList(inserted),
                    newContinuations = insertedCont.copyOf(),
                    oldLineIndex = 0,
                    oldCol = 0,
                    newLineIndex = inserted.lastIndex,
                    newCol = inserted.last().length,
                )
            )
            docVersion++
            activateLine(inserted.lastIndex, inserted.last().length, requestFocus = true)
            return
        }
        if (activeRange != null) {
            val sLine = activeRange.startLine
            val sCol = activeRange.startCol
            deleteNormalizedRange(activeRange)
            activateLine(sLine, sCol, requestFocus = false)
            val text = docLines.getOrElse(sLine) { "" }
            val safeCol = sCol.coerceIn(0, text.length)
            applyLineEdit(TextFieldValue(text.replaceRange(safeCol, safeCol, snippet), TextRange(safeCol + snippet.length)))
            return
        }
        val sel = activeLineField.selection
        val text = activeLineField.text
        val start = sel.min.coerceIn(0, text.length)
        val end = sel.max.coerceIn(start, text.length)
        val nextText = text.replaceRange(start, end, snippet)
        applyLineEdit(TextFieldValue(nextText, selection = TextRange(start + snippet.length)))
    }

    fun copySelection() {
        if (selectAllActive) {
            copyTextToSystem(LineBuffer.joinLines(docLines, docContinuations, lineBreak))
            return
        }
        if (activeRange != null) {
            val extracted = LineBuffer.extractRangeText(
                lines = docLines,
                isContinuation = docContinuations,
                startLine = activeRange.startLine,
                startCol = activeRange.startCol,
                endLine = activeRange.endLine,
                endCol = activeRange.endCol,
                lineBreak = lineBreak,
            )
            if (extracted.isNotEmpty()) {
                copyTextToSystem(extracted)
            }
            return
        }
        val sel = activeLineField.selection
        val text = docLines.getOrElse(activeLineIndex) { "" }
        val selected = if (!sel.collapsed) {
            text.substring(sel.min.coerceIn(0, text.length), sel.max.coerceIn(0, text.length))
        } else {
            text
        }
        if (selected.isNotEmpty()) {
            copyTextToSystem(selected)
        }
    }

    fun cutSelection() {
        if (readOnly) return
        if (selectAllActive) {
            copyTextToSystem(LineBuffer.joinLines(docLines, docContinuations, lineBreak))
            val oldLines = ArrayList(docLines)
            val oldCont = docContinuations.copyOf()
            docLines = arrayListOf("")
            refreshLineMetadata(booleanArrayOf(false), recomputeMaxLen = true)
            byteSize = 0L
            pushPatch(
                LineEditPatch(
                    startLine = 0,
                    oldLines = oldLines,
                    oldContinuations = oldCont,
                    newLines = listOf(""),
                    newContinuations = booleanArrayOf(false),
                    oldLineIndex = activeLineIndex,
                    oldCol = 0,
                    newLineIndex = 0,
                    newCol = 0,
                )
            )
            docVersion++
            activateLine(0, 0, requestFocus = true)
            return
        }
        if (activeRange != null) {
            val extracted = LineBuffer.extractRangeText(
                lines = docLines,
                isContinuation = docContinuations,
                startLine = activeRange.startLine,
                startCol = activeRange.startCol,
                endLine = activeRange.endLine,
                endCol = activeRange.endCol,
                lineBreak = lineBreak,
            )
            if (extracted.isNotEmpty()) copyTextToSystem(extracted)
            deleteNormalizedRange(activeRange)
            return
        }
        val sel = activeLineField.selection
        val text = activeLineField.text
        if (!sel.collapsed) {
            val s = sel.min.coerceIn(0, text.length)
            val e = sel.max.coerceIn(s, text.length)
            copyTextToSystem(text.substring(s, e))
            applyLineEdit(TextFieldValue(text.removeRange(s, e), selection = TextRange(s)))
        } else if (text.isNotEmpty()) {
            copyTextToSystem(text)
            applyLineEdit(TextFieldValue("", selection = TextRange(0)))
        }
    }

    fun pasteAtCursor() {
        if (readOnly) return
        val cm = context.getSystemService(Context.CLIPBOARD_SERVICE) as? ClipboardManager
        val fromSystem = extractClipText(context, cm)
        val payload = fromSystem.ifEmpty { lastCopiedSnippet }
        if (payload.isEmpty()) return
        insertAtSelection(payload)
    }

    fun jumpToMatch(targetIndex: Int) {
        val matches = searchResult?.matches ?: return
        if (matches.isEmpty()) return
        val wrapped = ((targetIndex % matches.size) + matches.size) % matches.size
        activeMatchIndex = wrapped
        val match = matches[wrapped]
        activateLine(
            index = match.lineIndex,
            selectionRange = TextRange(match.startCol, match.endCol),
            requestFocus = false,
        )
        scope.launch { lazyListState.scrollToItem(match.lineIndex) }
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

    val effectiveWrap = preferences.wordWrap && !wrapAutoPaused

    val handleToolbarAction: (ToolbarActionId) -> Unit = { action ->
        when (action) {
            ToolbarActionId.UNDO -> undoEdit()
            ToolbarActionId.REDO -> redoEdit()
            ToolbarActionId.TAB -> insertAtSelection(preferences.tabMode.text)
            ToolbarActionId.SELECT -> {
                if (!selectMode) {
                    selectMode = true
                    selectAllActive = false
                    rangeAnchorStart = SelectionPos(
                        activeLineIndex.coerceIn(0, (docLines.size - 1).coerceAtLeast(0)),
                        activeLineField.selection.min.coerceAtLeast(0),
                    )
                    rangeAnchorEnd = null
                } else {
                    clearRangeSelection()
                }
            }
            ToolbarActionId.SELECT_ALL -> {
                clearRangeSelection()
                selectAllActive = !selectAllActive
            }
            ToolbarActionId.FIND -> findOpen = !findOpen
            ToolbarActionId.CLIPBOARD -> scope.launch { drawerState.open() }
            ToolbarActionId.WRAP -> {
                if (wrapAutoPaused) {
                    showNotice("Dismiss the notice or enable in Preferences → Viewport")
                } else {
                    onUpdatePreferences(preferences.copy(wordWrap = !preferences.wordWrap))
                }
            }
            ToolbarActionId.CUT -> cutSelection()
            ToolbarActionId.COPY -> copySelection()
            ToolbarActionId.PASTE -> pasteAtCursor()
            ToolbarActionId.SAVE -> requestSaveWithConfirmation()
            ToolbarActionId.COLLAPSE -> {
                lastVisibleToolbarMode = preferences.toolbarMode
                onUpdatePreferences(preferences.copy(toolbarMode = ToolbarMode.HIDDEN))
            }
        }
    }

    ModalNavigationDrawer(
        drawerState = drawerState,
        drawerContent = {
            ClipboardDrawerContent(
                items = clipboardItems.toList(),
                historyEnabled = preferences.saveClipboardHistory,
                onToggleHistory = { enabled ->
                    onUpdatePreferences(preferences.copy(saveClipboardHistory = enabled))
                },
                onInsert = { snippet -> insertAtSelection(snippet) },
                onCopy = { snippet -> copyTextToSystem(snippet) },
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
                                Icon(AppIcons.KeyboardArrowUp, contentDescription = "Show toolbar")
                            }
                        }
                        Box {
                            IconButton(onClick = {
                                menuView = MenuView.ROOT
                                menuExpanded = true
                            }) {
                                Icon(AppIcons.MoreVert, contentDescription = "More options")
                            }
                            DropdownMenu(
                                expanded = menuExpanded,
                                onDismissRequest = {
                                    menuExpanded = false
                                    menuView = MenuView.ROOT
                                },
                                containerColor = MaterialTheme.colorScheme.surfaceContainer,
                                shape = RoundedCornerShape(18.dp),
                            ) {
                                when (menuView) {
                                    MenuView.ROOT -> {
                                        DropdownMenuItem(
                                            text = { Text("File") },
                                            leadingIcon = { Icon(AppIcons.FolderOpen, contentDescription = null) },
                                            trailingIcon = { Icon(AppIcons.ChevronRight, contentDescription = null) },
                                            onClick = { menuView = MenuView.FILE },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Edit") },
                                            leadingIcon = { Icon(AppIcons.Edit, contentDescription = null) },
                                            trailingIcon = { Icon(AppIcons.ChevronRight, contentDescription = null) },
                                            onClick = { menuView = MenuView.EDIT },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Go to line") },
                                            leadingIcon = { Icon(AppIcons.Tag, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                showGoToLine = true
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Search") },
                                            leadingIcon = { Icon(AppIcons.Search, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                findOpen = true
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Read only") },
                                            leadingIcon = {
                                                Icon(
                                                    if (readOnly) AppIcons.Lock else AppIcons.LockOpen,
                                                    contentDescription = null,
                                                )
                                            },
                                            trailingIcon = {
                                                if (readOnly) Icon(AppIcons.Check, contentDescription = null)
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
                                            leadingIcon = { Icon(AppIcons.Tune, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                showPreferences = true
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Info") },
                                            leadingIcon = { Icon(AppIcons.Info, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                showInfo = true
                                            },
                                        )
                                    }

                                    MenuView.FILE -> {
                                        DropdownMenuItem(
                                            text = { Text("File", fontWeight = FontWeight.SemiBold) },
                                            leadingIcon = { Icon(AppIcons.ArrowBack, contentDescription = "Back") },
                                            onClick = { menuView = MenuView.ROOT },
                                        )
                                        HorizontalDivider()
                                        DropdownMenuItem(
                                            text = { Text("History") },
                                            leadingIcon = { Icon(AppIcons.History, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                showHistory = true
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Save") },
                                            leadingIcon = { Icon(AppIcons.Save, contentDescription = null) },
                                            enabled = !readOnly,
                                            onClick = {
                                                menuExpanded = false
                                                requestSaveWithConfirmation()
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Save as") },
                                            leadingIcon = { Icon(AppIcons.SaveAs, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                launchSaveAs()
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Open") },
                                            leadingIcon = { Icon(AppIcons.FolderOpen, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                requestGuarded(PendingGuardAction.OpenPicker)
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("New") },
                                            leadingIcon = { Icon(AppIcons.NoteAdd, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                requestGuarded(PendingGuardAction.NewFile)
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Properties") },
                                            leadingIcon = { Icon(AppIcons.Description, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                showProperties = true
                                            },
                                        )
                                    }

                                    MenuView.EDIT -> {
                                        DropdownMenuItem(
                                            text = { Text("Edit", fontWeight = FontWeight.SemiBold) },
                                            leadingIcon = { Icon(AppIcons.ArrowBack, contentDescription = "Back") },
                                            onClick = { menuView = MenuView.ROOT },
                                        )
                                        HorizontalDivider()
                                        DropdownMenuItem(
                                            text = { Text("Select all") },
                                            leadingIcon = { Icon(AppIcons.SelectAll, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                clearRangeSelection()
                                                selectAllActive = true
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Unselect all") },
                                            leadingIcon = { Icon(AppIcons.Deselect, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                selectAllActive = false
                                                clearRangeSelection()
                                                activeLineField = activeLineField.copy(
                                                    selection = TextRange(activeLineField.selection.end)
                                                )
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Copy") },
                                            leadingIcon = { Icon(AppIcons.ContentCopy, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                copySelection()
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Cut") },
                                            leadingIcon = { Icon(AppIcons.ContentCut, contentDescription = null) },
                                            enabled = !readOnly,
                                            onClick = {
                                                menuExpanded = false
                                                cutSelection()
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Paste") },
                                            leadingIcon = { Icon(AppIcons.ContentPaste, contentDescription = null) },
                                            enabled = !readOnly,
                                            onClick = {
                                                menuExpanded = false
                                                pasteAtCursor()
                                            },
                                        )
                                        HorizontalDivider()
                                        DropdownMenuItem(
                                            text = { Text("Character code (${encoding.label})") },
                                            leadingIcon = { Icon(AppIcons.Code, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                showEncoding = true
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Line breaks (${lineBreak.label})") },
                                            leadingIcon = { Icon(AppIcons.SwapVert, contentDescription = null) },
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
            Column(
                modifier = Modifier
                    .fillMaxSize()
                    .padding(innerPadding)
                    .imePadding()
                    .navigationBarsPadding(),
            ) {
                if (isBusy) {
                    LinearProgressIndicator(modifier = Modifier.fillMaxWidth())
                }

                if (!largeBannerDismissed && (wrapAutoPaused || readOnly)) {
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
                                text = when {
                                    readOnly -> "Read only mode"
                                    else -> "Large file · Word wrap paused"
                                },
                                style = MaterialTheme.typography.bodyMedium.copy(fontSize = 13.sp),
                                color = if (readOnly) MaterialTheme.colorScheme.onSecondaryContainer
                                else MaterialTheme.colorScheme.onTertiaryContainer,
                                modifier = Modifier.weight(1f),
                            )
                            IconButton(
                                onClick = {
                                    largeBannerDismissed = true
                                    if (wrapAutoPaused) {
                                        wrapOverrideUnlocked = true
                                    }
                                },
                                modifier = Modifier.size(28.dp),
                            ) {
                                Icon(
                                    AppIcons.Close,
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
                            val match = searchResult?.matches?.getOrNull(activeMatchIndex)
                            if (!readOnly && match != null) {
                                val line = docLines.getOrElse(match.lineIndex) { "" }
                                val oldCont = docContinuations.getOrElse(match.lineIndex) { false }
                                if (match.endCol <= line.length) {
                                    val updated = line.replaceRange(match.startCol, match.endCol, replaceQuery)
                                    val (inserted, insertedCont) = LineBuffer.splitNormalizedLines(updated)
                                    if (insertedCont.isNotEmpty()) insertedCont[0] = oldCont
                                    val nextCont = LineBuffer.applySegmentPatch(
                                        lines = docLines,
                                        continuations = docContinuations,
                                        startLine = match.lineIndex,
                                        removeCount = 1,
                                        insertLines = inserted,
                                        insertContinuations = insertedCont,
                                    )
                                    refreshLineMetadata(nextCont, recomputeMaxLen = false)
                                    val insertedMax = computeMaxSegmentLength(inserted)
                                    if (insertedMax > maxSegmentLen) maxSegmentLen = insertedMax
                                    byteSize = (byteSize + (replaceQuery.length - (match.endCol - match.startCol))).coerceAtLeast(0L)
                                    pushPatch(
                                        LineEditPatch(
                                            startLine = match.lineIndex,
                                            oldLines = listOf(line),
                                            oldContinuations = booleanArrayOf(oldCont),
                                            newLines = inserted,
                                            newContinuations = insertedCont,
                                            oldLineIndex = match.lineIndex,
                                            oldCol = match.startCol,
                                            newLineIndex = match.lineIndex,
                                            newCol = (match.startCol + replaceQuery.length).coerceAtMost(inserted.first().length),
                                        )
                                    )
                                    docVersion++
                                    activateLine(
                                        match.lineIndex,
                                        (match.startCol + replaceQuery.length).coerceAtMost(inserted.first().length),
                                        requestFocus = false,
                                    )
                                }
                            }
                        },
                        onReplaceAll = {
                            if (!readOnly && findQuery.isNotEmpty()) {
                                val snapshot = ArrayList(docLines)
                                scope.launch {
                                    isBusy = true
                                    val res = withContext(Dispatchers.Default) {
                                        LineBuffer.replaceAllWithDeltas(
                                            lines = snapshot,
                                            query = findQuery,
                                            replacement = replaceQuery,
                                            caseSensitive = caseSensitive,
                                            wholeWord = wholeWord,
                                            useRegex = useRegex,
                                            maxDeltas = LineBuffer.MAX_UNDO_PATCHES,
                                        )
                                    }
                                    isBusy = false
                                    if (res.replacedCount > 0) {
                                        val prevChars = LineBuffer.countChars(snapshot, docContinuations)
                                        val nextChars = LineBuffer.countChars(res.lines, docContinuations)
                                        docLines = res.lines
                                        maxSegmentLen = computeMaxSegmentLength(res.lines)
                                        byteSize = (byteSize + (nextChars - prevChars)).coerceAtLeast(0L)
                                        res.deltas.forEach { d ->
                                            undoStack.add(UndoEntry.WordDelta(d))
                                            if (undoStack.size > LineBuffer.MAX_UNDO_PATCHES) {
                                                undoStack.removeAt(0)
                                                if (savedUndoDepth > 0) savedUndoDepth-- else savedUndoDepth = -1
                                            }
                                        }
                                        redoStack.clear()
                                        isDirty = true
                                        selectAllActive = false
                                        docVersion++
                                        activateLine(activeLineIndex, 0, requestFocus = false)
                                        if (findOpen) searchVersion++
                                        val suffix = if (res.deltasTruncated) " (last ${LineBuffer.MAX_UNDO_PATCHES} undoable)" else ""
                                        showNotice("Replaced ${res.replacedCount}$suffix")
                                    }
                                }
                            }
                        },
                        onClose = {
                            findOpen = false
                            replaceOpen = false
                        },
                    )
                }

                val textStyle = TextStyle(
                    color = viewportFg,
                    fontFamily = editorFontFamily,
                    fontSize = preferences.fontSizeSp.sp,
                    lineHeight = (preferences.fontSizeSp * preferences.lineHeight).sp,
                )
                val gutterFontSizeSp = (preferences.fontSizeSp - 2).coerceAtLeast(10)
                val gutterDigits = logicalLineCount.toString().length.coerceAtLeast(2)
                val gutterWidthDp = (gutterDigits * gutterFontSizeSp * 0.65f + 10f).dp
                val gutterTotalDp = if (preferences.showLineNumbers) gutterWidthDp + 1.dp else 0.dp
                val activeRowBg = selectionAccent.copy(alpha = 0.08f)
                val selectAllBg = selectionAccent.copy(alpha = 0.24f)
                val rangeBg = selectionAccent.copy(alpha = 0.26f)
                val showScrollSeparator = !effectiveWrap && hScroll.value > 0
                val emptyTapInteraction = remember { MutableInteractionSource() }
                val currentDocVersion = docVersion
                val currentLineCount = currentDocVersion.let { docLines.size }

                // Virtualized LazyColumn viewport:
                // - When word wrap is OFF, ONE outer horizontalScroll wraps the single LazyColumn
                //   with a finite computed width, and each row's gutter stays pinned on the GPU via
                //   graphicsLayer { translationX = hScroll.value.toFloat() }.
                //   Vertical scroll separator appears ONLY when column 1 is scrolled out of view.
                CompositionLocalProvider(LocalTextSelectionColors provides selectionColors) {
                    BoxWithConstraints(
                        modifier = Modifier
                            .weight(1f)
                            .fillMaxWidth()
                            .background(viewportBg),
                    ) {
                        val minViewportWidth = maxWidth
                        val minViewportHeight = maxHeight
                        val density = LocalDensity.current
                        val estimatedTextWidthDp = (
                            maxSegmentLen.coerceAtMost(LineBuffer.MAX_SEGMENT_CHARS) *
                                preferences.fontSizeSp * 0.65f + 48f
                            ).dp
                        val contentWidthDp = maxOf(minViewportWidth, gutterTotalDp + estimatedTextWidthDp)

                        val listContent: @Composable (Modifier) -> Unit = { listMod ->
                            LazyColumn(
                                state = lazyListState,
                                contentPadding = PaddingValues(
                                    top = 6.dp,
                                    bottom = if (preferences.toolbarMode == ToolbarMode.FLOATING) 82.dp else 20.dp,
                                ),
                                modifier = listMod,
                            ) {
                                items(count = currentLineCount, key = { it }) { idx ->
                                    val line = currentDocVersion.let { docLines.getOrElse(idx) { "" } }
                                    val logicalNum = currentDocVersion.let {
                                        logicalLineNumbers.getOrElse(idx) { idx + 1 }
                                    }
                                    val isActive = idx == activeLineIndex
                                    val isFullRowSelected = activeRange != null &&
                                        idx > activeRange.startLine && idx < activeRange.endLine
                                    val rowBg = when {
                                        selectAllActive -> selectAllBg
                                        isFullRowSelected -> rangeBg
                                        isActive && !selectMode -> activeRowBg
                                        else -> viewportBg
                                    }
                                    var textLayout by remember(idx) { mutableStateOf<TextLayoutResult?>(null) }

                                    Row(
                                        modifier = Modifier
                                            .fillMaxWidth()
                                            .background(rowBg)
                                            .clickable(
                                                interactionSource = remember { MutableInteractionSource() },
                                                indication = null,
                                            ) {
                                                if (selectMode) {
                                                    val endPos = SelectionPos(idx, line.length)
                                                    if (rangeAnchorStart == null) {
                                                        rangeAnchorStart = endPos
                                                    } else {
                                                        rangeAnchorEnd = endPos
                                                    }
                                                } else {
                                                    activateLine(idx, line.length, requestFocus = !readOnly)
                                                }
                                            },
                                        verticalAlignment = Alignment.Top,
                                    ) {
                                        if (preferences.showLineNumbers) {
                                            val opaqueGutterBg = rowBg.compositeOver(viewportBg)
                                            Row(
                                                modifier = if (effectiveWrap) {
                                                    Modifier.background(opaqueGutterBg)
                                                } else {
                                                    Modifier
                                                        .zIndex(2f)
                                                        .graphicsLayer { translationX = hScroll.value.toFloat() }
                                                        .background(opaqueGutterBg)
                                                },
                                                verticalAlignment = Alignment.Top,
                                            ) {
                                                Box(
                                                    modifier = Modifier
                                                        .width(gutterWidthDp)
                                                        .padding(start = 4.dp, end = 6.dp),
                                                    contentAlignment = Alignment.TopEnd,
                                                ) {
                                                    Text(
                                                        text = if (logicalNum == 0) "↪" else logicalNum.toString(),
                                                        style = textStyle.copy(
                                                            fontSize = gutterFontSizeSp.sp,
                                                            fontFamily = FontFamily.Monospace,
                                                            color = viewportFg.copy(
                                                                alpha = when {
                                                                    logicalNum == 0 -> 0.28f
                                                                    isActive -> 0.78f
                                                                    else -> 0.45f
                                                                }
                                                            ),
                                                            textAlign = TextAlign.End,
                                                        ),
                                                        maxLines = 1,
                                                        softWrap = false,
                                                    )
                                                }
                                                // Thin vertical separator appears ONLY once column 1 scrolls out of view.
                                                Box(
                                                    modifier = Modifier
                                                        .width(1.dp)
                                                        .height((preferences.fontSizeSp * preferences.lineHeight).dp)
                                                        .background(
                                                            if (showScrollSeparator) viewportFg.copy(alpha = 0.22f)
                                                            else opaqueGutterBg
                                                        ),
                                                )
                                            }
                                        }

                                        val contentMod = Modifier
                                            .weight(1f)
                                            .clipToBounds()
                                            .padding(
                                                start = if (preferences.showLineNumbers) 6.dp else 12.dp,
                                                end = 16.dp,
                                            )

                                        if (isActive && !readOnly && !selectMode) {
                                            BasicTextField(
                                                value = activeLineField,
                                                onValueChange = { next -> applyLineEdit(next) },
                                                textStyle = textStyle,
                                                cursorBrush = SolidColor(selectionAccent),
                                                singleLine = !effectiveWrap,
                                                modifier = contentMod
                                                    .focusRequester(activeFocusRequester)
                                                    .onPreviewKeyEvent { ev ->
                                                        if (
                                                            ev.type == KeyEventType.KeyDown &&
                                                            ev.key == Key.Backspace &&
                                                            activeLineField.selection.collapsed &&
                                                            activeLineField.selection.start == 0 &&
                                                            activeLineIndex > 0
                                                        ) {
                                                            mergeCurrentLineUp()
                                                            true
                                                        } else {
                                                            false
                                                        }
                                                    },
                                                decorationBox = { inner ->
                                                    Box {
                                                        if (currentLineCount == 1 && activeLineField.text.isEmpty()) {
                                                            Text(
                                                                text = "Tap to start typing…",
                                                                style = textStyle.copy(color = viewportFg.copy(alpha = 0.38f)),
                                                            )
                                                        }
                                                        inner()
                                                    }
                                                },
                                            )
                                        } else {
                                            val displayText = if (line.isEmpty()) " " else line
                                            val annotated = remember(displayText, activeRange, rangeAnchorStart, idx, rangeBg) {
                                                buildAnnotatedString {
                                                    append(displayText)
                                                    if (activeRange != null && idx in activeRange.startLine..activeRange.endLine) {
                                                        val s = if (idx == activeRange.startLine) activeRange.startCol.coerceIn(0, displayText.length) else 0
                                                        val e = if (idx == activeRange.endLine) activeRange.endCol.coerceIn(0, displayText.length) else displayText.length
                                                        if (e > s) {
                                                            addStyle(SpanStyle(background = rangeBg), s, e)
                                                        }
                                                    } else if (activeRange == null && rangeAnchorStart?.lineIndex == idx) {
                                                        val c = rangeAnchorStart!!.col.coerceIn(0, displayText.lastIndex.coerceAtLeast(0))
                                                        addStyle(
                                                            SpanStyle(background = rangeBg),
                                                            c,
                                                            (c + 1).coerceAtMost(displayText.length),
                                                        )
                                                    }
                                                }
                                            }
                                            Text(
                                                text = annotated,
                                                style = textStyle,
                                                softWrap = effectiveWrap,
                                                maxLines = if (effectiveWrap) Int.MAX_VALUE else 1,
                                                overflow = TextOverflow.Clip,
                                                onTextLayout = { textLayout = it },
                                                modifier = contentMod.pointerInput(idx, selectMode, line, readOnly) {
                                                    detectTapGestures(
                                                        onTap = { pos ->
                                                            val offset = textLayout?.getOffsetForPosition(pos) ?: line.length
                                                            val col = offset.coerceIn(0, line.length)
                                                            if (selectMode) {
                                                                val tapped = SelectionPos(idx, col)
                                                                if (rangeAnchorStart == null) {
                                                                    rangeAnchorStart = tapped
                                                                } else {
                                                                    rangeAnchorEnd = tapped
                                                                }
                                                            } else {
                                                                activateLine(idx, col, requestFocus = !readOnly)
                                                            }
                                                        },
                                                        onDoubleTap = { pos ->
                                                            if (!selectMode) {
                                                                val offset = textLayout?.getOffsetForPosition(pos) ?: 0
                                                                val (wStart, wEnd) = LineBuffer.findWordBounds(line, offset)
                                                                activateLine(
                                                                    index = idx,
                                                                    selectionRange = TextRange(wStart, wEnd),
                                                                    requestFocus = !readOnly,
                                                                )
                                                            }
                                                        },
                                                    )
                                                },
                                            )
                                        }
                                    }
                                }

                                // Generous empty tap area below the last line so blank/short pages start editing immediately.
                                item(key = "__bottom_tap__") {
                                    Box(
                                        modifier = Modifier
                                            .fillMaxWidth()
                                            .height((minViewportHeight * 0.55f).coerceAtLeast(160.dp))
                                            .clickable(
                                                interactionSource = emptyTapInteraction,
                                                indication = null,
                                            ) {
                                                val last = (docLines.size - 1).coerceAtLeast(0)
                                                val lastText = docLines.getOrElse(last) { "" }
                                                if (selectMode) {
                                                    rangeAnchorEnd = SelectionPos(last, lastText.length)
                                                } else {
                                                    activateLine(last, lastText.length, requestFocus = !readOnly)
                                                }
                                            },
                                    )
                                }
                            }
                        }

                        if (effectiveWrap) {
                            listContent(Modifier.fillMaxSize())
                        } else {
                            Box(
                                modifier = Modifier
                                    .fillMaxSize()
                                    .horizontalScroll(hScroll),
                            ) {
                                listContent(
                                    Modifier
                                        .width(contentWidthDp)
                                        .height(minViewportHeight)
                                )
                            }
                            // Left-edge separator line when line numbers are hidden and text is scrolled right.
                            if (!preferences.showLineNumbers && showScrollSeparator) {
                                Box(
                                    modifier = Modifier
                                        .align(Alignment.TopStart)
                                        .fillMaxHeight()
                                        .width(1.dp)
                                        .background(viewportFg.copy(alpha = 0.22f)),
                                )
                            }
                        }

                        // Draggable fast scrollbar on the right edge for large files and Range Select mode.
                        if (currentLineCount > 30 || selectMode) {
                            val trackHeightPx = with(density) { (minViewportHeight - 16.dp).toPx() }.coerceAtLeast(1f)
                            val thumbHeightDp = 44.dp
                            val thumbHeightPx = with(density) { thumbHeightDp.toPx() }
                            val usableTrackPx = (trackHeightPx - thumbHeightPx).coerceAtLeast(1f)
                            val firstVisible = lazyListState.firstVisibleItemIndex
                            val progress = (firstVisible.toFloat() / (currentLineCount - 1).coerceAtLeast(1)).coerceIn(0f, 1f)
                            val thumbOffsetPx = (progress * usableTrackPx).roundToInt()

                            Box(
                                modifier = Modifier
                                    .align(Alignment.CenterEnd)
                                    .fillMaxHeight()
                                    .width(22.dp)
                                    .padding(vertical = 8.dp)
                                    .pointerInput(currentLineCount, usableTrackPx) {
                                        detectVerticalDragGestures { change, _ ->
                                            change.consume()
                                            val frac = ((change.position.y - thumbHeightPx / 2f) / usableTrackPx).coerceIn(0f, 1f)
                                            val target = (frac * (currentLineCount - 1)).roundToInt().coerceIn(0, currentLineCount - 1)
                                            scope.launch { lazyListState.scrollToItem(target) }
                                        }
                                    },
                                contentAlignment = Alignment.TopEnd,
                            ) {
                                Box(
                                    modifier = Modifier
                                        .offset { IntOffset(0, thumbOffsetPx) }
                                        .padding(end = 4.dp)
                                        .width(5.dp)
                                        .height(thumbHeightDp)
                                        .clip(CircleShape)
                                        .background(
                                            selectionAccent.copy(
                                                alpha = if (selectMode || lazyListState.isScrollInProgress) 0.72f else 0.30f
                                            )
                                        ),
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
                                    .padding(horizontal = 12.dp, vertical = 10.dp),
                            ) {
                                DynamicEditorToolbar(
                                    order = preferences.toolbarOrder,
                                    enabled = preferences.enabledToolbarActions,
                                    canUndo = undoStack.isNotEmpty(),
                                    canRedo = redoStack.isNotEmpty(),
                                    tabLabel = preferences.tabMode.shortLabel,
                                    selectMode = selectMode,
                                    wordWrap = effectiveWrap,
                                    readOnly = readOnly,
                                    floating = true,
                                    onAction = handleToolbarAction,
                                )
                            }
                        }
                    }
                }

                // Compact selection bar when Range Select mode is active.
                if (selectMode) {
                    val selectedLineSpan = activeRange?.let { (it.endLine - it.startLine + 1).coerceAtLeast(1) } ?: 0
                    Surface(
                        color = MaterialTheme.colorScheme.secondaryContainer,
                        modifier = Modifier.fillMaxWidth(),
                    ) {
                        Row(
                            modifier = Modifier
                                .fillMaxWidth()
                                .padding(horizontal = 14.dp, vertical = 4.dp),
                            horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically,
                        ) {
                            Text(
                                text = when {
                                    activeRange == null -> "Select mode · Tap end point"
                                    selectedLineSpan == 1 -> "1 line selected"
                                    else -> "$selectedLineSpan lines selected"
                                },
                                fontSize = 12.sp,
                                fontWeight = FontWeight.Medium,
                                color = MaterialTheme.colorScheme.onSecondaryContainer,
                            )
                            Row(horizontalArrangement = Arrangement.spacedBy(2.dp)) {
                                if (activeRange != null) {
                                    TextButton(
                                        onClick = { copySelection() },
                                        contentPadding = PaddingValues(horizontal = 8.dp, vertical = 0.dp),
                                        modifier = Modifier.height(30.dp),
                                    ) { Text("Copy", fontSize = 12.sp) }
                                    if (!readOnly) {
                                        TextButton(
                                            onClick = { cutSelection() },
                                            contentPadding = PaddingValues(horizontal = 8.dp, vertical = 0.dp),
                                            modifier = Modifier.height(30.dp),
                                        ) { Text("Cut", fontSize = 12.sp) }
                                    }
                                }
                                TextButton(
                                    onClick = { clearRangeSelection() },
                                    contentPadding = PaddingValues(horizontal = 8.dp, vertical = 0.dp),
                                    modifier = Modifier.height(30.dp),
                                ) { Text("Done", fontSize = 12.sp) }
                            }
                        }
                    }
                }

                // Slim clickable Status Bar (reverted to 11sp / 4dp vertical with 20dp side padding for rounded corners)
                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .background(MaterialTheme.colorScheme.surfaceContainerLow)
                        .padding(horizontal = 20.dp, vertical = 4.dp),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        Text(
                            text = "Ln $cursorLogicalLine, Col $cursorCol",
                            fontSize = 11.sp,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                            modifier = Modifier.clickable { showGoToLine = true },
                        )
                        Text("·", fontSize = 11.sp, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        Text(
                            text = if (selectAllActive) "All selected" else TextDocumentEngine.formatBytes(byteSize),
                            fontSize = 11.sp,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                        )
                    }
                    Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        Text(
                            text = encoding.label,
                            fontSize = 11.sp,
                            fontWeight = FontWeight.Medium,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                            modifier = Modifier.clickable { showEncoding = true },
                        )
                        Text("·", fontSize = 11.sp, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        Text(
                            text = lineBreak.label,
                            fontSize = 11.sp,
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
                        wordWrap = effectiveWrap,
                        readOnly = readOnly,
                        onAction = handleToolbarAction,
                    )
                }
            }
        }
    }

    if (showStoragePrompt) {
        StoragePermissionDialog(
            onAllow = {
                showStoragePrompt = false
                requestStoragePermission()
            },
            onDismiss = {
                showStoragePrompt = false
                onUpdatePreferences(preferences.copy(storagePromptSeen = true))
            },
        )
    }

    if (showSaveConfirm) {
        SaveConfirmDialog(
            fileName = fileName,
            autoBackupActive = preferences.autoBackup,
            hasStoragePermission = hasStoragePermission,
            onConfirm = {
                showSaveConfirm = false
                saveCurrentDirect()
            },
            onDismiss = { showSaveConfirm = false },
        )
    }

    if (showSaveAsDialog) {
        val suggested = remember(docVersion, isUntitled, fileName) {
            if (isUntitled) TextDocumentEngine.suggestFileName(docLines, maxChars = 12) else fileName
        }
        SaveAsFilenameDialog(
            initialName = suggested,
            onConfirm = { chosenName ->
                showSaveAsDialog = false
                saveAsLauncher.launch(chosenName)
            },
            onDismiss = {
                showSaveAsDialog = false
                pendingSaveCallback = null
            },
        )
    }

    if (showPreferences) {
        PreferencesSheet(
            preferences = preferences,
            hasStoragePermission = hasStoragePermission,
            wrapAutoPaused = wrapAutoPaused,
            onToggleWordWrap = { enable ->
                if (enable) {
                    wrapOverrideUnlocked = true
                    largeBannerDismissed = true
                }
                onUpdatePreferences(preferences.copy(wordWrap = enable))
            },
            onRequestStoragePermission = { requestStoragePermission() },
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
            },
            onDismiss = { showHistory = false },
        )
    }

    if (showProperties) {
        PropertiesDialog(
            fileName = if (isUntitled) "textEd (unsaved)" else fileName,
            uriLabel = fileUri?.toString() ?: "Not saved yet",
            byteSize = byteSize,
            lineCount = logicalLineCount,
            wordCount = propWordCount.toInt(),
            charCount = propCharCount.toInt(),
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
                val uri = fileUri
                if (reopen && uri != null) {
                    loadUri(uri, fileName, openReadOnly = readOnly, initialLine = cursorLogicalLine, forcedEncoding = nextEnc)
                }
            },
            onDismiss = { showEncoding = false },
        )
    }

    if (showLineBreak) {
        LineBreakDialog(
            current = lineBreak,
            onSelect = { nextLb -> lineBreak = nextLb },
            onDismiss = { showLineBreak = false },
        )
    }

    if (showGoToLine) {
        GoToLineDialog(
            maxLine = logicalLineCount,
            currentLine = cursorLogicalLine,
            onJump = { line ->
                val targetLine = line.coerceIn(1, logicalLineCount)
                val idx = logicalLineNumbers.indexOfFirst { it == targetLine }.takeIf { it >= 0 }
                    ?: (targetLine - 1).coerceIn(0, (docLines.size - 1).coerceAtLeast(0))
                activateLine(idx, 0, requestFocus = false)
                scope.launch { lazyListState.scrollToItem(idx) }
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
            quitting = action is PendingGuardAction.QuitApp,
            onSaveAndContinue = {
                pendingGuardAction = null
                saveCurrentDirect(onSuccess = { executeGuardAction(action) })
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
            modifier = Modifier.padding(horizontal = 10.dp, vertical = 8.dp),
            verticalArrangement = Arrangement.spacedBy(6.dp),
        ) {
            Row(
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.spacedBy(6.dp),
            ) {
                OutlinedTextField(
                    value = findQuery,
                    onValueChange = onFindQueryChange,
                    placeholder = { Text("Search") },
                    singleLine = true,
                    modifier = Modifier.weight(1f),
                )
                Text(
                    text = if (error != null) "Err" else if (matchCount == 0) "0/0" else "${activeMatchIndex + 1}/$matchCount",
                    fontSize = 12.sp,
                    color = if (error != null) MaterialTheme.colorScheme.error
                    else MaterialTheme.colorScheme.onSurfaceVariant,
                )
                IconButton(onClick = onPrev, enabled = matchCount > 0, modifier = Modifier.size(34.dp)) {
                    Icon(AppIcons.KeyboardArrowUp, contentDescription = "Previous match")
                }
                IconButton(onClick = onNext, enabled = matchCount > 0, modifier = Modifier.size(34.dp)) {
                    Icon(AppIcons.KeyboardArrowDown, contentDescription = "Next match")
                }
                IconButton(onClick = onToggleReplace, modifier = Modifier.size(34.dp)) {
                    Icon(AppIcons.FindReplace, contentDescription = "Toggle replace")
                }
                IconButton(onClick = onClose, modifier = Modifier.size(34.dp)) {
                    Icon(AppIcons.Close, contentDescription = "Close search")
                }
            }

            Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                TextButton(onClick = onToggleCase) {
                    Text(
                        text = "Aa",
                        fontWeight = if (caseSensitive) FontWeight.Bold else FontWeight.Normal,
                        color = if (caseSensitive) MaterialTheme.colorScheme.primary
                        else MaterialTheme.colorScheme.onSurfaceVariant,
                    )
                }
                TextButton(onClick = onToggleWholeWord) {
                    Text(
                        text = "Word",
                        fontWeight = if (wholeWord) FontWeight.Bold else FontWeight.Normal,
                        color = if (wholeWord) MaterialTheme.colorScheme.primary
                        else MaterialTheme.colorScheme.onSurfaceVariant,
                    )
                }
                TextButton(onClick = onToggleRegex) {
                    Text(
                        text = ".*",
                        fontWeight = if (useRegex) FontWeight.Bold else FontWeight.Normal,
                        color = if (useRegex) MaterialTheme.colorScheme.primary
                        else MaterialTheme.colorScheme.onSurfaceVariant,
                    )
                }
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
                        enabled = !readOnly,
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
            .then(
                if (floating) Modifier
                else Modifier
                    .fillMaxWidth()
                    .background(MaterialTheme.colorScheme.surfaceContainer)
            )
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
                    modifier = Modifier.height(48.dp),
                ) {
                    Text(tabLabel, fontSize = 13.sp, fontWeight = FontWeight.SemiBold)
                }
            } else {
                IconButton(
                    onClick = { onAction(action) },
                    enabled = isEnabled,
                    modifier = Modifier.size(48.dp),
                ) {
                    Icon(
                        imageVector = toolbarActionIcon(action),
                        contentDescription = action.label,
                        tint = when {
                            !isEnabled -> MaterialTheme.colorScheme.onSurface.copy(alpha = 0.32f)
                            highlighted -> MaterialTheme.colorScheme.primary
                            else -> MaterialTheme.colorScheme.onSurfaceVariant
                        },
                        modifier = Modifier.size(24.dp),
                    )
                }
            }
        }
    }
}
