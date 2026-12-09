.class public Ling/galgaev/quran/menu/MenuF_Theme;
.super Landroid/preference/PreferenceFragment;
.source "MenuF_Theme.java"


# instance fields
.field cbDynamicTheme:Landroid/preference/CheckBoxPreference;

.field cbNightRead:Landroid/preference/CheckBoxPreference;

.field fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

.field listFon:Landroid/preference/ListPreference;

.field listQuranMode:Landroid/preference/ListPreference;

.field listTheme:Landroid/preference/ListPreference;

.field nightReadON:Ljava/lang/Boolean;

.field sp_Menu:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroid/preference/PreferenceFragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/menu/MenuF_Theme;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ling/galgaev/quran/menu/MenuF_Theme;->switchDayNight()V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/menu/MenuF_Theme;Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Ling/galgaev/quran/menu/MenuF_Theme;->setMainQuranMode(Ljava/lang/String;)V

    return-void
.end method

.method private setMainQuranMode(Ljava/lang/String;)V
    .locals 3

    .line 143
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Theme;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "main_Quran_Mode"

    .line 144
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 145
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Theme;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "lastSura"

    const/4 v2, 0x1

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    const-string v1, "lastSuraInQuranMode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 146
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private switchDayNight()V
    .locals 1

    .line 152
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Theme;->nightReadON:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 154
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Theme;->fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {v0}, Ling/galgaev/quran/common/ThemeFontsConfig;->setNIGHT()V

    goto :goto_0

    .line 157
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Theme;->fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {v0}, Ling/galgaev/quran/common/ThemeFontsConfig;->setDAY()V

    :goto_0
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 28
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f130005

    .line 29
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_Theme;->addPreferencesFromResource(I)V

    .line 31
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Theme;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme;->sp_Menu:Landroid/content/SharedPreferences;

    .line 32
    new-instance p1, Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Theme;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p1, v0}, Ling/galgaev/quran/common/ThemeFontsConfig;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme;->fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

    .line 34
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v0, "nightReadON"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme;->nightReadON:Ljava/lang/Boolean;

    .line 36
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Theme;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v0, "dynamicTheme"

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/CheckBoxPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme;->cbDynamicTheme:Landroid/preference/CheckBoxPreference;

    .line 37
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Theme;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v0, "nightRead"

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/CheckBoxPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme;->cbNightRead:Landroid/preference/CheckBoxPreference;

    .line 40
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Theme;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v0, "theme_listmix"

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/ListPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme;->listTheme:Landroid/preference/ListPreference;

    .line 41
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Theme;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v0, "fon_listmix"

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/ListPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme;->listFon:Landroid/preference/ListPreference;

    .line 42
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Theme;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v0, "main_Quran_Mode"

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/ListPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme;->listQuranMode:Landroid/preference/ListPreference;

    .line 47
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme;->cbDynamicTheme:Landroid/preference/CheckBoxPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Theme$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Theme$1;-><init>(Ling/galgaev/quran/menu/MenuF_Theme;)V

    .line 48
    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 63
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme;->cbNightRead:Landroid/preference/CheckBoxPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Theme$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Theme$2;-><init>(Ling/galgaev/quran/menu/MenuF_Theme;)V

    .line 64
    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 83
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme;->listFon:Landroid/preference/ListPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Theme$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Theme$3;-><init>(Ling/galgaev/quran/menu/MenuF_Theme;)V

    invoke-virtual {p1, v0}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 99
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme;->listTheme:Landroid/preference/ListPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Theme$4;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Theme$4;-><init>(Ling/galgaev/quran/menu/MenuF_Theme;)V

    invoke-virtual {p1, v0}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 117
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme;->listQuranMode:Landroid/preference/ListPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Theme$5;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Theme$5;-><init>(Ling/galgaev/quran/menu/MenuF_Theme;)V

    invoke-virtual {p1, v0}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    return-void
.end method
