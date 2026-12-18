package app.sakina.reader.learn

import kotlin.random.Random

/** One step of a lesson. */
sealed class Step {
    /** Introduces the new items before the questions start. */
    class Intro(val items: List<Item>, val tip: String?) : Step()

    /** Pick one option. [promptAr] is shown big; [speak] plays a voice; [arabicOptions] shows the options in Arabic script. */
    class Choice(val title: String, val promptAr: String?, val promptText: String?, val speak: String?, val options: List<String>, val answer: Int, val arabicOptions: Boolean, val item: Item?, val explain: String? = null) : Step()

    /** Match Arabic tiles with their meanings. */
    class Match(val pairs: List<Pair<String, String>>, val items: List<Item>) : Step()

    /** Fruit-Ninja-style: slice the flying [targets] (named by [labels]), avoid the [decoys]. */
    class Ninja(val targets: List<Item>, val decoys: List<Item>, val labels: Map<String, String>) : Step()

    /** Arrange word tiles into the right order. [prompt] is the English meaning, [target] the correct word list. */
    class Build(val title: String, val prompt: String, val translit: String, val target: List<String>, val bank: List<String>, val arabicBank: Boolean, val item: Item?) : Step()
}

object Exercises {
    private fun <T> List<T>.pick(n: Int, rnd: Random) = shuffled(rnd).take(n)

    private fun optionsFor(correct: Item, pool: List<Item>, rnd: Random, text: (Item) -> String): Pair<List<String>, Int> {
        val right = text(correct)
        val wrong = pool.filter { it.key != correct.key }.map(text).distinct().filter { it != right }.pick(3, rnd)
        val all = (wrong + right).shuffled(rnd)
        return all to all.indexOf(right)
    }

