.class public Ling/galgaev/quran/menu/MenuF_Search;
.super Landroid/preference/PreferenceFragment;
.source "MenuF_Search.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroid/preference/PreferenceFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 20
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f130004

    .line 21
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_Search;->addPreferencesFromResource(I)V

    .line 23
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Search;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Ling/galgaev/quran/find/QSearchAll;->prefLoadFindInText(Landroid/content/Context;)Ljava/util/Set;

    move-result-object p1

    .line 26
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-string v0, ""

    .line 27
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 28
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 29
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Search;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v1}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->getByKey(Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    move-result-object v1

    iget v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string p1, "pref_select_bottom_text"

    .line 32
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_Search;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    .line 33
    invoke-virtual {p1, v0}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 34
    new-instance v0, Ling/galgaev/quran/menu/MenuF_Search$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Search$1;-><init>(Ling/galgaev/quran/menu/MenuF_Search;)V

    invoke-virtual {p1, v0}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    return-void
.end method
