.class public Ling/galgaev/quran/menu/MenuF_Hidden;
.super Landroid/preference/PreferenceFragment;
.source "MenuF_Hidden.java"


# instance fields
.field allPrefs:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 22
    invoke-direct {p0}, Landroid/preference/PreferenceFragment;-><init>()V

    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "ing.galgaev.quran_preferences"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "audio_nastr"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "pref_Quran_Visual"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "pref_QuranPapper"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "pref_Quran_Zubri"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "pref_Common"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "shower_pref"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "pref_Krepost"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "pref_Names"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "pref_SorokHadisov"

    aput-object v2, v0, v1

    .line 59
    iput-object v0, p0, Ling/galgaev/quran/menu/MenuF_Hidden;->allPrefs:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method deleteAllsPrefs()V
    .locals 5

    .line 65
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Hidden;->allPrefs:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 66
    invoke-virtual {p0, v3}, Ling/galgaev/quran/menu/MenuF_Hidden;->deleteSPref(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 68
    :cond_0
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Hidden;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const/16 v2, 0x50

    const/16 v3, 0x96

    const-string v4, "\u0412\u0441\u0435 \u043d\u0430\u0441\u0442\u0440\u0439\u043a\u0438 \u0441\u0431\u0440\u043e\u0448\u0435\u043d\u044b"

    invoke-direct {v0, v1, v4, v2, v3}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void
.end method

.method deleteSPref(Ljava/lang/String;)V
    .locals 2

    .line 72
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Hidden;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public synthetic lambda$onCreate$0$MenuF_Hidden(Landroid/preference/Preference;)Z
    .locals 0

    .line 30
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Hidden;->deleteAllsPrefs()V

    const/4 p1, 0x1

    return p1
.end method

.method public synthetic lambda$onCreate$1$MenuF_Hidden(Landroid/preference/Preference;)Z
    .locals 0

    const-string p1, "ing.galgaev.quran_preferences"

    .line 36
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_Hidden;->deleteSPref(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public synthetic lambda$onCreate$2$MenuF_Hidden(Landroid/preference/Preference;)Z
    .locals 0

    const-string p1, "pref_Quran_Visual"

    .line 42
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_Hidden;->deleteSPref(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public synthetic lambda$onCreate$3$MenuF_Hidden(Landroid/preference/Preference;)Z
    .locals 0

    const-string p1, "pref_QuranPapper"

    .line 47
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_Hidden;->deleteSPref(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public synthetic lambda$onCreate$4$MenuF_Hidden(Landroid/preference/Preference;)Z
    .locals 0

    const-string p1, "pref_Quran_Zubri"

    .line 53
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_Hidden;->deleteSPref(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 25
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f130008

    .line 26
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_Hidden;->addPreferencesFromResource(I)V

    const-string p1, "pref_delete_all"

    .line 28
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_Hidden;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    .line 29
    new-instance v0, Ling/galgaev/quran/menu/-$$Lambda$MenuF_Hidden$hQzvGyfKqB4_m94cO3AdNopLC3o;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/-$$Lambda$MenuF_Hidden$hQzvGyfKqB4_m94cO3AdNopLC3o;-><init>(Ling/galgaev/quran/menu/MenuF_Hidden;)V

    invoke-virtual {p1, v0}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    const-string p1, "pref_delete_read"

    .line 34
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_Hidden;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    .line 35
    new-instance v0, Ling/galgaev/quran/menu/-$$Lambda$MenuF_Hidden$Ak06K-grcY0Ei9fHUC_uW365w1A;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/-$$Lambda$MenuF_Hidden$Ak06K-grcY0Ei9fHUC_uW365w1A;-><init>(Ling/galgaev/quran/menu/MenuF_Hidden;)V

    invoke-virtual {p1, v0}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    const-string p1, "pref_delete_player"

    .line 40
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_Hidden;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    .line 41
    new-instance v0, Ling/galgaev/quran/menu/-$$Lambda$MenuF_Hidden$YWTjWpELIfUkb0bjgTNy0nVN0-s;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/-$$Lambda$MenuF_Hidden$YWTjWpELIfUkb0bjgTNy0nVN0-s;-><init>(Ling/galgaev/quran/menu/MenuF_Hidden;)V

    invoke-virtual {p1, v0}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    const-string p1, "pref_delete_page"

    .line 45
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_Hidden;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    .line 46
    new-instance v0, Ling/galgaev/quran/menu/-$$Lambda$MenuF_Hidden$owa5jaq_qCjbcoc3ciuJA1m6e0I;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/-$$Lambda$MenuF_Hidden$owa5jaq_qCjbcoc3ciuJA1m6e0I;-><init>(Ling/galgaev/quran/menu/MenuF_Hidden;)V

    invoke-virtual {p1, v0}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    const-string p1, "pref_delete_zubri"

    .line 51
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_Hidden;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    .line 52
    new-instance v0, Ling/galgaev/quran/menu/-$$Lambda$MenuF_Hidden$cd5xEhXdB42AMLRYgvzAHAeGwfU;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/-$$Lambda$MenuF_Hidden$cd5xEhXdB42AMLRYgvzAHAeGwfU;-><init>(Ling/galgaev/quran/menu/MenuF_Hidden;)V

    invoke-virtual {p1, v0}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    return-void
.end method