    /** Builds the question list for a lesson. [ttsOk] says whether an Arabic voice exists on the device. */
    fun build(def: LessonDef?, pack: Pack, ttsOk: Boolean, seed: Long = System.nanoTime(), kindOverride: Kind? = null): List<Step> {
        val rnd = Random(seed)
        val kind = kindOverride ?: def?.kind ?: Kind.WORDS
        val items = pack.items
        val steps = ArrayList<Step>()
        pack.custom?.let { return it(rnd) }
        if (pack.quiz.isNotEmpty()) {
            if (def != null) steps += Step.Intro(items, pack.tip)
            val qs = pack.quiz.shuffled(rnd)
            val all = pack.qpool.ifEmpty { pack.quiz }
            fun qtype(q: String) = q.trim().split(" ").first().lowercase().trimEnd(',', '?')
            qs.forEach { (q, a) ->
                val yn = a.startsWith("Да") || a.startsWith("Нет")
                val opts: List<String>
                if (yn) {
                    opts = listOf(a, if (a.startsWith("Да")) "Нет" else "Да, это так").shuffled(rnd)
                } else {
                    val same = all.filter { it.second != a && it.second.isNotBlank() && !it.second.startsWith("Да") && !it.second.startsWith("Нет") && qtype(it.first) == qtype(q) }.map { it.second }.distinct()
                    val rest = all.map { it.second }.filter { it != a && !it.startsWith("Да") && !it.startsWith("Нет") }.distinct()
                    val src = (same.shuffled(rnd).sortedBy { Math.abs(it.length - a.length) / 4 } + rest.shuffled(rnd).sortedBy { Math.abs(it.length - a.length) / 4 }).distinct()
                    opts = (src.take(3) + a).shuffled(rnd)
                }
                steps += Step.Choice(pack.quizTitle.ifBlank { "Кто это?" }, null, q, null, opts, opts.indexOf(a), false, null, null)
            }
            return steps
        }
        if (items.isEmpty() && pack.sentences.isEmpty()) return steps
        if (def != null) steps += Step.Intro(items.ifEmpty { pack.sentences }, pack.tip)
        val letters = kind == Kind.LETTERS
        val vowels = kind == Kind.VOWELS
        val order = items.shuffled(rnd)

        fun meaningChoice(it: Item): Step {
            val (opts, ans) = optionsFor(it, pack.pool.ifEmpty { items.ifEmpty { pack.sentences } }, rnd) { x -> if (letters) x.tr else x.en }
            val title = when { letters -> "Как называется эта буква?"; vowels -> "Как это читается?"; else -> "Что это значит?" }
            return Step.Choice(title, it.ar, null, it.speak, opts, ans, false, it, it.note.ifBlank { if (letters) it.en else it.tr })
        }
        fun arabicChoice(it: Item): Step {
            val (opts, ans) = optionsFor(it, pack.pool.ifEmpty { items }, rnd) { x -> x.ar }
            val title = if (letters) "Какая это буква?" else "Выберите арабский вариант"
            val text = if (letters) "“${app.sakina.reader.ui.tr(it.tr)}”  ·  ${app.sakina.reader.ui.tr(it.en)}" else if (vowels) "${app.sakina.reader.ui.tr(it.en)}  ·  ${app.sakina.reader.ui.tr(it.tr)}" else it.en
            return Step.Choice(title, null, text, null, opts, ans, true, it, if (it.tr.isNotBlank() && !letters) it.tr else null)
        }
        fun listenChoice(it: Item): Step {
            val (opts, ans) = optionsFor(it, pack.pool.ifEmpty { items }, rnd) { x -> x.ar }
            return Step.Choice("Нажмите на то, что услышите", null, null, it.speak, opts, ans, true, it, it.tr.ifBlank { null })
        }

        // 1) recognise each new item
        order.take(if (kind == Kind.QURAN || kind == Kind.WORDS) 6 else 5).forEach { steps += meaningChoice(it) }
        // 2) match round
        fun matchOf(src: List<Item>): Step.Match? {
            val used = HashSet<String>()
            val pick = src.filter { used.add(if (letters) it.tr else it.en) }.take(5)
            return if (pick.size >= 3) Step.Match(pick.map { if (letters) it.ar to it.tr else it.ar to it.en }, pick) else null
        }
        matchOf(order)?.let { steps += it }
        // 3) reverse direction
        order.drop(1).take(3).forEach { steps += arabicChoice(it) }
        // 4) listening
        if (ttsOk) order.take(2).forEach { steps += listenChoice(it) }
        // 5) sentence building
        pack.sentences.shuffled(rnd).take(3).forEach { s ->
            val toks = s.ar.split(" ").filter { it.isNotBlank() }
            if (toks.size in 2..10) steps += Step.Build("Расставьте слова по порядку", s.en, s.tr, toks, (toks + extraWords(toks, pack.pool.ifEmpty { items }, rnd)).shuffled(rnd), true, s)
        }
        // 6) one more match for longer lessons
        if (items.size >= 8) matchOf(order.drop(5).ifEmpty { order })?.let { steps += it }
        val out = interleave(steps, rnd)
        if (def != null && kind != Kind.QUIZ && items.size >= 6 && (def.id.hashCode() and 3) == 0) {
            val label = { x: Item -> if (letters) x.tr else x.en }
            val uniq = items.shuffled(rnd).distinctBy(label)
            if (uniq.size >= 5) {
                val t = uniq.take(2); val d = uniq.drop(2).take(4)
                val n = Step.Ninja(t, d, (t + d).associate { it.ar to label(it) })
                val at = (out.size * 2 / 3).coerceIn(1, out.size)
                return out.take(at) + n + out.drop(at)
            }
        }
        return out
    }

    private fun extraWords(target: List<String>, items: List<Item>, rnd: Random): List<String> =
        items.flatMap { it.ar.split(" ") }.filter { it !in target && it.isNotBlank() }.distinct().pick(2, rnd)

    /** Keeps the intro first and the match rounds spread out. */
    private fun interleave(steps: List<Step>, rnd: Random): List<Step> {
        val intro = steps.filterIsInstance<Step.Intro>()
        val rest = steps.filter { it !is Step.Intro }
        val matches = rest.filterIsInstance<Step.Match>()
        val others = rest.filter { it !is Step.Match }
        val out = ArrayList<Step>(others)
        matches.forEachIndexed { i, m -> out.add(((i + 1) * out.size / (matches.size + 1)).coerceIn(0, out.size), m) }
        return intro + out
    }

    /** A practice session from words the learner has met. */
    fun practice(items: List<Item>, ttsOk: Boolean): List<Step> {
        val rnd = Random(System.nanoTime())
        val letterLike = items.all { it.ar.length <= 3 && it.tr.isNotBlank() && it.en.length > 12 }
        val pack = Pack(items.take(10))
        return build(null, pack, ttsOk, kindOverride = if (letterLike) Kind.LETTERS else Kind.WORDS)
    }
}
