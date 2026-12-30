package wkd.texted.app.ui.theme

import android.os.Build
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.material3.ColorScheme
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.dynamicDarkColorScheme
import androidx.compose.material3.dynamicLightColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext

enum class ThemeMode(val label: String) {
    SYSTEM("System"),
    LIGHT("Light"),
    DARK("Dark"),
}

enum class AppPalette(val label: String) {
    DEFAULT("Default"),
    PAPER("Paper"),
    SEPIA("Sepia"),
    SLATE("Slate"),
}

// Forest Sage (#2E5D4B) default fallback palette when dynamic wallpaper colors are unavailable.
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

private fun applyPalette(base: ColorScheme, palette: AppPalette, isDark: Boolean): ColorScheme =
    when (palette) {
        AppPalette.DEFAULT -> base
        AppPalette.PAPER -> if (isDark) {
            base.copy(
                background = Color(0xFF161513),
                surface = Color(0xFF161513),
                surfaceContainerLowest = Color(0xFF12110F),
                surfaceContainerLow = Color(0xFF1C1B18),
                surfaceContainer = Color(0xFF22201D),
                surfaceContainerHigh = Color(0xFF2B2925),
            )
        } else {
            base.copy(
                background = Color(0xFFFCFCFA),
                surface = Color(0xFFFCFCFA),
                surfaceContainerLowest = Color(0xFFFFFFFF),
                surfaceContainerLow = Color(0xFFF6F6F2),
                surfaceContainer = Color(0xFFEFEFE9),
                surfaceContainerHigh = Color(0xFFE9E9E2),
            )
        }
        AppPalette.SEPIA -> if (isDark) {
            base.copy(
                primary = Color(0xFFE3BE8A),
                onPrimary = Color(0xFF3F2809),
                primaryContainer = Color(0xFF5F4018),
                onPrimaryContainer = Color(0xFFF6E1C3),
                background = Color(0xFF1A150F),
                surface = Color(0xFF1A150F),
                surfaceContainerLowest = Color(0xFF15100B),
                surfaceContainerLow = Color(0xFF221B13),
                surfaceContainer = Color(0xFF282017),
                surfaceContainerHigh = Color(0xFF32291E),
                onSurface = Color(0xFFEFE5D6),
            )
        } else {
            base.copy(
                primary = Color(0xFF7B5524),
                onPrimary = Color(0xFFFFFFFF),
                primaryContainer = Color(0xFFF0DBC0),
                onPrimaryContainer = Color(0xFF2D1C07),
                background = Color(0xFFF6EFE2),
                surface = Color(0xFFF6EFE2),
                surfaceContainerLowest = Color(0xFFFAF4E9),
                surfaceContainerLow = Color(0xFFEFE6D6),
                surfaceContainer = Color(0xFFE8DECB),
                surfaceContainerHigh = Color(0xFFE1D6C1),
                onSurface = Color(0xFF33291F),
            )
        }
        AppPalette.SLATE -> if (isDark) {
            base.copy(
                primary = Color(0xFF9FC7F0),
                onPrimary = Color(0xFF082B4B),
                primaryContainer = Color(0xFF1D4264),
                onPrimaryContainer = Color(0xFFD4E6F9),
                background = Color(0xFF12161C),
                surface = Color(0xFF12161C),
                surfaceContainerLowest = Color(0xFF10141A),
                surfaceContainerLow = Color(0xFF161B22),
                surfaceContainer = Color(0xFF1B222B),
                surfaceContainerHigh = Color(0xFF232C37),
                onSurface = Color(0xFFE6EDF3),
            )
        } else {
            base.copy(
                primary = Color(0xFF36587B),
                onPrimary = Color(0xFFFFFFFF),
                primaryContainer = Color(0xFFD3E4F6),
                onPrimaryContainer = Color(0xFF091F35),
                background = Color(0xFFF1F5F9),
                surface = Color(0xFFF1F5F9),
                surfaceContainerLowest = Color(0xFFF8FAFC),
                surfaceContainerLow = Color(0xFFE9EFF5),
                surfaceContainer = Color(0xFFE2E9F0),
                surfaceContainerHigh = Color(0xFFDAE2EB),
                onSurface = Color(0xFF18222C),
            )
        }
    }

@Composable
fun TextEdTheme(
    themeMode: ThemeMode = ThemeMode.SYSTEM,
    pureBlack: Boolean = false,
    palette: AppPalette = AppPalette.DEFAULT,
    content: @Composable () -> Unit,
) {
    val isDark = when (themeMode) {
        ThemeMode.SYSTEM -> isSystemInDarkTheme()
        ThemeMode.LIGHT -> false
        ThemeMode.DARK -> true
    }

    val context = LocalContext.current
    val baseScheme = when {
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.S -> {
            if (isDark) dynamicDarkColorScheme(context) else dynamicLightColorScheme(context)
        }
        isDark -> ForestSageDarkColors
        else -> ForestSageLightColors
    }

    val paletteScheme = applyPalette(baseScheme, palette, isDark)
    val finalScheme = if (isDark && pureBlack) {
        paletteScheme.copy(
            background = Color.Black,
            surface = Color.Black,
            surfaceContainerLowest = Color.Black,
            surfaceContainerLow = Color(0xFF08080A),
            surfaceContainer = Color(0xFF0F0F13),
            surfaceContainerHigh = Color(0xFF16161B),
            surfaceContainerHighest = Color(0xFF1F1F26),
        )
    } else {
        paletteScheme
    }

    MaterialTheme(
        colorScheme = finalScheme,
        content = content,
    )
}
