package ing.galgaev.quran.objects;

import ing.galgaev.quran.R;
import ing.galgaev.quran.dialog.DialogSoundVolume;
import ing.galgaev.quran.menu.MenuF_Visibility;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class Panel_Construction {
    public static final String ABOUT_APP = "О программе";
    public static final String AUDIO_PLAY = "Воспроизвести";
    public static final String BOOKMARKS = "Закладки";
    public static final String BOOKMARK_ADD = "Добавить Закладку";
    public static final String BOOKS_ALL = "Все Книги";
    public static final String BOOK_KREPOST = "Крепость";
    public static final String BOOK_NAMES = "Имена Аллаха";
    public static final String BOOK_NAVAVI_HADIS = "Хадисы";
    public static final String BOOK_QURAN = "Коран";
    public static final String CALLIGRAPH = "Каллиграфия";
    public static final String FAQ = "Справка";
    public static final String FILES = "Скачать файлы";
    public static final String FIND_IN_SURA = "Поиск в Суре";
    public static final String GO_TO = "Перейти";
    public static final String GUIDE = "Указатели";
    public static final String HOW_USE_VIDEO = "Как пользоваться";
    public static final String INTERFACE_BACKGROUND = "Выбрать фон";
    public static final String INTERFACE_DAY_NIGHT = "День/Ночь";
    public static final String INTERFACE_THEME = "Сменить тему";
    public static final String MESSAGE = "Сообщение";
    public static final String MORE_SETTINGS = "Дополнительно";
    public static final String MORE_SETTINGS_GROUP = "ОСТАЛЬНОЕ";
    public static final int PANEL_ZUBRI_LEFT = 3;
    public static final String PREFS_THEME = "Интерфейс";
    public static final String PREF_GROUP = "НАСТРОЙКИ";
    public static final String QURAN_AUDIO_BEAUTIFUL = "Красивое Чтение";
    public static final String QURAN_AUDIO_SWITCH = "Аудио";
    public static final String QURAN_AYA_IMAGE = "Изображения Аятов";
    public static final String QURAN_FONT_SETUP = "Настроить Шрифт";
    public static final String QURAN_GROUP = "КОРАН";
    public static final String QURAN_LISTMiX = "Читать";
    public static final String QURAN_MUSHAF = "Сменить Мусхаф";
    public static final String QURAN_PAGE = "Cтраница";
    public static final String QURAN_PLAYER_PANEL = "Панель скрыть/показать";
    public static final String QURAN_PLAYER_PANEL_CHANGE = "Сменить панель плеера";
    public static final String QURAN_READ_SWITCH = "Отoбражать";
    public static final String QURAN_TJVD_RULES = "Правила чтения";
    public static final String QURAN_VISUAL_PLAYER = "Плеер";
    public static final String QURAN_lEARN = "Выучить";
    public static final String REMINDER = "Напоминания";
    public static final String SETTINGS = "Настройки";
    public static final String SETTINGS_AUDIO = "Аудио ";
    public static final String SETTINGS_FAST = "Шрифты";
    public static final String SETTINGS_MAIN = "Все Настройки";
    public static final String TAFSIR_ABOUT = "О книге";
    public static final String TAFSIR_AUDIO_SWITCH = "Аудиo";
    public static final String TAFSIR_FONT_SETUP = "Настрoить Шрифт";
    public static final String TAFSIR_GROUP = "ТАФСИР";
    public static final String TAFSIR_READ_SWITCH = "Отображaть";
    public static final String TAFSIR_VERSION = "Cменить текcт";
    public static final String TEXT_COPY = "Копировать";
    public static final String TEXT_SHARE = "Поделиться";
    public static final String TRANSLATION_AUDIO_SWITCH = "Aудио";
    public static final String TRANSLATION_FONT_SETUP = "Настроить Шpифт";
    public static final String TRANSLATION_GROUP = "СМЫСЛОВОЙ ПЕРЕВОД";
    public static final String TRANSLATION_READ_SWITCH = "Oтображать";
    public static final String TRANSLATION_VERSION = "Сменить текст";
    public static final String TRANSLITERATION_GROUP = "ТРАНСЛИТЕРАЦИЯ";
    public static final String ULYAMA_SAID = "Слова ученых";
    ArrayList<Panel_Obj> panel_ObjsList = new ArrayList<>();

    public Panel_Construction() {
        forListMiX_Left();
    }

    public Panel_Construction(int i) {
        if (i == 3) {
            forZubri();
        }
    }

    private void forListMiX_Left() {
        this.panel_ObjsList.add(new Panel_Obj(QURAN_GROUP, true));
        this.panel_ObjsList.add(new Panel_Obj(QURAN_READ_SWITCH, MenuF_Visibility.ARAB_VIS, R.drawable.ic_menu_visibility_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(QURAN_MUSHAF, R.drawable.ic_menu_text_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(QURAN_AUDIO_SWITCH, DialogSoundVolume.QURAN_ON_AUDIO, R.drawable.ic_menu_audio_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(QURAN_AYA_IMAGE, R.drawable.ic_menu_image_aya_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(QURAN_TJVD_RULES, R.drawable.ic_menu_books_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(TRANSLATION_GROUP, true));
        this.panel_ObjsList.add(new Panel_Obj(TRANSLATION_READ_SWITCH, MenuF_Visibility.TRANSLATE_VIS, R.drawable.ic_menu_visibility_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(TRANSLATION_VERSION, R.drawable.ic_menu_text_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(TRANSLATION_AUDIO_SWITCH, DialogSoundVolume.TRANSLATE_ON_AUDIO, R.drawable.ic_menu_audio_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(TAFSIR_GROUP, true));
        this.panel_ObjsList.add(new Panel_Obj(TAFSIR_READ_SWITCH, MenuF_Visibility.TAFSIR_VIS, R.drawable.ic_menu_visibility_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(TAFSIR_VERSION, R.drawable.ic_menu_text_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(TAFSIR_AUDIO_SWITCH, DialogSoundVolume.TAFSIR_ON_AUDIO, R.drawable.ic_menu_audio_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(TAFSIR_ABOUT, R.drawable.ic_menu_info_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(MORE_SETTINGS_GROUP, true));
        this.panel_ObjsList.add(new Panel_Obj(FIND_IN_SURA, R.drawable.ic_action_search));
        this.panel_ObjsList.add(new Panel_Obj(HOW_USE_VIDEO, R.drawable.ic_menu_about3_green_24dp));
        this.panel_ObjsList.add(new Panel_Obj(MORE_SETTINGS, R.drawable.ic_menu_settings_cogwheel_white_24dp));
    }

    private void forZubri() {
        this.panel_ObjsList.add(new Panel_Obj(QURAN_GROUP, true));
        this.panel_ObjsList.add(new Panel_Obj(QURAN_READ_SWITCH, MenuF_Visibility.ARAB_VIS, R.drawable.ic_menu_visibility_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(QURAN_MUSHAF, R.drawable.ic_menu_text_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(QURAN_AYA_IMAGE, R.drawable.ic_menu_image_aya_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(QURAN_TJVD_RULES, R.drawable.ic_menu_books_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(TRANSLATION_GROUP, true));
        this.panel_ObjsList.add(new Panel_Obj(TRANSLATION_READ_SWITCH, MenuF_Visibility.TRANSLATE_VIS, R.drawable.ic_menu_visibility_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(TRANSLATION_VERSION, R.drawable.ic_menu_text_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(MORE_SETTINGS_GROUP, true));
        this.panel_ObjsList.add(new Panel_Obj(HOW_USE_VIDEO, R.drawable.ic_menu_about3_green_24dp));
        this.panel_ObjsList.add(new Panel_Obj(BOOKMARKS, R.drawable.ic_menu_bookmarks_white_24dp));
        this.panel_ObjsList.add(new Panel_Obj(MORE_SETTINGS, R.drawable.ic_menu_settings_cogwheel_white_24dp));
    }

    public ArrayList<Panel_Obj> getPanel_ObjsList() {
        return this.panel_ObjsList;
    }
}
