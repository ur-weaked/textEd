package wkd.texted.app.ui

import android.Manifest
import android.app.Activity
import android.content.ClipData
import android.content.ClipboardManager
import android.content.ContentResolver
import android.content.ContentUris
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.os.SystemClock
import android.provider.DocumentsContract
import android.provider.MediaStore
import android.provider.OpenableColumns
import android.provider.Settings
import androidx.activity.compose.BackHandler
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.ExperimentalFoundationApi
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.combinedClickable
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.gestures.detectDragGestures
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.gestures.detectVerticalDragGestures
import androidx.compose.foundation.gestures.scrollBy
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
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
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
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableLongStateOf
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateMapOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.setValue
import androidx.compose.runtime.withFrameNanos
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.clipToBounds
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.focus.focusRequester
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.graphics.luminance
import androidx.compose.ui.hapticfeedback.HapticFeedbackType
import androidx.compose.ui.input.key.Key
import androidx.compose.ui.input.key.KeyEventType
import androidx.compose.ui.input.key.isCtrlPressed
import androidx.compose.ui.input.key.key
import androidx.compose.ui.input.key.onPreviewKeyEvent
import androidx.compose.ui.input.key.type
import androidx.compose.ui.input.pointer.PointerEventPass
import androidx.compose.ui.input.pointer.changedToUp
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalHapticFeedback
import androidx.compose.ui.platform.LocalSoftwareKeyboardController
import androidx.compose.ui.platform.LocalTextToolbar
import androidx.compose.ui.platform.TextToolbar
import androidx.compose.ui.platform.TextToolbarStatus
import androidx.compose.ui.text.TextLayoutResult
import androidx.compose.ui.text.TextRange
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.text.input.TextFieldValue
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.window.Popup
import androidx.compose.ui.window.PopupProperties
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
import wkd.texted.app.data.TabMode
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
import java.util.Calendar
import kotlin.math.roundToInt

private fun resolveEmptyPlaceholder(calendar: Calendar = Calendar.getInstance()): String {
    val year = calendar.get(Calendar.YEAR)
    val month = calendar.get(Calendar.MONTH)
    val day = calendar.get(Calendar.DAY_OF_MONTH)
    val hour = calendar.get(Calendar.HOUR_OF_DAY)
    val dayOfYear = calendar.get(Calendar.DAY_OF_YEAR)
    return when {
        month == Calendar.DECEMBER && day == 31 && hour >= 23 -> "Fresh page for ${year + 1}!"
        month == Calendar.JANUARY && day in 1..4 -> "Fresh page for $year!"
        month == Calendar.DECEMBER && day in 20..31 -> "Happy Holidays!"
        month == Calendar.FEBRUARY && day == 29 -> "Enjoy the extra day!"
        dayOfYear == 256 -> "Hey! It's day 0x100!"
        else -> "Tap to start typing…"
    }
}

private enum class MenuView {
    ROOT,
    FILE,
    EDIT,
}

private sealed class UndoEntry {
    data class Segment(val patch: LineEditPatch) : UndoEntry()
    data class WordDelta(val delta: TextDelta) : UndoEntry()
}

