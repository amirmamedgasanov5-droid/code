package app.sakina.reader.data

/** A language the reader can be set up for: sets the default Quran translation and the interface language. */
class Language(val code: String, val native: String, val translation: Translation, val rtl: Boolean = false)

object Languages {
    val all = listOf(
        Language("ru", "Русский", Translation.Kuliev),
        Language("en", "English", Translation.EnSahih),
        Language("tr", "Türkçe", Translation.Tr),
        Language("uz", "Oʻzbekcha", Translation.Uz),
        Language("id", "Bahasa Indonesia", Translation.Id),
        Language("fr", "Français", Translation.Fr),
        Language("de", "Deutsch", Translation.De),
        Language("es", "Español", Translation.Es),
        Language("ur", "اردو", Translation.Ur, rtl = true),
        Language("fa", "فارسی", Translation.Fa, rtl = true),
        Language("tt", "Татарча", Translation.Tt),
        Language("kk", "Қазақша", Translation.Kk),
        Language("az", "Azərbaycanca", Translation.Az),
        Language("tg", "Тоҷикӣ", Translation.Tg),
        Language("bn", "বাংলা", Translation.Bn),
        Language("hi", "हिन्दी", Translation.Hi),
        Language("zh", "中文", Translation.Zh),
        Language("ms", "Bahasa Melayu", Translation.Ms),
    )

    fun byCode(code: String) = all.firstOrNull { it.code == code }
}
