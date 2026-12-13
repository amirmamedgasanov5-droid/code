package app.sakina.reader.data

import java.time.DayOfWeek
import java.time.LocalDate
import java.time.chrono.HijrahDate
import java.time.temporal.ChronoField

data class CalEvent(val title: String, val note: String, val kind: Int)

/** Hijri dates (Umm al-Qura, with a user shift of ±1 day for local moon sighting) and the sunnah calendar. */
object HijriCal {
    const val HOLIDAY = 0
    const val WAJIB = 1
    const val SUNNA = 2
    const val FORBIDDEN = 3
    const val REMINDER = 4
    const val MINOR = 5

    val months = listOf("Мухаррам", "Сафар", "Раби аль-авваль", "Раби ас-сани", "Джумада аль-уля", "Джумада ас-сания", "Раджаб", "Шаабан", "Рамадан", "Шавваль", "Зуль-када", "Зуль-хиджа")

    data class H(val y: Int, val m: Int, val d: Int)

    fun hijri(g: LocalDate, adj: Int): H {
        val h = HijrahDate.from(g.plusDays(adj.toLong()))
        return H(h.get(ChronoField.YEAR), h.get(ChronoField.MONTH_OF_YEAR), h.get(ChronoField.DAY_OF_MONTH))
    }

    fun monthLength(y: Int, m: Int): Int = HijrahDate.of(y, m, 1).lengthOfMonth()

    fun gregorian(y: Int, m: Int, d: Int, adj: Int): LocalDate = LocalDate.from(HijrahDate.of(y, m, d)).minusDays(adj.toLong())

    fun label(g: LocalDate, adj: Int): String = hijri(g, adj).let { "${it.d} ${months[it.m - 1]} ${it.y}" }

    fun events(g: LocalDate, adj: Int): List<CalEvent> {
        val h = try { hijri(g, adj) } catch (_: Throwable) { return emptyList() }
        val out = ArrayList<CalEvent>()
        val m = h.m; val d = h.d
        var noFast = false
        when (m) {
            1 -> {
                if (d == 1) out += CalEvent("Новый год по хиджре", "Начало Мухаррама — одного из запретных месяцев. Лучший пост после Рамадана — в месяц Мухаррам.", HOLIDAY)
                if (d == 9) out += CalEvent("Тасу‘а — 9 Мухаррама", "Желательно поститься вместе с Ашурой.", SUNNA)
                if (d == 10) out += CalEvent("Ашура — 10 Мухаррама", "Пост в этот день искупает грехи прошедшего года (Муслим).", SUNNA)
            }
            8 -> if (d == 1) out += CalEvent("Начало Шаабана", "Пророк ﷺ постился в Шаабане больше, чем в любом другом месяце, кроме Рамадана.", REMINDER)
            9 -> {
                out += CalEvent("Рамадан, день $d", "Обязательный пост. Намерение — с ночи.", WAJIB)
                if (d == 1) out += CalEvent("Начало Рамадана", "Месяц поста, Корана и ночных молитв.", HOLIDAY)
                if (d >= 21 && d % 2 == 1) out += CalEvent("Ночь № $d: ищите Ночь могущества", "Ночь могущества — в нечётные ночи последней декады Рамадана.", REMINDER)
                if (d == 21) out += CalEvent("Последняя декада Рамадана", "Время и‘тикафа, мольб и щедрости.", REMINDER)
            }
            10 -> {
                if (d == 1) { out += CalEvent("Ид аль-Фитр", "Праздник разговения. Пост в этот день запрещён.", HOLIDAY); noFast = true }
                else out += CalEvent("Шавваль: шесть дней поста", "Кто постился в Рамадан и добавил шесть дней шавваля, тот словно постился весь год (Муслим).", SUNNA)
            }
            12 -> {
                if (d in 1..8) out += CalEvent("Первые дни Зуль-хиджи", "Лучшие дни года для благих дел. Желательно поститься.", SUNNA)
                if (d == 9) out += CalEvent("День Арафа", "Пост в этот день искупает грехи двух лет (для тех, кто не совершает хадж).", SUNNA)
                if (d == 10) { out += CalEvent("Ид аль-Адха", "Праздник жертвоприношения. Пост запрещён.", HOLIDAY); noFast = true }
                if (d in 11..13) { out += CalEvent("День ташрика", "Дни еды, питья и поминания Аллаха. Пост запрещён.", FORBIDDEN); noFast = true }
            }
        }
        if (d == 1 && m in listOf(1, 7, 11, 12)) out += CalEvent("Запретный месяц: ${months[m - 1]}", "Один из четырёх запретных месяцев: грехи в них особенно тяжки, а благие дела ценнее.", REMINDER)
        if (d in 13..15 && m != 9 && !noFast) out += CalEvent("Белый день ($d ${months[m - 1]})", "Пост в 13, 14 и 15 числа каждого месяца — как пост всего года.", SUNNA)
        if (g.dayOfWeek == DayOfWeek.FRIDAY) out += CalEvent("Пятница", "Сура аль-Кахф, больше салаватов Пророку ﷺ, гусль и благоухание, пятничная молитва.", REMINDER)
        if (m != 9 && !noFast) {
            if (g.dayOfWeek == DayOfWeek.MONDAY) out += CalEvent("Понедельник", "Желательно поститься: в этот день родился и получил откровение Пророк ﷺ.", MINOR)
            if (g.dayOfWeek == DayOfWeek.THURSDAY) out += CalEvent("Четверг", "Желательно поститься: в понедельник и четверг деяния предстают перед Аллахом.", MINOR)
        }
        return out
    }

    /** Notable events for the list of upcoming dates (no weekly Monday/Thursday/Friday). */
    fun upcoming(from: LocalDate, adj: Int, limit: Int): List<Pair<LocalDate, CalEvent>> {
        val out = ArrayList<Pair<LocalDate, CalEvent>>()
        var d = from
        var n = 0
        while (out.size < limit && n < 420) {
            events(d, adj).filter { it.kind != MINOR && it.title != "Пятница" && !it.title.startsWith("Рамадан, день") && !it.title.startsWith("Шавваль") && !it.title.startsWith("Первые дни") && !it.title.startsWith("Ночь №") }.forEach { out += d to it }
            d = d.plusDays(1); n++
        }
        return out
    }
}