private fun undoEntryChars(entry: UndoEntry): Long = when (entry) {
    is UndoEntry.Segment -> {
        var total = 0L
        entry.patch.oldLines.forEach { total += it.length }
        entry.patch.newLines.forEach { total += it.length }
        total
    }
    is UndoEntry.WordDelta -> (entry.delta.oldText.length + entry.delta.newText.length).toLong()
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
    val localPath: String? = null,
    val fromHistory: Boolean = false,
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

private fun takePersistableSafPermission(resolver: ContentResolver, uri: Uri) {
    runCatching {
        resolver.takePersistableUriPermission(
            uri,
            Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION,
        )
    }.onFailure {
        runCatching {
            resolver.takePersistableUriPermission(uri, Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
    }
}

private fun queryMediaStorePath(
    context: Context,
    uri: Uri,
    selection: String? = null,
    selectionArgs: Array<String>? = null,
): String? = runCatching {
    context.contentResolver.query(
        uri,
        arrayOf(MediaStore.MediaColumns.DATA),
        selection,
        selectionArgs,
        null,
    )?.use { cursor ->
        if (cursor.moveToFirst()) {
            val idx = cursor.getColumnIndex(MediaStore.MediaColumns.DATA)
            if (idx >= 0 && !cursor.isNull(idx)) {
                cursor.getString(idx)?.takeIf { it.isNotBlank() }
            } else null
        } else null
    }
}.getOrNull()

private fun resolveLocalFile(
    context: Context,
    uri: Uri,
    fallbackPath: String? = null,
): File? {
    if (!fallbackPath.isNullOrBlank()) {
        val saved = File(fallbackPath)
        if (saved.exists()) return saved
    }
    if (uri.scheme == "file") {
        val path = uri.path
        if (!path.isNullOrBlank()) return File(path)
    }
    val authority = uri.authority ?: return null
    if (authority == "com.android.externalstorage.documents") {
        val docId = runCatching { DocumentsContract.getDocumentId(uri) }.getOrNull()
        if (docId != null) {
            val parts = docId.split(":", limit = 2)
            if (parts.size == 2) {
                val type = parts[0]
                val rel = parts[1]
                when {
                    type.equals("primary", ignoreCase = true) ->
                        return File(Environment.getExternalStorageDirectory(), rel)
                    type.equals("home", ignoreCase = true) ->
                        return File(Environment.getExternalStorageDirectory(), "Documents/$rel")
                    else -> {
                        val candidate = File("/storage/$type/$rel")
                        if (candidate.exists()) return candidate
                    }
                }
            }
        }
    }
    if (authority == "com.android.providers.downloads.documents") {
        val docId = runCatching { DocumentsContract.getDocumentId(uri) }.getOrNull()
        if (docId != null) {
            if (docId.startsWith("raw:")) {
                return File(docId.removePrefix("raw:"))
            }
            val numericId = docId.removePrefix("msf:").toLongOrNull()
            if (numericId != null) {
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                    val dlUri = ContentUris.withAppendedId(MediaStore.Downloads.EXTERNAL_CONTENT_URI, numericId)
                    queryMediaStorePath(context, dlUri)?.let { return File(it) }
                }
                queryMediaStorePath(
                    context = context,
                    uri = MediaStore.Files.getContentUri("external"),
                    selection = "${MediaStore.MediaColumns._ID}=?",
                    selectionArgs = arrayOf(numericId.toString()),
                )?.let { return File(it) }
                val publicDownload = ContentUris.withAppendedId(
                    Uri.parse("content://downloads/public_downloads"),
                    numericId,
                )
                queryMediaStorePath(context, publicDownload)?.let { return File(it) }
            }
        }
    }
    if (authority == "com.android.providers.media.documents") {
        val docId = runCatching { DocumentsContract.getDocumentId(uri) }.getOrNull()
        if (docId != null) {
            val parts = docId.split(":", limit = 2)
            if (parts.size == 2) {
                val contentUri = when (parts[0]) {
                    "image" -> MediaStore.Images.Media.EXTERNAL_CONTENT_URI
                    "video" -> MediaStore.Video.Media.EXTERNAL_CONTENT_URI
                    "audio" -> MediaStore.Audio.Media.EXTERNAL_CONTENT_URI
                    else -> MediaStore.Files.getContentUri("external")
                }
                queryMediaStorePath(
                    context = context,
                    uri = contentUri,
                    selection = "${MediaStore.MediaColumns._ID}=?",
                    selectionArgs = arrayOf(parts[1]),
                )?.let { return File(it) }
            }
        }
    }
    return queryMediaStorePath(context, uri)?.let { File(it) }
}

private fun isPosInsideSelection(lineIdx: Int, col: Int, range: NormalizedSelection): Boolean {
    if (lineIdx < range.startLine || lineIdx > range.endLine) return false
    if (range.startLine == range.endLine) {
        return if (range.startCol == range.endCol) {
            col == range.startCol
        } else {
            col >= range.startCol && col <= range.endCol
        }
    }
    return when (lineIdx) {
        range.startLine -> col >= range.startCol
        range.endLine -> col <= range.endCol
        else -> true
    }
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
    val haptics = LocalHapticFeedback.current

    val latestPreferences by rememberUpdatedState(preferences)

    var fileUri by remember { mutableStateOf<Uri?>(null) }
    var activeFileLocalPath by remember { mutableStateOf<String?>(null) }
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
    var activeLineEditToken by remember { mutableIntStateOf(0) }
    var focusTrigger by remember { mutableIntStateOf(0) }
    var placeholderRefreshTick by remember { mutableIntStateOf(0) }
    val emptyPlaceholder = remember(placeholderRefreshTick) { resolveEmptyPlaceholder() }
    var selectAllActive by remember { mutableStateOf(false) }
    var selectMode by remember { mutableStateOf(false) }
    var rangeAnchorStart by remember { mutableStateOf<SelectionPos?>(null) }
    var rangeAnchorEnd by remember { mutableStateOf<SelectionPos?>(null) }
    var activeHandleDrag by remember { mutableStateOf<Boolean?>(null) } // true=start, false=end
    var dragPointerX by remember { mutableFloatStateOf(0f) }
    var dragPointerY by remember { mutableFloatStateOf(0f) }
    var selectionMenuOpen by remember { mutableStateOf(false) }
    var selectionMenuOffset by remember { mutableStateOf(IntOffset.Zero) }
    var lastTapLine by remember { mutableIntStateOf(-1) }
    var lastTapTimeMs by remember { mutableLongStateOf(0L) }
    var lastTapPos by remember { mutableStateOf(Offset.Zero) }
    val visibleLayouts = remember { mutableStateMapOf<Int, TextLayoutResult>() }
    var activeTextLayout by remember { mutableStateOf<TextLayoutResult?>(null) }

    // Compact undo/redo supporting both line-level patches and per-word Replace All deltas.
    val undoStack = remember { mutableStateListOf<UndoEntry>() }
    var undoCharCount by remember { mutableLongStateOf(0L) }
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
    var showDefaultFolderPicker by remember { mutableStateOf(false) }
    var showClipboardPrompt by remember { mutableStateOf(false) }
    var clipboardPromptSnoozed by remember { mutableStateOf(false) }
    var pendingClipboardSnippet by remember { mutableStateOf("") }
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
        selectionMenuOpen = false
        activeHandleDrag = null
        rangeAnchorStart = null
        rangeAnchorEnd = null
    }

    fun clearSelectAll() {
        selectAllActive = false
        selectionMenuOpen = false
    }

    fun activateSelectAll() {
        clearRangeSelection()
        selectAllActive = true
        selectionMenuOpen = false
        keyboardController?.hide()
    }

    fun openWordSelectionAt(lineIdx: Int, col: Int) {
        val safeIdx = lineIdx.coerceIn(0, (docLines.size - 1).coerceAtLeast(0))
        val text = docLines.getOrElse(safeIdx) { "" }
        val (wStart, wEnd) = if (text.isEmpty()) {
            0 to 0
        } else {
            LineBuffer.findWordBounds(text, col.coerceIn(0, text.lastIndex))
        }
        selectAllActive = false
        selectionMenuOpen = false
        activeHandleDrag = null
        selectMode = true
        rangeAnchorStart = SelectionPos(safeIdx, wStart)
        rangeAnchorEnd = SelectionPos(safeIdx, wEnd)
        activeLineIndex = safeIdx
        activeLineEditToken++
        activeLineField = TextFieldValue(text, selection = TextRange(wStart, wEnd))
        keyboardController?.hide()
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
        val previousPinned = clipboardItems.filter { it.pinned }
        val updated = TextDocumentEngine.upsertClipboardItem(
            existing = clipboardItems.toList(),
            rawText = snippet,
            id = now.toString(),
            createdAt = "Just now",
        )
        clipboardItems.clear()
        clipboardItems.addAll(updated)
        if (updated.filter { it.pinned } != previousPinned) {
            store.savePinnedClipboard(updated)
        }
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
                placeholderRefreshTick++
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
            withFrameNanos { }
            runCatching { activeFocusRequester.requestFocus() }
            withFrameNanos { }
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

    BackHandler(enabled = drawerState.isOpen || menuExpanded || findOpen || showPreferences || selectionMenuOpen || selectMode || selectAllActive || isDirty) {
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
            selectionMenuOpen -> selectionMenuOpen = false
            selectMode -> clearRangeSelection()
            selectAllActive -> clearSelectAll()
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
        activeLineEditToken++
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
        undoCharCount += undoEntryChars(entry)
        while (undoStack.size > LineBuffer.MAX_UNDO_PATCHES || (undoStack.size > 1 && undoCharCount > LineBuffer.MAX_UNDO_CHARS)) {
            val evicted = undoStack.removeAt(0)
            undoCharCount = (undoCharCount - undoEntryChars(evicted)).coerceAtLeast(0L)
            if (savedUndoDepth > 0) savedUndoDepth-- else savedUndoDepth = -1
        }
        redoStack.clear()
        isDirty = true
        clearSelectAll()
        if (findOpen) searchVersion++
    }

    fun pushPatch(patch: LineEditPatch) = pushUndo(UndoEntry.Segment(patch))

    fun applyLineEdit(
        nextField: TextFieldValue,
        sourceIdx: Int = activeLineIndex,
        sourceToken: Int = activeLineEditToken,
    ) {
        if (sourceIdx != activeLineIndex || sourceToken != activeLineEditToken) {
            return
        }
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
            byteSize = (byteSize + (LineBuffer.countUtf8Bytes(inserted, insertedCont) - LineBuffer.utf8ByteLength(oldLine))).coerceAtLeast(0L)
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
            activeLineEditToken++
            activeLineField = TextFieldValue(
                placedText,
                selection = TextRange(targetCol.coerceIn(0, placedText.length)),
            )
            if (!readOnly && targetLine != oldIdx) {
                focusTrigger++
            }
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
        byteSize = (byteSize + (LineBuffer.utf8ByteLength(nextField.text) - LineBuffer.utf8ByteLength(oldLine))).coerceAtLeast(0L)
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

        val oldBytes = LineBuffer.countUtf8Bytes(oldLines, oldCont)
        val newBytes = LineBuffer.countUtf8Bytes(inserted, insertedCont)
        val nextCont = LineBuffer.applySegmentPatch(
            lines = docLines,
            continuations = docContinuations,
            startLine = sLine,
            removeCount = eLine - sLine + 1,
            insertLines = inserted,
            insertContinuations = insertedCont,
        )
        refreshLineMetadata(nextCont, recomputeMaxLen = false)
        byteSize = (byteSize + (newBytes - oldBytes)).coerceAtLeast(0L)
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
        activeLineEditToken++
        activeLineField = TextFieldValue(
            placedText,
            selection = TextRange(targetCol.coerceIn(0, placedText.length)),
        )
    }

    fun undoEdit() {
        if (undoStack.isEmpty() || readOnly) return
        when (val entry = undoStack.removeAt(undoStack.lastIndex)) {
            is UndoEntry.Segment -> {
                undoCharCount = (undoCharCount - undoEntryChars(entry)).coerceAtLeast(0L)
                val patch = entry.patch
                val oldBytes = LineBuffer.countUtf8Bytes(patch.oldLines, patch.oldContinuations)
                val newBytes = LineBuffer.countUtf8Bytes(patch.newLines, patch.newContinuations)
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
                byteSize = (byteSize + (oldBytes - newBytes)).coerceAtLeast(0L)
                redoStack.add(entry)
                isDirty = (savedUndoDepth != undoStack.size)
                clearSelectAll()
                clearRangeSelection()
                docVersion++
                activateLine(patch.oldLineIndex, patch.oldCol, requestFocus = false)
            }
            is UndoEntry.WordDelta -> {
                undoCharCount = (undoCharCount - undoEntryChars(entry)).coerceAtLeast(0L)
                val d = entry.delta
                if (d.lineIndex in docLines.indices) {
                    val line = docLines[d.lineIndex]
                    val start = d.col.coerceIn(0, line.length)
                    val end = (start + d.newText.length).coerceIn(start, line.length)
                    val reverted = line.replaceRange(start, end, d.oldText)
                    docLines[d.lineIndex] = reverted
                    if (reverted.length > maxSegmentLen) maxSegmentLen = reverted.length
                    byteSize = (byteSize + (LineBuffer.utf8ByteLength(d.oldText) - LineBuffer.utf8ByteLength(d.newText))).coerceAtLeast(0L)
                    redoStack.add(entry)
                    isDirty = (savedUndoDepth != undoStack.size)
                    clearSelectAll()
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
                val oldBytes = LineBuffer.countUtf8Bytes(patch.oldLines, patch.oldContinuations)
                val newBytes = LineBuffer.countUtf8Bytes(patch.newLines, patch.newContinuations)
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
                byteSize = (byteSize + (newBytes - oldBytes)).coerceAtLeast(0L)
                undoStack.add(entry)
                undoCharCount += undoEntryChars(entry)
                isDirty = (savedUndoDepth != undoStack.size)
                clearSelectAll()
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
                    byteSize = (byteSize + (LineBuffer.utf8ByteLength(d.newText) - LineBuffer.utf8ByteLength(d.oldText))).coerceAtLeast(0L)
                    undoStack.add(entry)
                    undoCharCount += undoEntryChars(entry)
                    isDirty = (savedUndoDepth != undoStack.size)
                    clearSelectAll()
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

    fun recordRecent(
        uri: Uri,
        name: String,
        enc: EncodingOption,
        lb: LineBreakStyle,
        size: Long,
        line: Int,
        localPath: String? = null,
    ) {
        val existing = recentFiles.firstOrNull { it.uriString == uri.toString() }
        val resolvedLocal = localPath?.takeIf { it.isNotBlank() } ?: existing?.localPath
        val entry = RecentFileEntry(
            uriString = uri.toString(),
            name = name,
            encoding = enc.label,
            lineBreak = lb.label,
            byteSize = size,
            lastLine = line,
            pinned = existing?.pinned ?: false,
            lastOpenedMillis = System.currentTimeMillis(),
            localPath = resolvedLocal,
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
        activeFileLocalPath = null
        fileName = "textEd"
        docLines = arrayListOf("")
        docContinuations = booleanArrayOf(false)
        logicalLineNumbers = intArrayOf(1)
        logicalLineCount = 1
        maxSegmentLen = 0
        docVersion++
        activeLineIndex = 0
        activeLineEditToken++
        activeLineField = TextFieldValue("")
        activeTextLayout = null
        visibleLayouts.clear()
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
        undoCharCount = 0L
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
        fallbackLocalPath: String? = null,
    ) {
        scope.launch {
            isBusy = true
            val result = withContext(Dispatchers.IO) {
                runCatching {
                    takePersistableSafPermission(context.contentResolver, uri)
                    val (_, queriedSize) = queryMeta(uri, fallbackName = name)
                    val resolvedFile = resolveLocalFile(context, uri, fallbackPath = fallbackLocalPath)
                    val resolvedPath = resolvedFile?.absolutePath ?: fallbackLocalPath
                    var readBytesCount = 0L
                    val stream = runCatching {
                        context.contentResolver.openInputStream(uri)
                    }.getOrNull() ?: if (hasFullStorageAccess(context)) {
                        resolvedFile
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
                    val resolvedSize = when {
                        queriedSize > 0L -> queriedSize
                        resolvedFile != null && resolvedFile.exists() -> resolvedFile.length()
                        else -> readBytesCount
                    }
                    Pair(Triple(loaded, numbers, resolvedSize), resolvedPath)
                }
            }
            isBusy = false
            result.onSuccess { (docTriple, resolvedPath) ->
                val (loaded, numbers, resolvedSize) = docTriple
                fileUri = uri
                activeFileLocalPath = resolvedPath
                fileName = name
                encoding = loaded.encoding
                lineBreak = loaded.lineBreak
                byteSize = resolvedSize
                readOnly = openReadOnly
                isDirty = false
                selectAllActive = false
                clearRangeSelection()
                visibleLayouts.clear()
                activeTextLayout = null
                largeBannerDismissed = false
                wrapOverrideUnlocked = false
                undoStack.clear()
                undoCharCount = 0L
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
                recordRecent(
                    uri = uri,
                    name = name,
                    enc = loaded.encoding,
                    lb = loaded.lineBreak,
                    size = resolvedSize,
                    line = resolveLogicalLine(numbers, mappedIdx),
                    localPath = resolvedPath,
                )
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
        fallbackLocalPath: String? = null,
    ) {
        scope.launch {
            val (name, size) = withContext(Dispatchers.IO) {
                takePersistableSafPermission(context.contentResolver, uri)
                queryMeta(uri, fallbackName = fallbackName, fallbackSize = fallbackSize)
            }
            if (TextDocumentEngine.classifyFileTier(size) == FileTier.VERY_LARGE) {
                pendingLargeFile = PendingLargeFile(uri, name, size, fallbackLocalPath, fromHistory)
            } else {
                loadUri(
                    uri = uri,
                    name = name,
                    openReadOnly = false,
                    initialLine = initialLine,
                    fromHistory = fromHistory,
                    fallbackLocalPath = fallbackLocalPath,
                )
            }
        }
    }

    fun writeSiblingBackupIfPossibleSync(uri: Uri, name: String, fallbackLocalPath: String? = null): Boolean {
        if (!latestPreferences.autoBackup) return false
        if (!hasFullStorageAccess(context)) return true // skipped due to missing permission
        val localFile = resolveLocalFile(context, uri, fallbackPath = fallbackLocalPath) ?: return false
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
        encOverride: EncodingOption = encoding,
        lbOverride: LineBreakStyle = lineBreak,
        onSuccess: (() -> Unit)? = null,
    ) {
        val linesSnapshot = ArrayList(docLines)
        val contSnapshot = docContinuations.copyOf()
        val savedLine = cursorLogicalLine
        val knownLocalPath = if (uri.scheme == "file") uri.path else if (isExistingFile) activeFileLocalPath else null
        val currentFileUri = fileUri
        val currentLocalPath = activeFileLocalPath
        val wasDirty = isDirty
        val formatChanged = (encOverride != encoding || lbOverride != lineBreak)
        scope.launch {
            isBusy = true
            val result = withContext(Dispatchers.IO) {
                runCatching {
                    val resolvedFile = resolveLocalFile(context, uri, fallbackPath = knownLocalPath)
                    val resolvedPath = resolvedFile?.absolutePath ?: knownLocalPath
                    val sameOpenFile = currentFileUri != null && (
                        currentFileUri == uri || (resolvedPath != null && currentLocalPath == resolvedPath)
                        )
                    val shouldBackup = isExistingFile && (!sameOpenFile || wasDirty || formatChanged)
                    // Stream sibling ~ backup BEFORE truncating/overwriting when the file will actually change.
                    val backupSkipped = if (shouldBackup) {
                        writeSiblingBackupIfPossibleSync(uri, name, fallbackLocalPath = resolvedPath)
                    } else {
                        false
                    }
                    val outStream = runCatching {
                        if (uri.scheme == "file" && uri.path != null) {
                            val targetFile = File(uri.path!!)
                            targetFile.parentFile?.let { if (!it.exists()) it.mkdirs() }
                            targetFile.outputStream()
                        } else {
                            context.contentResolver.openOutputStream(uri, "wt")
                        }
                    }.getOrNull() ?: if (hasFullStorageAccess(context)) {
                        resolvedFile
                            ?.takeIf { it.exists() || it.parentFile?.exists() == true }
                            ?.let { runCatching { it.outputStream() }.getOrNull() }
                    } else {
                        null
                    } ?: error("Output stream unavailable")
                    val written = outStream.use { out ->
                        LineBuffer.writeDocumentStream(linesSnapshot, contSnapshot, encOverride, lbOverride, out)
                    }
                    Triple(written, backupSkipped, resolvedPath)
                }
            }
            isBusy = false
            result.onSuccess { (writtenBytes, backupSkipped, resolvedPath) ->
                fileUri = uri
                activeFileLocalPath = resolvedPath
                fileName = name
                encoding = encOverride
                lineBreak = lbOverride
                byteSize = writtenBytes
                isDirty = false
                savedUndoDepth = undoStack.size
                recordRecent(uri, name, encOverride, lbOverride, writtenBytes, savedLine, localPath = resolvedPath)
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
                    takePersistableSafPermission(context.contentResolver, uri)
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
        } else if (!isDirty) {
            showNotice("No changes to save")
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
                            fallbackLocalPath = action.entry.localPath,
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

    fun maybePromptClipboardOptIn(snippet: String) {
        if (latestPreferences.saveClipboardHistory ||
            latestPreferences.clipboardPromptDismissed ||
            clipboardPromptSnoozed ||
            showClipboardPrompt
        ) return
        pendingClipboardSnippet = snippet
        showClipboardPrompt = true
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
        maybePromptClipboardOptIn(safe.text)
    }

    fun insertAtSelection(snippet: String) {
        if (readOnly) return
        if (selectAllActive) {
            val oldLines = ArrayList(docLines)
            val oldCont = docContinuations.copyOf()
            val (inserted, insertedCont) = LineBuffer.splitNormalizedLines(snippet)
            docLines = inserted
            refreshLineMetadata(insertedCont, recomputeMaxLen = true)
            byteSize = LineBuffer.countUtf8Bytes(inserted, insertedCont)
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
            selectAllActive = false
            docVersion++
            activateLine(inserted.lastIndex, inserted.last().length, requestFocus = true)
            return
        }
        if (activeRange != null) {
            val sLine = activeRange.startLine.coerceIn(0, (docLines.size - 1).coerceAtLeast(0))
            val eLine = activeRange.endLine.coerceIn(sLine, (docLines.size - 1).coerceAtLeast(0))
            val oldLines = ArrayList<String>(eLine - sLine + 1)
            val oldCont = BooleanArray(eLine - sLine + 1)
            for (i in sLine..eLine) {
                oldLines.add(docLines[i])
                oldCont[i - sLine] = docContinuations.getOrElse(i) { false }
            }
            val firstLine = docLines[sLine]
            val lastLine = docLines[eLine]
            val sCol = activeRange.startCol.coerceIn(0, firstLine.length)
            val eCol = activeRange.endCol.coerceIn(0, lastLine.length)
            val prefix = firstLine.substring(0, sCol)
            val suffix = lastLine.substring(eCol)
            val combined = prefix + snippet + suffix
            val (inserted, insertedCont) = LineBuffer.splitNormalizedLines(combined)
            if (insertedCont.isNotEmpty()) {
                insertedCont[0] = oldCont.firstOrNull() ?: false
            }
            val (prefixLines, _) = LineBuffer.splitNormalizedLines(prefix + snippet)
            val targetLine = (sLine + prefixLines.lastIndex).coerceIn(0, sLine + inserted.lastIndex)
            val targetCol = prefixLines.last().length

            val oldBytes = LineBuffer.countUtf8Bytes(oldLines, oldCont)
            val newBytes = LineBuffer.countUtf8Bytes(inserted, insertedCont)
            val nextCont = LineBuffer.applySegmentPatch(
                lines = docLines,
                continuations = docContinuations,
                startLine = sLine,
                removeCount = eLine - sLine + 1,
                insertLines = inserted,
                insertContinuations = insertedCont,
            )
            refreshLineMetadata(nextCont, recomputeMaxLen = false)
            val insertedMax = computeMaxSegmentLength(inserted)
            if (insertedMax > maxSegmentLen) maxSegmentLen = insertedMax
            byteSize = (byteSize + (newBytes - oldBytes)).coerceAtLeast(0L)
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
            selectAllActive = false
            selectionMenuOpen = false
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

    fun deleteSelection() {
        if (readOnly) return
        if (selectAllActive) {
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
            selectAllActive = false
            selectionMenuOpen = false
            docVersion++
            activateLine(0, 0, requestFocus = true)
            return
        }
        if (activeRange != null) {
            deleteNormalizedRange(activeRange)
            return
        }
        val sel = activeLineField.selection
        val text = activeLineField.text
        if (!sel.collapsed) {
            val s = sel.min.coerceIn(0, text.length)
            val e = sel.max.coerceIn(s, text.length)
            applyLineEdit(TextFieldValue(text.removeRange(s, e), selection = TextRange(s)))
        }
    }

    fun pasteAtCursor() {
        if (readOnly) return
        val cm = context.getSystemService(Context.CLIPBOARD_SERVICE) as? ClipboardManager
        val fromSystem = extractClipText(context, cm)
        val payload = fromSystem.ifEmpty { lastCopiedSnippet }
        if (payload.isEmpty()) return
        insertAtSelection(payload)
        maybePromptClipboardOptIn(payload)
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
                    val sel = activeLineField.selection
                    if (!sel.collapsed && activeLineField.text.isNotEmpty()) {
                        selectAllActive = false
                        selectionMenuOpen = false
                        activeHandleDrag = null
                        selectMode = true
                        rangeAnchorStart = SelectionPos(activeLineIndex, sel.min)
                        rangeAnchorEnd = SelectionPos(activeLineIndex, sel.max)
                        keyboardController?.hide()
                    } else {
                        openWordSelectionAt(activeLineIndex, sel.min)
                    }
                } else {
                    clearRangeSelection()
                }
            }
            ToolbarActionId.SELECT_ALL -> {
                if (selectAllActive) clearSelectAll() else activateSelectAll()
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
                    onUpdatePreferences(
                        preferences.copy(
                            saveClipboardHistory = enabled,
                            clipboardPromptDismissed = true,
                        )
                    )
                },
                onInsert = { snippet -> insertAtSelection(snippet) },
                onCopy = { snippet -> copyTextToSystem(snippet) },
                onTogglePin = { id ->
                    val target = clipboardItems.firstOrNull { it.id == id } ?: return@ClipboardDrawerContent
                    val pinnedCount = clipboardItems.count { it.pinned }
                    if (!target.pinned && pinnedCount >= TextDocumentEngine.CLIPBOARD_PINNED_LIMIT) {
                        return@ClipboardDrawerContent
                    }
                    val updated = clipboardItems.map {
                        if (it.id == id) it.copy(pinned = !it.pinned) else it
                    }
                    clipboardItems.clear()
                    clipboardItems.addAll(updated)
                    store.savePinnedClipboard(updated)
                },
                onDelete = { id ->
                    val wasPinned = clipboardItems.any { it.id == id && it.pinned }
                    clipboardItems.removeAll { it.id == id }
                    if (wasPinned) {
                        store.savePinnedClipboard(clipboardItems.toList())
                    }
                },
                onClearUnpinned = {
                    clipboardItems.removeAll { !it.pinned }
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
                                                activateSelectAll()
                                            },
                                        )
                                        DropdownMenuItem(
                                            text = { Text("Unselect all") },
                                            leadingIcon = { Icon(AppIcons.Deselect, contentDescription = null) },
                                            onClick = {
                                                menuExpanded = false
                                                clearSelectAll()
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
                                        val prevBytes = LineBuffer.countUtf8Bytes(snapshot, docContinuations)
                                        val nextBytes = LineBuffer.countUtf8Bytes(res.lines, docContinuations)
                                        docLines = res.lines
                                        maxSegmentLen = computeMaxSegmentLength(res.lines)
                                        byteSize = (byteSize + (nextBytes - prevBytes)).coerceAtLeast(0L)
                                        res.deltas.forEach { d ->
                                            val entry = UndoEntry.WordDelta(d)
                                            undoStack.add(entry)
                                            undoCharCount += undoEntryChars(entry)
                                            while (undoStack.size > LineBuffer.MAX_UNDO_PATCHES || (undoStack.size > 1 && undoCharCount > LineBuffer.MAX_UNDO_CHARS)) {
                                                val evicted = undoStack.removeAt(0)
                                                undoCharCount = (undoCharCount - undoEntryChars(evicted)).coerceAtLeast(0L)
                                                if (savedUndoDepth > 0) savedUndoDepth-- else savedUndoDepth = -1
                                            }
                                        }
                                        redoStack.clear()
                                        isDirty = true
                                        clearSelectAll()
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
                val gutterFontSizeSp = 12
                val gutterDigits = logicalLineCount.toString().length.coerceAtLeast(2)
                val gutterWidthDp = (gutterDigits * gutterFontSizeSp * 0.65f + 10f).dp
                val gutterTotalDp = if (preferences.showLineNumbers) gutterWidthDp + 1.dp else 0.dp
                val rowUnderlineColor = if (viewportBg.luminance() < 0.5f) {
                    Color(0xFFEF5350)
                } else {
                    Color(0xFFD32F2F)
                }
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
                        val viewportWidthPx = with(density) { minViewportWidth.toPx() }
                        val viewportHeightPx = with(density) { minViewportHeight.toPx() }
                        val gutterTotalPx = with(density) { gutterTotalDp.toPx() }
                        val textStartPadDp = if (preferences.showLineNumbers) 6.dp else 12.dp
                        val textStartPadPx = with(density) { textStartPadDp.toPx() }
                        val textLeftPx = gutterTotalPx + textStartPadPx
                        val lineHeightPx = with(density) { (preferences.fontSizeSp * preferences.lineHeight).sp.toPx() }
                        val handleSizeDp = (preferences.fontSizeSp * 1.7f).roundToInt().coerceIn(20, 29).dp
                        val handleSizePx = with(density) { handleSizeDp.toPx() }
                        val handleTouchDp = 44.dp
                        val handleTouchPx = with(density) { handleTouchDp.toPx() }
                        val edgeZonePx = with(density) { 48.dp.toPx() }
                        val estimatedTextWidthDp = (
                            maxOf(maxSegmentLen, activeLineField.text.length)
                                .coerceAtMost(LineBuffer.MAX_SEGMENT_CHARS) *
                                preferences.fontSizeSp * 0.72f + 64f
                            ).dp
                        val contentWidthDp = maxOf(minViewportWidth, gutterTotalDp + estimatedTextWidthDp)

                        fun resolvePosAtViewport(vx: Float, vy: Float): SelectionPos? {
                            val layoutInfo = lazyListState.layoutInfo
                            val textItems = layoutInfo.visibleItemsInfo.filter { it.index in 0 until currentLineCount }
                            if (textItems.isEmpty()) return null
                            val picked = textItems.firstOrNull { item ->
                                val top = item.offset - layoutInfo.viewportStartOffset
                                vy >= top && vy <= top + item.size
                            } ?: if (vy < (textItems.first().offset - layoutInfo.viewportStartOffset)) {
                                textItems.first()
                            } else {
                                textItems.last()
                            }
                            val idx = picked.index
                            val line = docLines.getOrElse(idx) { "" }
                            if (line.isEmpty()) return SelectionPos(idx, 0)
                            val itemTop = picked.offset - layoutInfo.viewportStartOffset
                            val hPx = if (effectiveWrap) 0f else hScroll.value.toFloat()
                            val localX = (vx - textLeftPx + hPx).coerceAtLeast(0f)
                            val localY = (vy - itemTop).coerceAtLeast(0f)
                            val layout = visibleLayouts[idx]
                            val col = if (layout != null) {
                                layout.getOffsetForPosition(
                                    Offset(localX, localY.coerceIn(0f, layout.size.height.toFloat()))
                                ).coerceIn(0, line.length)
                            } else {
                                val approxCharW = (preferences.fontSizeSp * 0.6f * density.density).coerceAtLeast(4f)
                                (localX / approxCharW).roundToInt().coerceIn(0, line.length)
                            }
                            return SelectionPos(idx, col)
                        }

                        fun updateDraggedAnchor(isStart: Boolean, vx: Float, vy: Float) {
                            val targetY = vy - handleSizePx * 0.45f - lineHeightPx * 0.45f
                            val next = resolvePosAtViewport(vx, targetY) ?: return
                            if (isStart) {
                                rangeAnchorStart = next
                            } else {
                                rangeAnchorEnd = next
                            }
                        }

                        fun openSelectionMenuAt(viewportX: Float, viewportY: Float) {
                            val menuW = with(density) { 310.dp.toPx() }.coerceAtMost((viewportWidthPx - with(density) { 16.dp.toPx() }).coerceAtLeast(1f))
                            val menuH = with(density) { 52.dp.toPx() }
                            val rawX = (viewportX - menuW / 2f)
                                .coerceIn(with(density) { 8.dp.toPx() }, (viewportWidthPx - menuW - with(density) { 8.dp.toPx() }).coerceAtLeast(0f))
                            val rawY = if (viewportY > menuH + with(density) { 24.dp.toPx() }) {
                                viewportY - menuH - with(density) { 14.dp.toPx() }
                            } else {
                                (viewportY + lineHeightPx).coerceAtMost((viewportHeightPx - menuH).coerceAtLeast(0f))
                            }
                            selectionMenuOffset = IntOffset(rawX.roundToInt(), rawY.roundToInt())
                            selectionMenuOpen = true
                        }

                        fun viewportPosForItem(itemIdx: Int, localPos: Offset): Offset {
                            val itemInfo = lazyListState.layoutInfo.visibleItemsInfo.firstOrNull { it.index == itemIdx }
                            val itemTop = if (itemInfo != null) {
                                (itemInfo.offset - lazyListState.layoutInfo.viewportStartOffset).toFloat()
                            } else {
                                viewportHeightPx * 0.4f
                            }
                            val hPx = if (effectiveWrap) 0f else hScroll.value.toFloat()
                            return Offset(textLeftPx + localPos.x - hPx, itemTop + localPos.y)
                        }

                        fun isPosInsideVisualSelection(
                            itemIdx: Int,
                            localPos: Offset,
                            layout: TextLayoutResult?,
                            lineText: String,
                            range: NormalizedSelection,
                        ): Boolean {
                            val col = (layout?.getOffsetForPosition(localPos) ?: lineText.length).coerceIn(0, lineText.length)
                            return if (layout != null && itemIdx in range.startLine..range.endLine) {
                                val vLine = layout.getLineForVerticalPosition(localPos.y.coerceIn(0f, layout.size.height.toFloat()))
                                val lineLeft = layout.getLineLeft(vLine)
                                val lineRight = layout.getLineRight(vLine)
                                val pad = with(density) { 4.dp.toPx() }
                                val withinX = if (lineText.isEmpty()) {
                                    localPos.x in (lineLeft - pad)..(lineLeft + with(density) { 24.dp.toPx() })
                                } else {
                                    localPos.x in (lineLeft - pad)..(lineRight + pad)
                                }
                                withinX && isPosInsideSelection(itemIdx, col, range)
                            } else {
                                isPosInsideSelection(itemIdx, col, range)
                            }
                        }

                        // Auto-scroll smoothly while dragging a handle near viewport edges.
                        LaunchedEffect(activeHandleDrag) {
                            while (activeHandleDrag != null) {
                                val draggingStart = activeHandleDrag ?: break
                                var scrolled = false
                                val dy = when {
                                    dragPointerY < edgeZonePx -> -((edgeZonePx - dragPointerY) * 0.45f).coerceIn(6f, 32f)
                                    dragPointerY > viewportHeightPx - edgeZonePx -> ((dragPointerY - (viewportHeightPx - edgeZonePx)) * 0.45f).coerceIn(6f, 32f)
                                    else -> 0f
                                }
                                if (dy != 0f) {
                                    lazyListState.scrollBy(dy)
                                    scrolled = true
                                }
                                if (!effectiveWrap) {
                                    val dx = when {
                                        dragPointerX < gutterTotalPx + edgeZonePx * 0.6f -> -16f
                                        dragPointerX > viewportWidthPx - edgeZonePx * 0.6f -> 16f
                                        else -> 0f
                                    }
                                    if (dx != 0f) {
                                        hScroll.scrollBy(dx)
                                        scrolled = true
                                    }
                                }
                                if (scrolled) {
                                    updateDraggedAnchor(draggingStart, dragPointerX, dragPointerY)
                                }
                                delay(16)
                            }
                        }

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
                                    val showRowUnderline = preferences.rowUnderline && isActive && !selectMode && !selectAllActive
                                    val rowBg = viewportBg
                                    var textLayout by remember(idx) { mutableStateOf<TextLayoutResult?>(null) }

                                    Row(
                                        modifier = Modifier
                                            .fillMaxWidth()
                                            .background(rowBg)
                                            .drawWithContent {
                                                drawContent()
                                                if (showRowUnderline) {
                                                    val strokePx = 0.5.dp.toPx()
                                                    val layout = visibleLayouts[idx] ?: textLayout
                                                    val lineBottom = if (layout != null && layout.lineCount > 0) {
                                                        val offset = if (!readOnly && activeLineIndex == idx) {
                                                            activeLineField.selection.end.coerceIn(0, layout.layoutInput.text.length)
                                                        } else {
                                                            0
                                                        }
                                                        val visualRow = layout.getLineForOffset(offset)
                                                        layout.getLineBottom(visualRow)
                                                    } else {
                                                        size.height
                                                    }
                                                    val y = (lineBottom - strokePx / 2f).coerceIn(strokePx / 2f, (size.height - strokePx / 2f).coerceAtLeast(strokePx / 2f))
                                                    drawLine(
                                                        color = rowUnderlineColor,
                                                        start = Offset(0f, y),
                                                        end = Offset(size.width, y),
                                                        strokeWidth = strokePx,
                                                    )
                                                }
                                            }
                                            .clickable(
                                                interactionSource = remember { MutableInteractionSource() },
                                                indication = null,
                                            ) {
                                                if (selectMode) {
                                                    if (selectionMenuOpen) {
                                                        selectionMenuOpen = false
                                                    } else {
                                                        clearRangeSelection()
                                                    }
                                                } else if (selectAllActive) {
                                                    clearSelectAll()
                                                } else {
                                                    activateLine(idx, line.length, requestFocus = !readOnly)
                                                }
                                            },
                                        verticalAlignment = Alignment.Top,
                                    ) {
                                        if (preferences.showLineNumbers) {
                                            val opaqueGutterBg = viewportBg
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
                                            .background(if (selectAllActive) selectAllBg else rowBg)
                                            .padding(start = textStartPadDp, end = 16.dp)

                                        if (isActive && !readOnly && !selectMode && !selectAllActive) {
                                            val boundToken = activeLineEditToken
                                            val baseTextToolbar = LocalTextToolbar.current
                                            val docSelectAllToolbar = remember(baseTextToolbar) {
                                                object : TextToolbar {
                                                    override val status: TextToolbarStatus get() = baseTextToolbar.status
                                                    override fun hide() = baseTextToolbar.hide()
                                                    override fun showMenu(
                                                        rect: Rect,
                                                        onCopyRequested: (() -> Unit)?,
                                                        onPasteRequested: (() -> Unit)?,
                                                        onCutRequested: (() -> Unit)?,
                                                        onSelectAllRequested: (() -> Unit)?,
                                                    ) {
                                                        baseTextToolbar.showMenu(
                                                            rect = rect,
                                                            onCopyRequested = onCopyRequested,
                                                            onPasteRequested = onPasteRequested,
                                                            onCutRequested = onCutRequested,
                                                            onSelectAllRequested = if (onSelectAllRequested != null) {
                                                                {
                                                                    baseTextToolbar.hide()
                                                                    activateSelectAll()
                                                                }
                                                            } else {
                                                                null
                                                            },
                                                        )
                                                    }
                                                }
                                            }
                                            val insertNewlineAtCursor: () -> Unit = {
                                                val sel = activeLineField.selection
                                                val curText = activeLineField.text
                                                val s = sel.min.coerceIn(0, curText.length)
                                                val e = sel.max.coerceIn(s, curText.length)
                                                val nextText = curText.replaceRange(s, e, "\n")
                                                applyLineEdit(
                                                    nextField = TextFieldValue(
                                                        text = nextText,
                                                        selection = TextRange(s + 1),
                                                    ),
                                                    sourceIdx = idx,
                                                    sourceToken = boundToken,
                                                )
                                            }
                                            CompositionLocalProvider(LocalTextToolbar provides docSelectAllToolbar) {
                                            BasicTextField(
                                                value = activeLineField,
                                                onValueChange = { next ->
                                                    applyLineEdit(
                                                        nextField = next,
                                                        sourceIdx = idx,
                                                        sourceToken = boundToken,
                                                    )
                                                },
                                                textStyle = textStyle,
                                                cursorBrush = SolidColor(selectionAccent),
                                                singleLine = false,
                                                keyboardOptions = KeyboardOptions(imeAction = ImeAction.Default),
                                                keyboardActions = KeyboardActions(
                                                    onDone = { insertNewlineAtCursor() },
                                                ),
                                                onTextLayout = {
                                                    activeTextLayout = it
                                                    visibleLayouts[idx] = it
                                                },
                                                modifier = contentMod
                                                    .focusRequester(activeFocusRequester)
                                                    .pointerInput(idx, docVersion, readOnly, effectiveWrap) {
                                                        awaitEachGesture {
                                                            val down = awaitFirstDown(
                                                                requireUnconsumed = false,
                                                                pass = PointerEventPass.Initial,
                                                            )
                                                            val downTime = down.uptimeMillis
                                                            val downPos = down.position
                                                            var moved = false
                                                            var released = false
                                                            var upPos = downPos
                                                            val endedBeforeLongPress = withTimeoutOrNull(viewConfiguration.longPressTimeoutMillis) {
                                                                while (true) {
                                                                    val event = awaitPointerEvent(PointerEventPass.Initial)
                                                                    val change = event.changes.firstOrNull { it.id == down.id } ?: break
                                                                    if ((change.position - downPos).getDistance() > viewConfiguration.touchSlop) {
                                                                        moved = true
                                                                        break
                                                                    }
                                                                    if (change.changedToUp() || !change.pressed) {
                                                                        upPos = change.position
                                                                        released = true
                                                                        break
                                                                    }
                                                                }
                                                                true
                                                            }
                                                            if (endedBeforeLongPress == null && !moved && !released) {
                                                                // Long-press on active line: intercept before stock handles, select word, show handles + popup.
                                                                lastTapLine = -1
                                                                haptics.performHapticFeedback(HapticFeedbackType.LongPress)
                                                                val offset = (visibleLayouts[idx] ?: activeTextLayout)?.getOffsetForPosition(downPos) ?: 0
                                                                openWordSelectionAt(idx, offset)
                                                                val vp = viewportPosForItem(idx, downPos)
                                                                openSelectionMenuAt(vp.x, vp.y)
                                                                while (true) {
                                                                    val event = awaitPointerEvent(PointerEventPass.Initial)
                                                                    val change = event.changes.firstOrNull { it.id == down.id } ?: break
                                                                    change.consume()
                                                                    if (change.changedToUp() || !change.pressed) {
                                                                        break
                                                                    }
                                                                }
                                                            } else if (released && !moved) {
                                                                val now = SystemClock.uptimeMillis()
                                                                val pressDur = now - downTime
                                                                if (pressDur < viewConfiguration.longPressTimeoutMillis) {
                                                                    val isDouble = lastTapLine == idx &&
                                                                        (now - lastTapTimeMs) in 1L..viewConfiguration.doubleTapTimeoutMillis &&
                                                                        (upPos - lastTapPos).getDistance() <= viewConfiguration.touchSlop * 3f
                                                                    if (isDouble) {
                                                                        lastTapLine = -1
                                                                        lastTapTimeMs = 0L
                                                                        val offset = (visibleLayouts[idx] ?: activeTextLayout)?.getOffsetForPosition(upPos) ?: 0
                                                                        openWordSelectionAt(idx, offset)
                                                                        val vp = viewportPosForItem(idx, upPos)
                                                                        openSelectionMenuAt(vp.x, vp.y)
                                                                    } else {
                                                                        lastTapLine = idx
                                                                        lastTapTimeMs = now
                                                                        lastTapPos = upPos
                                                                    }
                                                                } else {
                                                                    lastTapLine = -1
                                                                }
                                                            } else {
                                                                lastTapLine = -1
                                                            }
                                                        }
                                                    }
                                                    .onPreviewKeyEvent { ev ->
                                                        if (ev.type != KeyEventType.KeyDown) {
                                                            false
                                                        } else if (
                                                            ev.key == Key.Backspace &&
                                                            activeLineField.selection.collapsed &&
                                                            activeLineField.selection.start == 0 &&
                                                            activeLineIndex > 0
                                                        ) {
                                                            mergeCurrentLineUp()
                                                            true
                                                        } else if (ev.isCtrlPressed && ev.key == Key.A) {
                                                            activateSelectAll()
                                                            true
                                                        } else if (ev.key == Key.Enter && !effectiveWrap) {
                                                            insertNewlineAtCursor()
                                                            true
                                                        } else {
                                                            false
                                                        }
                                                    },
                                                decorationBox = { inner ->
                                                    Box {
                                                        if (currentLineCount == 1 && activeLineField.text.isEmpty()) {
                                                            Text(
                                                                text = emptyPlaceholder,
                                                                style = textStyle.copy(color = viewportFg.copy(alpha = 0.38f)),
                                                            )
                                                        }
                                                        inner()
                                                    }
                                                },
                                            )
                                            }
                                        } else {
                                            val displayText = if (line.isEmpty()) " " else line
                                            val rowSelBounds: Pair<Int, Int>? = if (
                                                activeRange != null &&
                                                idx in activeRange.startLine..activeRange.endLine
                                            ) {
                                                if (activeRange.startLine == activeRange.endLine && activeRange.startCol == activeRange.endCol) {
                                                    val c = activeRange.startCol.coerceIn(0, displayText.lastIndex.coerceAtLeast(0))
                                                    c to (c + 1).coerceAtMost(displayText.length)
                                                } else {
                                                    val s = if (idx == activeRange.startLine) activeRange.startCol.coerceIn(0, displayText.length) else 0
                                                    val e = if (idx == activeRange.endLine) activeRange.endCol.coerceIn(0, displayText.length) else displayText.length
                                                    if (e > s) s to e else null
                                                }
                                            } else {
                                                null
                                            }
                                            Text(
                                                text = displayText,
                                                style = textStyle,
                                                softWrap = effectiveWrap,
                                                maxLines = if (effectiveWrap) Int.MAX_VALUE else 1,
                                                overflow = TextOverflow.Clip,
                                                onTextLayout = {
                                                    textLayout = it
                                                    visibleLayouts[idx] = it
                                                },
                                                modifier = contentMod
                                                    .drawBehind {
                                                        val bounds = rowSelBounds ?: return@drawBehind
                                                        val layout = textLayout ?: return@drawBehind
                                                        val maxOffset = layout.layoutInput.text.length
                                                        val cs = bounds.first.coerceIn(0, maxOffset)
                                                        val ce = bounds.second.coerceIn(cs, maxOffset)
                                                        if (ce <= cs) return@drawBehind
                                                        val firstVisual = layout.getLineForOffset(cs)
                                                        val lastVisual = layout.getLineForOffset((ce - 1).coerceAtLeast(cs))
                                                        val emptyMinW = 8.dp.toPx()
                                                        for (vLine in firstVisual..lastVisual) {
                                                            val top = layout.getLineTop(vLine).coerceAtLeast(0f)
                                                            val bottom = layout.getLineBottom(vLine).coerceAtMost(size.height)
                                                            if (bottom <= top) continue
                                                            val leftX = if (vLine == firstVisual) {
                                                                layout.getHorizontalPosition(cs, usePrimaryDirection = true)
                                                            } else {
                                                                layout.getLineLeft(vLine)
                                                            }
                                                            val rightX = if (vLine == lastVisual) {
                                                                layout.getHorizontalPosition(ce, usePrimaryDirection = true)
                                                            } else {
                                                                layout.getLineRight(vLine)
                                                            }
                                                            val minX = minOf(leftX, rightX)
                                                            val maxX = maxOf(leftX, rightX)
                                                            val drawW = (maxX - minX).coerceAtLeast(if (line.isEmpty()) emptyMinW else 0f)
                                                            if (drawW > 0f) {
                                                                drawRect(
                                                                    color = rangeBg,
                                                                    topLeft = Offset(minX, top),
                                                                    size = Size(drawW, bottom - top),
                                                                )
                                                            }
                                                        }
                                                    }
                                                    .pointerInput(idx, selectMode, selectAllActive, activeRange, line, readOnly, effectiveWrap) {
                                                        detectTapGestures(
                                                            onTap = { pos ->
                                                                val now = SystemClock.uptimeMillis()
                                                                val layout = textLayout
                                                                val offset = layout?.getOffsetForPosition(pos) ?: line.length
                                                                val col = offset.coerceIn(0, line.length)
                                                                if (selectMode && activeRange != null) {
                                                                    if (isPosInsideVisualSelection(idx, pos, layout, line, activeRange)) {
                                                                        val vp = viewportPosForItem(idx, pos)
                                                                        openSelectionMenuAt(vp.x, vp.y)
                                                                    } else if (selectionMenuOpen) {
                                                                        selectionMenuOpen = false
                                                                    } else {
                                                                        clearRangeSelection()
                                                                    }
                                                                } else if (selectAllActive) {
                                                                    val vp = viewportPosForItem(idx, pos)
                                                                    openSelectionMenuAt(vp.x, vp.y)
                                                                } else {
                                                                    lastTapLine = idx
                                                                    lastTapTimeMs = now
                                                                    lastTapPos = pos
                                                                    activateLine(idx, col, requestFocus = !readOnly)
                                                                }
                                                            },
                                                            onDoubleTap = { pos ->
                                                                if (selectAllActive) {
                                                                    clearSelectAll()
                                                                } else {
                                                                    val offset = textLayout?.getOffsetForPosition(pos) ?: 0
                                                                    openWordSelectionAt(idx, offset)
                                                                }
                                                            },
                                                            onLongPress = { pos ->
                                                                val layout = textLayout
                                                                haptics.performHapticFeedback(HapticFeedbackType.LongPress)
                                                                val alreadySelected = selectAllActive || (
                                                                    selectMode && activeRange != null &&
                                                                        isPosInsideVisualSelection(idx, pos, layout, line, activeRange)
                                                                    )
                                                                if (alreadySelected) {
                                                                    val vp = viewportPosForItem(idx, pos)
                                                                    openSelectionMenuAt(vp.x, vp.y)
                                                                } else {
                                                                    val offset = layout?.getOffsetForPosition(pos) ?: 0
                                                                    openWordSelectionAt(idx, offset)
                                                                    val vp = viewportPosForItem(idx, pos)
                                                                    openSelectionMenuAt(vp.x, vp.y)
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
                                            .height(minViewportHeight.coerceAtLeast(160.dp))
                                            .clickable(
                                                interactionSource = emptyTapInteraction,
                                                indication = null,
                                            ) {
                                                if (selectMode) {
                                                    if (selectionMenuOpen) selectionMenuOpen = false else clearRangeSelection()
                                                } else if (selectAllActive) {
                                                    clearSelectAll()
                                                } else {
                                                    val last = (docLines.size - 1).coerceAtLeast(0)
                                                    val lastText = docLines.getOrElse(last) { "" }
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

                        // Stock-style ~30dp teardrop selection handles layered above the editor & gutter.
                        if (selectMode && activeRange != null) {
                            val layoutInfo = lazyListState.layoutInfo
                            val hPx = if (effectiveWrap) 0f else hScroll.value.toFloat()
                            val isCollapsedEmpty = activeRange.startLine == activeRange.endLine &&
                                activeRange.startCol == activeRange.endCol

                            fun computeHandleAnchor(lineIdx: Int, col: Int): Offset? {
                                val itemInfo = layoutInfo.visibleItemsInfo.firstOrNull { it.index == lineIdx } ?: return null
                                val itemTop = (itemInfo.offset - layoutInfo.viewportStartOffset).toFloat()
                                val layout = visibleLayouts[lineIdx]
                                val lineText = docLines.getOrElse(lineIdx) { "" }
                                val safeCol = if (layout != null) {
                                    col.coerceIn(0, layout.layoutInput.text.length)
                                } else {
                                    col.coerceIn(0, lineText.length)
                                }
                                val rect = layout?.getCursorRect(safeCol)
                                val ax = if (rect != null) {
                                    textLeftPx + rect.left - hPx
                                } else {
                                    textLeftPx + safeCol * preferences.fontSizeSp * 0.6f * density.density - hPx
                                }
                                val ay = itemTop + (rect?.bottom ?: lineHeightPx)
                                return Offset(ax, ay)
                            }

                            val startAnchor = computeHandleAnchor(activeRange.startLine, activeRange.startCol)
                                ?: if (activeHandleDrag == true) Offset(dragPointerX + handleSizePx * 0.5f, dragPointerY - handleSizePx * 0.5f) else null
                            val endAnchor = computeHandleAnchor(activeRange.endLine, activeRange.endCol)
                                ?: if (activeHandleDrag == false) Offset(dragPointerX - handleSizePx * 0.5f, dragPointerY - handleSizePx * 0.5f) else null
                            val padInsideTouchX = (handleTouchPx - handleSizePx) * 0.5f
                            val latestViewportSize by rememberUpdatedState(Offset(viewportWidthPx, viewportHeightPx))
                            val latestUpdateAnchor by rememberUpdatedState<(Boolean, Float, Float) -> Unit> { isStart, vx, vy ->
                                updateDraggedAnchor(isStart, vx, vy)
                            }

                            val minHandleX = if (!effectiveWrap && preferences.showLineNumbers) gutterTotalPx - 2f else Float.NEGATIVE_INFINITY
                            if (startAnchor != null && startAnchor.x >= minHandleX) {
                                val rawLeft = startAnchor.x - handleSizePx
                                val clampedLeft = if (isCollapsedEmpty && startAnchor.x < handleSizePx) {
                                    0f
                                } else {
                                    rawLeft.coerceIn(0f, (viewportWidthPx - handleSizePx).coerceAtLeast(0f))
                                }
                                val clampedTop = startAnchor.y.coerceIn(0f, (viewportHeightPx - handleSizePx).coerceAtLeast(0f))
                                val boxLeft = (clampedLeft - padInsideTouchX).roundToInt()
                                val boxTop = clampedTop.roundToInt()
                                val latestStartCenter by rememberUpdatedState(
                                    Offset(clampedLeft + handleSizePx * 0.5f, clampedTop + handleSizePx * 0.5f)
                                )
                                val teardropShape = RoundedCornerShape(
                                    topStartPercent = 50,
                                    topEndPercent = 0,
                                    bottomEndPercent = 50,
                                    bottomStartPercent = 50,
                                )
                                Box(
                                    modifier = Modifier
                                        .offset { IntOffset(boxLeft, boxTop) }
                                        .size(width = handleTouchDp, height = handleTouchDp)
                                        .zIndex(8f)
                                        .pointerInput(Unit) {
                                            detectDragGestures(
                                                onDragStart = {
                                                    selectionMenuOpen = false
                                                    activeHandleDrag = true
                                                    dragPointerX = latestStartCenter.x
                                                    dragPointerY = latestStartCenter.y
                                                },
                                                onDrag = { change, dragAmount ->
                                                    change.consume()
                                                    val vp = latestViewportSize
                                                    dragPointerX = (dragPointerX + dragAmount.x).coerceIn(0f, vp.x)
                                                    dragPointerY = (dragPointerY + dragAmount.y).coerceIn(0f, vp.y)
                                                    latestUpdateAnchor(true, dragPointerX, dragPointerY)
                                                },
                                                onDragEnd = {
                                                    activeHandleDrag = null
                                                    val norm = normalizeSelection(rangeAnchorStart, rangeAnchorEnd)
                                                    if (norm != null) {
                                                        rangeAnchorStart = SelectionPos(norm.startLine, norm.startCol)
                                                        rangeAnchorEnd = SelectionPos(norm.endLine, norm.endCol)
                                                    }
                                                },
                                                onDragCancel = { activeHandleDrag = null },
                                            )
                                        },
                                    contentAlignment = Alignment.TopCenter,
                                ) {
                                    Surface(
                                        shape = teardropShape,
                                        color = selectionAccent,
                                        shadowElevation = 3.dp,
                                        modifier = Modifier.size(handleSizeDp),
                                    ) {}
                                }
                            }

                            if (endAnchor != null && endAnchor.x >= minHandleX) {
                                val rawLeft = if (isCollapsedEmpty && endAnchor.x < handleSizePx) {
                                    handleSizePx
                                } else {
                                    endAnchor.x
                                }
                                val clampedLeft = rawLeft.coerceIn(0f, (viewportWidthPx - handleSizePx).coerceAtLeast(0f))
                                val clampedTop = endAnchor.y.coerceIn(0f, (viewportHeightPx - handleSizePx).coerceAtLeast(0f))
                                val boxLeft = (clampedLeft - padInsideTouchX).roundToInt()
                                val boxTop = clampedTop.roundToInt()
                                val latestEndCenter by rememberUpdatedState(
                                    Offset(clampedLeft + handleSizePx * 0.5f, clampedTop + handleSizePx * 0.5f)
                                )
                                val teardropShape = RoundedCornerShape(
                                    topStartPercent = 0,
                                    topEndPercent = 50,
                                    bottomEndPercent = 50,
                                    bottomStartPercent = 50,
                                )
                                Box(
                                    modifier = Modifier
                                        .offset { IntOffset(boxLeft, boxTop) }
                                        .size(width = handleTouchDp, height = handleTouchDp)
                                        .zIndex(8f)
                                        .pointerInput(Unit) {
                                            detectDragGestures(
                                                onDragStart = {
                                                    selectionMenuOpen = false
                                                    activeHandleDrag = false
                                                    dragPointerX = latestEndCenter.x
                                                    dragPointerY = latestEndCenter.y
                                                },
                                                onDrag = { change, dragAmount ->
                                                    change.consume()
                                                    val vp = latestViewportSize
                                                    dragPointerX = (dragPointerX + dragAmount.x).coerceIn(0f, vp.x)
                                                    dragPointerY = (dragPointerY + dragAmount.y).coerceIn(0f, vp.y)
                                                    latestUpdateAnchor(false, dragPointerX, dragPointerY)
                                                },
                                                onDragEnd = {
                                                    activeHandleDrag = null
                                                    val norm = normalizeSelection(rangeAnchorStart, rangeAnchorEnd)
                                                    if (norm != null) {
                                                        rangeAnchorStart = SelectionPos(norm.startLine, norm.startCol)
                                                        rangeAnchorEnd = SelectionPos(norm.endLine, norm.endCol)
                                                    }
                                                },
                                                onDragCancel = { activeHandleDrag = null },
                                            )
                                        },
                                    contentAlignment = Alignment.TopCenter,
                                ) {
                                    Surface(
                                        shape = teardropShape,
                                        color = selectionAccent,
                                        shadowElevation = 3.dp,
                                        modifier = Modifier.size(handleSizeDp),
                                    ) {}
                                }
                            }
                        }

                        // Floating action popup shown when tapping inside highlighted text or Select All.
                        if (selectionMenuOpen && (activeRange != null || selectAllActive)) {
                            Popup(
                                alignment = Alignment.TopStart,
                                offset = selectionMenuOffset,
                                onDismissRequest = { selectionMenuOpen = false },
                                properties = PopupProperties(focusable = true),
                            ) {
                                Surface(
                                    shape = RoundedCornerShape(16.dp),
                                    color = MaterialTheme.colorScheme.surfaceContainerHigh,
                                    shadowElevation = 6.dp,
                                ) {
                                    Row(
                                        modifier = Modifier
                                            .horizontalScroll(rememberScrollState())
                                            .padding(horizontal = 4.dp, vertical = 2.dp),
                                        verticalAlignment = Alignment.CenterVertically,
                                    ) {
                                        @Composable
                                        fun PopupAction(
                                            label: String,
                                            muted: Boolean = false,
                                            onClick: () -> Unit,
                                        ) {
                                            Box(
                                                modifier = Modifier
                                                    .clip(RoundedCornerShape(10.dp))
                                                    .clickable(onClick = onClick)
                                                    .padding(horizontal = 9.dp, vertical = 8.dp),
                                                contentAlignment = Alignment.Center,
                                            ) {
                                                Text(
                                                    text = label,
                                                    fontSize = 13.sp,
                                                    fontWeight = if (muted) FontWeight.Normal else FontWeight.Medium,
                                                    color = if (muted) {
                                                        MaterialTheme.colorScheme.onSurfaceVariant
                                                    } else {
                                                        MaterialTheme.colorScheme.primary
                                                    },
                                                    maxLines = 1,
                                                    softWrap = false,
                                                )
                                            }
                                        }
                                        PopupAction("Copy") {
                                            copySelection()
                                            clearRangeSelection()
                                            clearSelectAll()
                                        }
                                        if (!readOnly) {
                                            PopupAction("Cut") {
                                                cutSelection()
                                                selectionMenuOpen = false
                                            }
                                            PopupAction("Paste") {
                                                pasteAtCursor()
                                                selectionMenuOpen = false
                                            }
                                            PopupAction("Delete") {
                                                deleteSelection()
                                                selectionMenuOpen = false
                                            }
                                        }
                                        if (!selectAllActive) {
                                            PopupAction("All") { activateSelectAll() }
                                        }
                                        PopupAction("Cancel", muted = true) {
                                            clearRangeSelection()
                                            clearSelectAll()
                                        }
                                    }
                                }
                            }
                        }

                        // Draggable fast scrollbar on the right edge for large files and selection mode.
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
                                    tabMode = preferences.tabMode,
                                    selectMode = selectMode,
                                    wordWrap = effectiveWrap,
                                    readOnly = readOnly,
                                    floating = true,
                                    onSelectTabMode = { mode ->
                                        onUpdatePreferences(preferences.copy(tabMode = mode))
                                    },
                                    onAction = handleToolbarAction,
                                )
                            }
                        }
                    }
                }

                // Compact muted Status Bar (11sp / 13sp lineHeight / 2dp vertical padding)
                val statusMuted = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.65f)
                val statusTextStyle = TextStyle(
                    fontSize = 11.sp,
                    lineHeight = 13.sp,
                    color = statusMuted,
                )
                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .background(MaterialTheme.colorScheme.surfaceContainerLow)
                        .padding(horizontal = 20.dp, vertical = 2.dp),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        Text(
                            text = "Ln $cursorLogicalLine, Col $cursorCol",
                            style = statusTextStyle,
                            modifier = Modifier.clickable { showGoToLine = true },
                        )
                        Text("·", style = statusTextStyle)
                        Text(
                            text = if (selectAllActive) "All selected" else TextDocumentEngine.formatBytes(byteSize),
                            style = statusTextStyle,
                        )
                    }
                    Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        Text(
                            text = encoding.label,
                            style = statusTextStyle,
                            modifier = Modifier.clickable { showEncoding = true },
                        )
                        Text("·", style = statusTextStyle)
                        Text(
                            text = lineBreak.label,
                            style = statusTextStyle,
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
                        tabMode = preferences.tabMode,
                        selectMode = selectMode,
                        wordWrap = effectiveWrap,
                        readOnly = readOnly,
                        onSelectTabMode = { mode ->
                            onUpdatePreferences(preferences.copy(tabMode = mode))
                        },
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
        if (hasStoragePermission) {
            val initialDirPath = remember(activeFileLocalPath, preferences.defaultSaveFolder) {
                activeFileLocalPath
                    ?.let { File(it).parentFile?.takeIf { dir -> dir.exists() }?.absolutePath }
                    ?: preferences.defaultSaveFolder
            }
            SaveAsBrowserDialog(
                initialFolder = initialDirPath,
                initialName = suggested,
                initialEncoding = encoding,
                initialLineBreak = lineBreak,
                autoBackupActive = preferences.autoBackup,
                onSaveToFile = { targetFile, chosenEnc, chosenLb ->
                    showSaveAsDialog = false
                    val cb = pendingSaveCallback
                    pendingSaveCallback = null
                    writeToUri(
                        uri = Uri.fromFile(targetFile),
                        name = targetFile.name,
                        isExistingFile = targetFile.exists(),
                        encOverride = chosenEnc,
                        lbOverride = chosenLb,
                        onSuccess = cb,
                    )
                },
                onUseSystemPicker = { chosenName ->
                    showSaveAsDialog = false
                    saveAsLauncher.launch(chosenName)
                },
                onDismiss = {
                    showSaveAsDialog = false
                    pendingSaveCallback = null
                },
            )
        } else {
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
    }

    if (showClipboardPrompt) {
        ClipboardOptInDialog(
            onTurnOn = {
                showClipboardPrompt = false
                onUpdatePreferences(
                    preferences.copy(
                        saveClipboardHistory = true,
                        clipboardPromptDismissed = true,
                    )
                )
                val captured = pendingClipboardSnippet.ifEmpty {
                    val cm = context.getSystemService(Context.CLIPBOARD_SERVICE) as? ClipboardManager
                    extractClipText(context, cm)
                }
                pendingClipboardSnippet = ""
                if (captured.isNotEmpty()) {
                    val previousPinned = clipboardItems.filter { it.pinned }
                    val updated = TextDocumentEngine.upsertClipboardItem(
                        existing = clipboardItems.toList(),
                        rawText = captured,
                        id = System.currentTimeMillis().toString(),
                        createdAt = "Just now",
                    )
                    clipboardItems.clear()
                    clipboardItems.addAll(updated)
                    if (updated.filter { it.pinned } != previousPinned) {
                        store.savePinnedClipboard(updated)
                    }
                }
            },
            onNotNow = { dontShowAgain ->
                showClipboardPrompt = false
                pendingClipboardSnippet = ""
                if (dontShowAgain) {
                    onUpdatePreferences(preferences.copy(clipboardPromptDismissed = true))
                } else {
                    clipboardPromptSnoozed = true
                }
            },
        )
    }

    if (showDefaultFolderPicker) {
        DefaultFolderPickerDialog(
            currentDefault = preferences.defaultSaveFolder,
            onSelectFolder = { path ->
                showDefaultFolderPicker = false
                onUpdatePreferences(preferences.copy(defaultSaveFolder = path))
            },
            onResetDefault = {
                showDefaultFolderPicker = false
                onUpdatePreferences(preferences.copy(defaultSaveFolder = ""))
            },
            onDismiss = { showDefaultFolderPicker = false },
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
            onPickDefaultFolder = {
                if (hasStoragePermission) {
                    showDefaultFolderPicker = true
                } else {
                    showNotice("Allow storage access to pick a default folder")
                    requestStoragePermission()
                }
            },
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
            wordCount = propWordCount,
            charCount = propCharCount,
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
                loadUri(
                    uri = pending.uri,
                    name = pending.name,
                    openReadOnly = true,
                    fromHistory = pending.fromHistory,
                    fallbackLocalPath = pending.localPath,
                )
            },
            onEditAnyway = {
                pendingLargeFile = null
                loadUri(
                    uri = pending.uri,
                    name = pending.name,
                    openReadOnly = false,
                    fromHistory = pending.fromHistory,
                    fallbackLocalPath = pending.localPath,
                )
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

@OptIn(ExperimentalFoundationApi::class)
@Composable
private fun DynamicEditorToolbar(
    order: List<ToolbarActionId>,
    enabled: Set<ToolbarActionId>,
    canUndo: Boolean,
    canRedo: Boolean,
    tabMode: TabMode,
    selectMode: Boolean,
    wordWrap: Boolean,
    readOnly: Boolean,
    floating: Boolean = false,
    onSelectTabMode: (TabMode) -> Unit,
    onAction: (ToolbarActionId) -> Unit,
) {
    val visible = order.filter { it in enabled }
    val haptic = LocalHapticFeedback.current
    val density = LocalDensity.current
    var tabMenuOpen by remember { mutableStateOf(false) }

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
                Box(contentAlignment = Alignment.Center) {
                    Box(
                        modifier = Modifier
                            .height(48.dp)
                            .clip(CircleShape)
                            .combinedClickable(
                                enabled = isEnabled,
                                onClick = { onAction(action) },
                                onLongClick = {
                                    haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                                    tabMenuOpen = true
                                },
                            )
                            .padding(horizontal = 12.dp),
                        contentAlignment = Alignment.Center,
                    ) {
                        Text(
                            text = tabMode.shortLabel,
                            fontSize = 13.sp,
                            fontWeight = FontWeight.SemiBold,
                            color = if (isEnabled) {
                                MaterialTheme.colorScheme.primary
                            } else {
                                MaterialTheme.colorScheme.onSurface.copy(alpha = 0.32f)
                            },
                        )
                    }

                    if (tabMenuOpen) {
                        val popupOffsetY = -with(density) { 54.dp.roundToPx() }
                        Popup(
                            alignment = Alignment.BottomCenter,
                            offset = IntOffset(0, popupOffsetY),
                            onDismissRequest = { tabMenuOpen = false },
                            properties = PopupProperties(focusable = true),
                        ) {
                            Surface(
                                shape = RoundedCornerShape(16.dp),
                                color = MaterialTheme.colorScheme.surfaceContainerHigh,
                                shadowElevation = 6.dp,
                            ) {
                                Row(
                                    modifier = Modifier.padding(horizontal = 4.dp, vertical = 2.dp),
                                    verticalAlignment = Alignment.CenterVertically,
                                ) {
                                    TabMode.entries.forEach { mode ->
                                        val isCurrent = mode == tabMode
                                        TextButton(
                                            onClick = {
                                                onSelectTabMode(mode)
                                                tabMenuOpen = false
                                            },
                                            contentPadding = PaddingValues(horizontal = 12.dp, vertical = 4.dp),
                                        ) {
                                            Text(
                                                text = mode.shortLabel,
                                                fontSize = 13.sp,
                                                fontWeight = if (isCurrent) FontWeight.Bold else FontWeight.Normal,
                                                color = if (isCurrent) {
                                                    MaterialTheme.colorScheme.primary
                                                } else {
                                                    MaterialTheme.colorScheme.onSurfaceVariant
                                                },
                                            )
                                        }
                                    }
                                }
                            }
                        }
                    }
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
