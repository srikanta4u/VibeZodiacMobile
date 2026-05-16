package com.vibezodiac.app

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import com.vibezodiac.app.ui.screens.HomeScreen
import com.vibezodiac.app.ui.screens.HoroscopeDetailScreen
import com.vibezodiac.app.ui.theme.VibeZodiacTheme

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent {
            VibeZodiacTheme {
                Surface(
                    modifier = Modifier.fillMaxSize(),
                    color = MaterialTheme.colorScheme.background
                ) {
                    VibeZodiacApp()
                }
            }
        }
    }
}

@Composable
fun VibeZodiacApp() {
    var selectedSign by remember { mutableStateOf<String?>(null) }

    if (selectedSign == null) {
        HomeScreen(
            onSignClick = { signId ->
                selectedSign = signId
            }
        )
    } else {
        HoroscopeDetailScreen(
            signId = selectedSign!!,
            onBackClick = {
                selectedSign = null
            }
        )
    }
}