.class Ling/galgaev/quran/menu/MenuSoundFragment_Audio$7;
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

    .line 174
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$7;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 3

    .line 178
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$7;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-boolean p1, p1, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->bez_interval:Z

    const/4 v0, 0x1

    xor-int/2addr p1, v0

    iget-object v1, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$7;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-object v1, v1, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->Dynamic_chtec:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v1}, Landroid/preference/CheckBoxPreference;->isChecked()Z

    move-result v1

    and-int/2addr p1, v1

    if-eqz p1, :cond_0

    .line 179
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$7;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const/4 v1, 0x3

    const-string v2, "mp_chtec_mode"

    .line 180
    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 181
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 183
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$7;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->Star_DynamChtech:Landroid/preference/CheckBoxPreference;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    return v0
.end method
