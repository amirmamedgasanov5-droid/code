package app.nurayat.quran.ui

import android.widget.Toast
import androidx.compose.foundation.layout.padding
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.outlined.BookmarkBorder
import androidx.compose.material.icons.outlined.Home
import androidx.compose.material.icons.outlined.MenuBook
import androidx.compose.material.icons.outlined.Search
import androidx.compose.material.icons.outlined.Settings
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.NavigationBarItem
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.unit.dp
import androidx.compose.ui.platform.LocalContext
import androidx.navigation.NavGraph.Companion.findStartDestination
import androidx.navigation.NavType
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.currentBackStackEntryAsState
import androidx.navigation.compose.rememberNavController
import androidx.navigation.navArgument
import app.nurayat.quran.audio.AyahPlayer
import app.nurayat.quran.data.Settings

private class Tab(val route: String, val title: String, val icon: ImageVector)

private val TABS = listOf(
    Tab("home", "Главная", Icons.Outlined.Home),
    Tab("quran", "Коран", Icons.Outlined.MenuBook),
    Tab("search", "Поиск", Icons.Outlined.Search),
    Tab("bookmarks", "Закладки", Icons.Outlined.BookmarkBorder),
    Tab("settings", "Ещё", Icons.Outlined.Settings),
)

@Composable
fun NurAyatRoot() {
    val ctx = LocalContext.current
    val settings = remember { Settings(ctx.applicationContext) }
    val player = remember { AyahPlayer() }
    DisposableEffect(Unit) { onDispose { player.stop() } }
    LaunchedEffect(player.failed) {
        if (player.failed) {
            Toast.makeText(ctx, "Не удалось загрузить аудио. Проверьте интернет.", Toast.LENGTH_SHORT).show()
            player.failed = false
        }
    }

    NurAyatTheme(settings.theme) {
        val nav = rememberNavController()
        val entry by nav.currentBackStackEntryAsState()
        val route = entry?.destination?.route
        val openAyah: (Int) -> Unit = { index -> nav.navigate("reader/$index") }

        Scaffold(
            containerColor = MaterialTheme.colorScheme.background,
            bottomBar = {
                if (route in TABS.map { it.route }) {
                    NavigationBar(containerColor = MaterialTheme.colorScheme.surface, tonalElevation = 0.dp) {
                        TABS.forEach { t ->
                            NavigationBarItem(
                                selected = route == t.route,
                                onClick = {
                                    nav.navigate(t.route) {
                                        popUpTo(nav.graph.findStartDestination().id) { saveState = true }
                                        launchSingleTop = true; restoreState = true
                                    }
                                },
                                icon = { Icon(t.icon, contentDescription = t.title) },
                                label = { Text(t.title) },
                            )
                        }
                    }
                }
            },
        ) { pad ->
            NavHost(nav, startDestination = "home", modifier = Modifier.padding(pad)) {
                composable("home") { HomeScreen(settings, openAyah, onTab = { nav.navigate(it) }) }
                composable("quran") { QuranScreen(openAyah) }
                composable("search") { SearchScreen(openAyah) }
                composable("bookmarks") { BookmarksScreen(settings, openAyah) }
                composable("settings") { SettingsScreen(settings, onLicenses = { nav.navigate("licenses") }) }
                composable("licenses") { LicensesScreen(onBack = { nav.popBackStack() }) }
                composable("reader/{index}", listOf(navArgument("index") { type = NavType.IntType })) {
                    ReaderScreen(it.arguments!!.getInt("index"), settings, player, onBack = { nav.popBackStack() },
                        onOpen = { i -> nav.navigate("reader/$i") { popUpTo("reader/{index}") { inclusive = true } } })
                }
            }
        }
    }
}
