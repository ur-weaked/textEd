package wkd.texted.app

import android.net.Uri
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import wkd.texted.app.data.PreferencesStore
import wkd.texted.app.ui.EditorApp
import wkd.texted.app.ui.theme.TextEdTheme

class MainActivity : ComponentActivity() {
    private var incomingUri by mutableStateOf<Uri?>(null)

    override fun onCreate(savedInstanceState: Bundle?) {
        enableEdgeToEdge()
        super.onCreate(savedInstanceState)
        incomingUri = intent?.data

        val store = PreferencesStore(applicationContext)
        setContent {
            var prefs by mutableStateOf(store.load())
            TextEdTheme(
                themeMode = prefs.themeMode,
                pureBlack = prefs.pureBlack,
                palette = prefs.palette,
            ) {
                EditorApp(
                    preferences = prefs,
                    onUpdatePreferences = { updated ->
                        prefs = updated
                        store.save(updated)
                    },
                    store = store,
                    incomingUri = incomingUri,
                    onConsumeIncomingUri = { incomingUri = null },
                )
            }
        }
    }

    override fun onNewIntent(intent: android.content.Intent) {
        super.onNewIntent(intent)
        incomingUri = intent.data
    }
}
