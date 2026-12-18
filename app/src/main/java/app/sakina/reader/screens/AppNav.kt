package app.sakina.reader.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.navigation.NavType
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import androidx.navigation.navArgument
import app.sakina.reader.AppContainer

@Composable
fun AppNav(c: AppContainer) {
    val nav = rememberNavController()
    DisposableEffect(nav) {
        val l = androidx.navigation.NavController.OnDestinationChangedListener { _, d, a -> runCatching { app.sakina.reader.data.Analytics.track(d.route, a) } }
        nav.addOnDestinationChangedListener(l)
        onDispose { nav.removeOnDestinationChangedListener(l) }
    }
    Cards.nav = nav
    val int = { n: String -> navArgument(n) { type = NavType.IntType } }
    val reduced = app.sakina.reader.ui.rememberReducedMotion()
    val none = androidx.compose.animation.EnterTransition.None
    val noneX = androidx.compose.animation.ExitTransition.None
    val ms = 400
    androidx.compose.foundation.layout.Box(androidx.compose.ui.Modifier.fillMaxSize().background(androidx.compose.material3.MaterialTheme.colorScheme.background)) {
    NavHost(nav, startDestination = "home",
        enterTransition = { if (reduced) none else androidx.compose.animation.slideInHorizontally(iosSpec()) { it } },
        exitTransition = { if (reduced) noneX else androidx.compose.animation.slideOutHorizontally(iosSpec()) { -it / 3 } + androidx.compose.animation.fadeOut(androidx.compose.animation.core.tween(ms), targetAlpha = 0.55f) },
        popEnterTransition = { if (reduced) none else androidx.compose.animation.slideInHorizontally(iosSpec()) { -it / 3 } + androidx.compose.animation.fadeIn(androidx.compose.animation.core.tween(ms), initialAlpha = 0.55f) },
        popExitTransition = { if (reduced) noneX else androidx.compose.animation.slideOutHorizontally(iosSpec()) { it } },
    ) {
        composable("home") { HomeScreen(c, nav) }
        composable("reader/{sura}/{aya}", listOf(int("sura"), int("aya"))) {
            ReaderScreen(c, nav, it.arguments!!.getInt("sura"), it.arguments!!.getInt("aya"))
        }
        composable("mushaf/{page}", listOf(int("page"))) { MushafScreen(c, nav, it.arguments!!.getInt("page")) }
        composable("immersive/{sura}/{aya}", listOf(int("sura"), int("aya"))) {
            ImmersiveScreen(c, nav, it.arguments!!.getInt("sura"), it.arguments!!.getInt("aya"))
        }
        composable("search") { SearchScreen(c, nav) }
        composable("bookmarks") { BookmarksScreen(c, nav) }
        composable("import") { ImportScreen(c, nav) }
        composable("admin") { AdminConsoleScreen(c, nav) }
        composable("adminCode") { BroadcastAdminScreen(c, nav) }
        composable("tasks") { TasksScreen(c, nav) }
        composable("settings") { SettingsScreen(c, nav) }
        composable("azkar/{chapter}", listOf(int("chapter"))) {
            val ch = it.arguments!!.getInt("chapter")
            // «Утром и вечером» больше не показывается одной главой: открывается утренний или вечерний список по времени суток
            if (ch == 27) DailyAzkarScreen(c, nav, app.sakina.reader.data.Content.isEveningNow()) else AzkarScreen(c, nav, ch)
        }
        composable("azkarMore") { MoreDuasScreen(c, nav) }
        composable("azkarMine") { MyDuasScreen(c, nav) }
        composable("names") { NamesScreen(nav) }
        composable("name/{i}", listOf(int("i"))) { NameScreen(c, nav, it.arguments!!.getInt("i")) }
        composable("daily/{e}", listOf(int("e"))) { DailyAzkarScreen(c, nav, it.arguments!!.getInt("e") == 1) }
        composable("card") { CardEditorScreen(c, nav) }
        composable("wisdom") { WisdomScreen(c, nav) }
        composable("guide") { GuideScreen(c, nav) }
        composable("prophet/{i}", listOf(int("i"))) { ProphetScreen(c, nav, it.arguments!!.getInt("i")) }
        composable("alphabet") { AlphabetScreen(nav) }
        composable("people") { PeopleScreen(c, nav) }
        composable("permissions") { PermissionsScreen(c, nav) }
        composable("understand") { UnderstandListScreen(c, nav) }
        composable("understand/roots") { UnderstandRootsScreen(c, nav) }
        composable("understand/tracker") { UnderstandTrackerScreen(c, nav) }
        composable("understand/{n}", listOf(navArgument("n") { type = NavType.IntType })) { UnderstandLessonScreen(c, nav, it.arguments!!.getInt("n")) }
        composable("salah") { SalahGuideScreen(c, nav) }
        composable("tasbih") { TasbihScreen(nav) }
        composable("salah/audio") { SalahAudioScreen(c, nav) }
        composable("salah/steps") { SalahStepsScreen(c, nav) }
        composable("salah/readings") { SalahReadingsScreen(c, nav) }
        composable("salah/mf") { SalahMenWomenScreen(c, nav) }
        composable("salah/{id}", listOf(navArgument("id") { type = NavType.StringType })) { SalahPrayerScreen(c, nav, it.arguments!!.getString("id")!!) }
        composable("mentor") { MentorListScreen(c, nav) }
        composable("mentor/{sura}", listOf(int("sura"))) { MentorScreen(c, nav, it.arguments!!.getInt("sura")) }
        composable("teacher") { TeacherScreen(c, nav) }
        composable("teacher/{id}", listOf(navArgument("id") { type = NavType.StringType })) { LessonScreen(c, nav, "teacher", teacherAll, it.arguments!!.getString("id")!!) }
        composable("grammar") { GrammarScreen(c, nav) }
        composable("grammar/{id}", listOf(navArgument("id") { type = NavType.StringType })) { LessonScreen(c, nav, "grammar", grammarAll, it.arguments!!.getString("id")!!) }
        composable("quiz") { QuizScreen(c, nav) }
        composable("hadiths") { HadithListScreen(nav) }
        composable("hadith/{i}", listOf(int("i"))) { HadithScreen(nav, it.arguments!!.getInt("i")) }
        composable("hbooks") { HadithBooksScreen(nav) }
        composable("hbook/{id}", listOf(navArgument("id") { type = NavType.StringType })) { HadithBookScreen(nav, it.arguments!!.getString("id")!!) }
        composable("hchap/{id}/{ch}", listOf(navArgument("id") { type = NavType.StringType }, int("ch"))) { HadithChapterScreen(nav, it.arguments!!.getString("id")!!, it.arguments!!.getInt("ch")) }
        composable("hadithOne/{id}/{n}", listOf(navArgument("id") { type = NavType.StringType }, int("n"))) { HadithOneScreen(nav, it.arguments!!.getString("id")!!, it.arguments!!.getInt("n")) }
        composable("calendar") { CalendarScreen(c, nav) }
        composable("library") { LibraryScreen(c, nav) }
        composable("libbook/{id}", listOf(navArgument("id") { type = NavType.StringType })) { LibBookScreen(c, nav, it.arguments!!.getString("id")!!) }
        composable("pdf/{id}", listOf(navArgument("id") { type = NavType.StringType })) { PdfReaderScreen(c, nav, it.arguments!!.getString("id")!!) }
        composable("sayings") { SayingsScreen(c, nav) }
        composable("cosmos") { UniverseScreen(c, nav) }
        composable("cosmos3d") { Solar3DScreen(nav) }
        composable("cosmos3d/{k}") { Space3DScreen(nav, it.arguments?.getString("k") ?: "earth") }
        composable("favorites") { FavoritesScreen(c, nav) }
        composable("saying/{i}", listOf(int("i"))) { SayingScreen(c, nav, it.arguments!!.getInt("i")) }
        composable("ramadan") { RamadanScreen(nav) }
        composable("selections") { SelectionsScreen(c, nav) }
        composable("books") { BooksScreen(nav) }
        composable("book/{id}", listOf(navArgument("id") { type = NavType.StringType })) {
            BookScreen(nav, it.arguments!!.getString("id")!!)
        }
        composable("bookRead/{id}/{ch}", listOf(navArgument("id") { type = NavType.StringType }, int("ch"))) {
            BookReadScreen(c, nav, it.arguments!!.getString("id")!!, it.arguments!!.getInt("ch"))
        }
    }
    }
}

private fun <T> iosSpec() = androidx.compose.animation.core.tween<T>(400, easing = androidx.compose.animation.core.CubicBezierEasing(0.32f, 0.72f, 0f, 1f))
