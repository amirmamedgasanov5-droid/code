.class Ling/galgaev/quran/menu/MenuSoundFragment_Audio$11;
.super Ljava/lang/Object;
.source "MenuSoundFragment_Audio.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;


# direct methods
.method constructor <init>(Ling/galgaev/quran/menu/MenuSoundFragment_Audio;)V
    .locals 0

    .line 259
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$11;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 2

    .line 261
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$11;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 262
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$11;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-object v0, v0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->ListChteciKorana:Landroid/preference/ListPreference;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->findIndexOfValue(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 265
    iget-object v1, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$11;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-boolean v1, v1, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->bez_interval:Z

    if-eqz v1, :cond_0

    const-string v1, "SelectedChtecBezintrvl"

    goto :goto_0

    :cond_0
    const-string v1, "SelectedChtecInterval"

    :goto_0
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 266
    iget-object p2, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$11;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-boolean p2, p2, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->bez_interval:Z

    if-eqz p2, :cond_1

    const-string p2, "Indx_Chtec_Bezintrvl"

    goto :goto_1

    :cond_1
    const-string p2, "Indx_Chtec_Interval"

    :goto_1
    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 269
    :cond_2
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p1, 0x1

    return p1
.end method
