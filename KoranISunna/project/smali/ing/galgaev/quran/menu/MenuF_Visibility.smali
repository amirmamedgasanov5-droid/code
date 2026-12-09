.class public Ling/galgaev/quran/menu/MenuF_Visibility;
.super Landroid/preference/PreferenceFragment;
.source "MenuF_Visibility.java"


# static fields
.field public static final ARAB_VIS:Ljava/lang/String; = "ArabVisibilityChb"

.field public static final PNG_AYA_VIS:Ljava/lang/String; = "PNGVisibilityChb"

.field public static final TAFSIR_VIS:Ljava/lang/String; = "TransVisibilityChb"

.field static final TAG:Ljava/lang/String; = "myLogs"

.field public static final TRANSLATE_VIS:Ljava/lang/String; = "PerevodVisibilityChb"


# instance fields
.field checkboxPref_Arabik:Landroid/preference/CheckBoxPreference;

.field checkboxPref_PNG:Landroid/preference/CheckBoxPreference;

.field checkboxPref_Pervod:Landroid/preference/CheckBoxPreference;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroid/preference/PreferenceFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 29
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f130001

    .line 30
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_Visibility;->addPreferencesFromResource(I)V

    .line 34
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Visibility;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v0, "ArabVisibilityChb"

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/CheckBoxPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Visibility;->checkboxPref_Arabik:Landroid/preference/CheckBoxPreference;

    .line 35
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Visibility;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v0, "PerevodVisibilityChb"

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/CheckBoxPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Visibility;->checkboxPref_Pervod:Landroid/preference/CheckBoxPreference;

    .line 37
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Visibility;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v0, "PNGVisibilityChb"

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/CheckBoxPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Visibility;->checkboxPref_PNG:Landroid/preference/CheckBoxPreference;

    .line 39
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Visibility;->checkboxPref_Arabik:Landroid/preference/CheckBoxPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Visibility$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Visibility$1;-><init>(Ling/galgaev/quran/menu/MenuF_Visibility;)V

    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 59
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Visibility;->checkboxPref_Pervod:Landroid/preference/CheckBoxPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Visibility$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Visibility$2;-><init>(Ling/galgaev/quran/menu/MenuF_Visibility;)V

    .line 60
    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 78
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Visibility;->checkboxPref_PNG:Landroid/preference/CheckBoxPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Visibility$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Visibility$3;-><init>(Ling/galgaev/quran/menu/MenuF_Visibility;)V

    .line 79
    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    return-void
.end method
