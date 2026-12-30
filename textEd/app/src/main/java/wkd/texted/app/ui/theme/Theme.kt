package wkd.texted.app.ui.theme

import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color

enum class ThemeMode(val label: String) {
    SYSTEM("System"),
    LIGHT("Light"),
    DARK("Dark"),
}

// Forest Sage (#2E5D4B) light palette with subtle green tint.
private val ForestSageLightColors = lightColorScheme(
    primary = Color(0xFF2E5D4B),
    onPrimary = Color(0xFFFFFFFF),
    primaryContainer = Color(0xFFC2ECD8),
    onPrimaryContainer = Color(0xFF052117),
    secondaryContainer = Color(0xFFD5E6DD),
    onSecondaryContainer = Color(0xFF102019),
    tertiaryContainer = Color(0xFFD4E5ED),
    onTertiaryContainer = Color(0xFF0A1F28),
    background = Color(0xFFF6FAF7),
    onBackground = Color(0xFF171D1A),
    surface = Color(0xFFF6FAF7),
    onSurface = Color(0xFF171D1A),
    surfaceVariant = Color(0xFFE9EFEB),
    onSurfaceVariant = Color(0xFF404944),
    surfaceContainerLowest = Color(0xFFFFFFFF),
    surfaceContainerLow = Color(0xFFF0F5F2),
    surfaceContainer = Color(0xFFE9EFEB),
    surfaceContainerHigh = Color(0xFFE3E9E5),
    surfaceContainerHighest = Color(0xFFDDE4DF),
    outline = Color(0xFF707973),
    outlineVariant = Color(0xFFBFC9C3),
)

// Forest Sage dark palette retaining the muted green tinge.
private val ForestSageDarkColors = darkColorScheme(
    primary = Color(0xFF97D3B8),
    onPrimary = Color(0xFF003828),
    primaryContainer = Color(0xFF1A4C39),
    onPrimaryContainer = Color(0xFFC2ECD8),
    secondaryContainer = Color(0xFF344C42),
    onSecondaryContainer = Color(0xFFD5E6DD),
    tertiaryContainer = Color(0xFF2C4854),
    onTertiaryContainer = Color(0xFFD4E5ED),
    background = Color(0xFF101412),
    onBackground = Color(0xFFE0E4E1),
    surface = Color(0xFF101412),
    onSurface = Color(0xFFE0E4E1),
    surfaceVariant = Color(0xFF1B211E),
    onSurfaceVariant = Color(0xFFBFC9C3),
    surfaceContainerLowest = Color(0xFF0A0E0C),
    surfaceContainerLow = Color(0xFF171D1A),
    surfaceContainer = Color(0xFF1B211E),
    surfaceContainerHigh = Color(0xFF252B28),
    surfaceContainerHighest = Color(0xFF303633),
    outline = Color(0xFF89938D),
    outlineVariant = Color(0xFF404944),
)

// Pure black OLED palette: crisp monochrome with zero green tint.
private val PureBlackMonoColors = darkColorScheme(
    primary = Color(0xFFE4E4E7),
    onPrimary = Color(0xFF09090B),
    primaryContainer = Color(0xFF27272A),
    onPrimaryContainer = Color(0xFFF4F4F5),
    secondaryContainer = Color(0xFF1F1F23),
    onSecondaryContainer = Color(0xFFE4E4E7),
    tertiaryContainer = Color(0xFF27272A),
    onTertiaryContainer = Color(0xFFE4E4E7),
    background = Color(0xFF000000),
    onBackground = Color(0xFFE4E4E7),
    surface = Color(0xFF000000),
    onSurface = Color(0xFFE4E4E7),
    surfaceVariant = Color(0xFF121214),
    onSurfaceVariant = Color(0xFFA1A1AA),
    surfaceContainerLowest = Color(0xFF000000),
    surfaceContainerLow = Color(0xFF09090B),
    surfaceContainer = Color(0xFF121214),
    surfaceContainerHigh = Color(0xFF1A1A1E),
    surfaceContainerHighest = Color(0xFF242429),
    outline = Color(0xFF71717A),
    outlineVariant = Color(0xFF2A2A2F),
)

@Composable
fun TextEdTheme(
    themeMode: ThemeMode = ThemeMode.SYSTEM,
    pureBlack: Boolean = false,
    content: @Composable () -> Unit,
) {
    val isDark = when (themeMode) {
        ThemeMode.SYSTEM -> isSystemInDarkTheme()
        ThemeMode.LIGHT -> false
        ThemeMode.DARK -> true
    }

    val colorScheme = when {
        isDark && pureBlack -> PureBlackMonoColors
        isDark -> ForestSageDarkColors
        else -> ForestSageLightColors
    }

    MaterialTheme(
        colorScheme = colorScheme,
        content = content,
    )
}
