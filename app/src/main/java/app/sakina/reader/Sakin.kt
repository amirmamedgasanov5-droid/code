package app.sakina.reader

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews
import app.sakina.reader.data.Prefs
import java.util.Calendar
import kotlin.random.Random

/** "Сакин" — the smiling mascot that nudges you to read at least one ayah. */
object Sakin {
    fun readToday(p: Prefs) = p.secondsOn(0) >= 60

    private val calm = listOf(
        "Привет! Прочитайте хотя бы один аят — это всего минута.",
        "Один аят сегодня — и день уже не зря.",
        "Сакин ждёт вас! Откройте Коран хотя бы на один аят.",
        "Пара минут с Кораном успокоят сердце.",
        "Не забудьте про свой аят сегодня.",
        "Начните с малого: один аят, одна мысль, одно доброе дело.",
    )
    private val pushy = listOf(
        "Неужели вы забыли? Прочитайте хотя бы один аят.",
        "Сакин грустит… Всего один аят — и он снова улыбнётся.",
        "День почти закончился. Один аят — и серия не прервётся!",
        "Я не обижаюсь… ну, почти. Прочитайте хотя бы один аят.",
        "Ещё не поздно! Один аят перед сном лучше, чем ни одного.",
    )
    private val praise = listOf(
        "Отлично! Сегодня вы уже читали.",
        "Так держать! Сакин гордится вами.",
        "Ма ша Аллах! Ещё аят — ещё свет в сердце.",
        "Вы молодец! Завтра я снова вас позову.",
    )

    fun isEvening(): Boolean = Calendar.getInstance().get(Calendar.HOUR_OF_DAY) >= 18

    fun message(p: Prefs, rnd: Random = Random(System.currentTimeMillis() / (30 * 60 * 1000L))): String {
        val n = p.streak()
        if (readToday(p)) return praise.random(rnd) + if (n > 1) " Серия: $n дн." else ""
        val base = (if (isEvening()) pushy else calm).random(rnd)
        return if (n >= 2 && isEvening() && rnd.nextInt(3) == 0) "Ваша серия в $n дн. под угрозой! Один аят её спасёт." else base
    }

    fun face(p: Prefs): Int = if (!readToday(p) && isEvening()) R.drawable.sakin_sad else R.drawable.sakin_happy
}

class SakinWidget : AppWidgetProvider() {
    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) = render(context, manager, ids)

    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action == ACTION_NEXT) { next = SakinMoments.pick((context.applicationContext as SakinaApp).container.prefs, avoid = next); refresh(context) }
        else super.onReceive(context, intent)
    }

    private fun render(context: Context, manager: AppWidgetManager, ids: IntArray) {
        runCatching { renderUnsafe(context, manager, ids) }
    }

    private fun renderUnsafe(context: Context, manager: AppWidgetManager, ids: IntArray) {
        val p = (context.applicationContext as SakinaApp).container.prefs
        val m = next ?: SakinMoments.pick(p).also { next = it }
        val views = RemoteViews(context.packageName, R.layout.widget_sakin)
        val frames = runCatching { SakinArt.frames(context, m, 280, 6) }.getOrNull()
        val slots = intArrayOf(R.id.f0, R.id.f1, R.id.f2, R.id.f3, R.id.f4, R.id.f5)
        frames?.forEachIndexed { i, b -> views.setImageViewBitmap(slots[i], b) }
        views.setTextViewText(R.id.bubble, SakinMoments.text(m, p))
        val n = p.streak()
        views.setTextViewText(R.id.streak, if (n > 0) "Серия: $n дн.  ·  нажмите на Сакина" else "Начните серию сегодня")
        val open = PendingIntent.getActivity(context, 21, Intent(context, MainActivity::class.java), PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT)
        views.setOnClickPendingIntent(R.id.bubble, open)
        views.setOnClickPendingIntent(R.id.streak, open)
        val nextI = PendingIntent.getBroadcast(context, 22, Intent(context, SakinWidget::class.java).setAction(ACTION_NEXT), PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT)
        views.setOnClickPendingIntent(R.id.flipper, nextI)
        ids.forEach { runCatching { manager.updateAppWidget(it, views) } }
    }

    companion object {
        const val ACTION_NEXT = "app.sakina.reader.SAKIN_NEXT"
        @Volatile private var next: Moment? = null
        fun refresh(context: Context) {
            val m = AppWidgetManager.getInstance(context)
            val ids = m.getAppWidgetIds(ComponentName(context, SakinWidget::class.java))
            if (ids.isNotEmpty()) SakinWidget().render(context, m, ids)
        }
    }
}
