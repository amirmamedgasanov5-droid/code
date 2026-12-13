package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import app.sakina.reader.ui.Text

import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.Reminders
import app.sakina.reader.data.CalEvent
import app.sakina.reader.data.HijriCal
import app.sakina.reader.ui.*
import java.time.LocalDate
import java.time.format.TextStyle
import java.time.temporal.ChronoUnit
import java.util.Locale

private val prayers = listOf("Фаджр", "Зухр", "Аср", "Магриб", "Иша")
private val ruMonths = listOf("января", "февраля", "марта", "апреля", "мая", "июня", "июля", "августа", "сентября", "октября", "ноября", "декабря")
private fun kindColor(k: Int): Color = when (k) {
    HijriCal.HOLIDAY -> Color(0xFFE0A526)
    HijriCal.WAJIB -> Color(0xFF2E7D55)
    HijriCal.SUNNA -> Color(0xFF1E9E9A)
    HijriCal.FORBIDDEN -> Color(0xFFD14B4B)
    HijriCal.REMINDER -> Color(0xFF4F6FD8)
    else -> Color(0xFF9AA5A0)
}
private fun key(d: LocalDate) = "%04d%02d%02d".format(d.year, d.monthValue, d.dayOfMonth)
private fun dateRu(d: LocalDate) = "${d.dayOfMonth} ${ruMonths[d.monthValue - 1]} ${d.year}"
private fun dowRu(d: LocalDate) = d.dayOfWeek.getDisplayName(TextStyle.FULL, Locale("ru")).replaceFirstChar { it.uppercase() }

