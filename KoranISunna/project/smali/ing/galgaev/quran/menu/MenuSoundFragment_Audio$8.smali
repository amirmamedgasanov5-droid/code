.class Ling/galgaev/quran/menu/MenuSoundFragment_Audio$8;
.super Ljava/lang/Object;
.source "MenuSoundFragment_Audio.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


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

    .line 191
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$8;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 3

    .line 198
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$8;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 199
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$8;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-object v0, v0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->Audio_Quran:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v0}, Landroid/preference/CheckBoxPreference;->isChecked()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iget-object v2, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$8;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-object v2, v2, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->Audio_Translate:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v2}, Landroid/preference/CheckBoxPreference;->isChecked()Z

    move-result v2

    xor-int/2addr v2, v1

    and-int/2addr v0, v2

    if-eqz v0, :cond_0

    .line 200
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$8;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-object v0, v0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->Audio_Translate:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v0, v1}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    const-string v0, "Audio_Translate_Buff"

    .line 201
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 205
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$8;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-boolean v0, v0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->bez_interval:Z

    if-eqz v0, :cond_1

    .line 207
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$8;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-object v0, v0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->Audio_Quran:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v0}, Landroid/preference/CheckBoxPreference;->isChecked()Z

    move-result v0

    const-string v2, "Audio_Quran_Buff"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 210
    :cond_1
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v1
.end method