@OptIn(ExperimentalLayoutApi::class)
@Composable
fun CalendarScreen(c: AppContainer, nav: NavController) {
    val ctx = LocalContext.current
    val p = c.prefs
    var adj by remember { mutableIntStateOf(p.intOf("hijri_adj", 0)) }
    var remind by remember { mutableStateOf(p.intOf("cal_remind", 1) == 1) }
    var minor by remember { mutableStateOf(p.intOf("cal_minor", 0) == 1) }
    var showSettings by remember { mutableStateOf(false) }
    val today = remember { LocalDate.now() }
    var selected by remember { mutableStateOf(today) }
    var tick by remember { mutableIntStateOf(0) }
    val start = remember(adj) { HijriCal.hijri(today, adj) }
    var ym by remember(adj) { mutableStateOf(start.y * 12 + (start.m - 1)) }
    val year = ym / 12; val month = ym % 12 + 1
    val len = HijriCal.monthLength(year, month)
    val first = HijriCal.gregorian(year, month, 1, adj)
    val last = HijriCal.gregorian(year, month, len, adj)

    fun prayerMask(d: LocalDate) = p.intOf("pr_${key(d)}", 0)
    fun fastState(d: LocalDate) = p.intOf("fs_${key(d)}", 0)

    val upcoming = remember(adj) { HijriCal.upcoming(today, adj, 12) }
    IosScaffold(
        containerColor = MaterialTheme.colorScheme.background,
        topBar = { TopBar("Календарь", onBack = { nav.popBackStack() }, actions = { IconButton({ showSettings = true }) { Icon(Icons.Rounded.Settings, "Настройки", tint = Color.White) } }) },
    ) { pad ->
        LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
            // ---- month grid ----
            item {
                SCard {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        IconButton({ ym-- }) { Icon(Icons.Rounded.ChevronLeft, "Назад") }
                        Column(Modifier.weight(1f), horizontalAlignment = Alignment.CenterHorizontally) {
                            Text("${HijriCal.months[month - 1]} $year", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold)
                            Text("${ruMonths[first.monthValue - 1].replaceFirstChar { it.uppercase() }} ${first.year} — ${ruMonths[last.monthValue - 1]} ${last.year}", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        IconButton({ ym++ }) { Icon(Icons.Rounded.ChevronRight, "Вперёд") }
                    }
                    Row(Modifier.fillMaxWidth().padding(top = 6.dp)) {
                        listOf("Пн", "Вт", "Ср", "Чт", "Пт", "Сб", "Вс").forEach { Text(it, Modifier.weight(1f), textAlign = TextAlign.Center, style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant) }
                    }
                    val offset = first.dayOfWeek.value - 1
                    val rows = (offset + len + 6) / 7
                    for (r in 0 until rows) Row(Modifier.fillMaxWidth()) {
                        for (col in 0 until 7) {
                            val day = r * 7 + col - offset + 1
                            if (day < 1 || day > len) { Spacer(Modifier.weight(1f).aspectRatio(0.85f)); continue }
                            val g = HijriCal.gregorian(year, month, day, adj)
                            val ev = remember(g, adj) { HijriCal.events(g, adj) }
                            val sel = g == selected
                            val isToday = g == today
                            val kinds = ev.map { it.kind }.filter { it != HijriCal.MINOR }.distinct().take(3)
                            val done = Integer.bitCount(prayerMask(g)) == 5
                            @Suppress("UNUSED_VARIABLE") val t = tick
                            Column(
                                Modifier.weight(1f).aspectRatio(0.85f).padding(2.dp).clip(MaterialTheme.shapes.small)
                                    .background(if (sel) MaterialTheme.colorScheme.primary else if (done) MaterialTheme.colorScheme.primaryContainer else Color.Transparent)
                                    .let { if (isToday && !sel) it.then(Modifier) else it }
                                    .clickable { selected = g },
                                horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.Center,
                            ) {
                                Text("$day", fontWeight = if (isToday) FontWeight.ExtraBold else FontWeight.Medium, color = if (sel) Color.White else if (isToday) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.onSurface)
                                Text("${g.dayOfMonth}", style = MaterialTheme.typography.labelSmall, color = if (sel) Color.White.copy(alpha = 0.8f) else MaterialTheme.colorScheme.onSurfaceVariant)
                                Row(Modifier.height(8.dp).padding(top = 2.dp), horizontalArrangement = Arrangement.spacedBy(2.dp)) {
                                    kinds.forEach { Box(Modifier.size(5.dp).clip(CircleShape).background(if (sel) Color.White else kindColor(it))) }
                                }
                            }
                        }
                    }
                    FlowRow(Modifier.padding(top = 8.dp), horizontalArrangement = Arrangement.spacedBy(12.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                        listOf(HijriCal.HOLIDAY to "праздник", HijriCal.WAJIB to "Рамадан", HijriCal.SUNNA to "желателен пост", HijriCal.FORBIDDEN to "пост запрещён", HijriCal.REMINDER to "напоминание").forEach { (k, n) ->
                            Row(verticalAlignment = Alignment.CenterVertically) { Box(Modifier.size(8.dp).clip(CircleShape).background(kindColor(k))); Text(" $n", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }
                        }
                    }
                }
            }
            // ---- selected day ----
            item {
                val ev = HijriCal.events(selected, adj)
                @Suppress("UNUSED_VARIABLE") val t = tick
                val mask = prayerMask(selected)
                val fs = fastState(selected)
                val noFast = ev.any { it.kind == HijriCal.FORBIDDEN } || ev.any { it.title.startsWith("Ид") }
                SCard {
                    Text(dowRu(selected) + ", " + dateRu(selected), style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                    Text(HijriCal.label(selected, adj), color = MaterialTheme.colorScheme.primary, fontWeight = FontWeight.SemiBold)
                    if (ev.isEmpty()) Text("Особых событий нет.", Modifier.padding(top = 8.dp), color = MaterialTheme.colorScheme.onSurfaceVariant)
                    ev.forEach { e ->
                        Row(Modifier.padding(top = 10.dp)) {
                            Box(Modifier.padding(top = 6.dp).size(10.dp).clip(CircleShape).background(kindColor(e.kind)))
                            Column(Modifier.padding(start = 10.dp)) {
                                Text(e.title, fontWeight = FontWeight.SemiBold)
                                Text(e.note, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                        }
                    }
                    HorizontalDivider(Modifier.padding(vertical = 12.dp))
                    Text("Намазы: ${Integer.bitCount(mask)} из 5", fontWeight = FontWeight.SemiBold)
                    FlowRow(Modifier.padding(top = 6.dp), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        prayers.forEachIndexed { i, n ->
                            val on = mask and (1 shl i) != 0
                            FilterChip(on, { p.putInt("pr_${key(selected)}", mask xor (1 shl i)); tick++ }, { Text(n) },
                                leadingIcon = if (on) ({ Icon(Icons.Rounded.Check, null, Modifier.size(18.dp)) }) else null)
                        }
                    }
                    TextButton({ p.putInt("pr_${key(selected)}", if (mask == 31) 0 else 31); tick++ }) { Text(if (mask == 31) "Снять все" else "Отметить все пять") }
                    Text("Пост", Modifier.padding(top = 4.dp), fontWeight = FontWeight.SemiBold)
                    if (noFast) Text("В этот день пост запрещён.", style = MaterialTheme.typography.bodySmall, color = kindColor(HijriCal.FORBIDDEN))
                    Row(Modifier.padding(top = 6.dp), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        Pill("Не постился", fs == 0) { p.putInt("fs_${key(selected)}", 0); tick++ }
                        Pill("Постился", fs == 1) { p.putInt("fs_${key(selected)}", 1); tick++ }
                        Pill("Пропустил", fs == 2) { p.putInt("fs_${key(selected)}", 2); tick++ }
                    }
                }
            }
            // ---- stats ----
            item {
                @Suppress("UNUSED_VARIABLE") val t = tick
                val upTo = minOf(last, today)
                var pr = 0; var days = 0; var fasts = 0; var perfect = 0
                var d = first
                while (!d.isAfter(upTo)) { pr += Integer.bitCount(prayerMask(d)); days++; if (fastState(d) == 1) fasts++; if (prayerMask(d) == 31) perfect++; d = d.plusDays(1) }
                var streak = 0; var x = if (prayerMask(today) == 31) today else today.minusDays(1)
                while (prayerMask(x) == 31 && streak < 1000) { streak++; x = x.minusDays(1) }
                var missed = 0; var y = today.minusDays(400)
                while (!y.isAfter(today)) { if (fastState(y) == 2) missed++; y = y.plusDays(1) }
                SCard {
                    Text("Итоги месяца", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                    if (days == 0) Text("Месяц ещё не начался.", color = MaterialTheme.colorScheme.onSurfaceVariant) else {
                        Spacer(Modifier.height(6.dp))
                        LinearProgressIndicator(progress = { if (days > 0) pr / (days * 5f) else 0f }, Modifier.fillMaxWidth().height(8.dp).clip(CircleShape))
                        Text("Намазов: $pr из ${days * 5}  ·  дней с пятью: $perfect", Modifier.padding(top = 6.dp))
                        Text("Постов: $fasts", Modifier.padding(top = 2.dp))
                    }
                    Text("Серия пяти намазов подряд: $streak дн.", Modifier.padding(top = 2.dp), color = MaterialTheme.colorScheme.primary, fontWeight = FontWeight.SemiBold)
                    if (missed > 0) Text("Пропущенных постов для каза: $missed", Modifier.padding(top = 2.dp), color = kindColor(HijriCal.FORBIDDEN))
                }
            }
            // ---- upcoming ----
            item { SectionLabel("Ближайшие даты") }
            items(upcoming) { (d, e) ->
                val left = ChronoUnit.DAYS.between(today, d)
                SCard(onClick = { selected = d; ym = HijriCal.hijri(d, adj).let { it.y * 12 + it.m - 1 } }) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Box(Modifier.size(12.dp).clip(CircleShape).background(kindColor(e.kind)))
                        Column(Modifier.padding(start = 12.dp).weight(1f)) {
                            Text(e.title, fontWeight = FontWeight.SemiBold)
                            Text(dateRu(d) + " · " + HijriCal.label(d, adj), style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        Text(if (left == 0L) "сегодня" else if (left == 1L) "завтра" else "через $left дн.", style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.primary)
                    }
                }
            }
            item { Text("Даты по календарю Умм аль-Кура. Начало месяца зависит от видимости луны в вашей местности — при расхождении сдвиньте дату в настройках (⚙).", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }
        }
    }

    if (showSettings) AlertDialog(
        onDismissRequest = { showSettings = false },
        confirmButton = { TextButton({ showSettings = false }) { Text("Готово") } },
        title = { Text("Настройки календаря") },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                Row(verticalAlignment = Alignment.CenterVertically) { Text("Напоминания о постах, белых днях и пятнице", Modifier.weight(1f)); Switch(remind, { remind = it; p.putInt("cal_remind", if (it) 1 else 0); Reminders.scheduleAll(ctx, p) }) }
                Row(verticalAlignment = Alignment.CenterVertically) { Text("Напоминать про понедельник и четверг", Modifier.weight(1f)); Switch(minor, { minor = it; p.putInt("cal_minor", if (it) 1 else 0) }) }
                Text("Поправка даты хиджры (по вашей луне)", fontWeight = FontWeight.SemiBold)
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    listOf(-1 to "−1 день", 0 to "Как в календаре", 1 to "+1 день").forEach { (v, n) -> Pill(n, adj == v) { adj = v; p.putInt("hijri_adj", v) } }
                }
                Text("Уведомления приходят в 18:00 накануне («Завтра: белый день») и в 8:00 в сам день.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
        },
    )
}
