.class Ling/galgaev/quran/menu/MenuSoundFragment_Audio$2;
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

    .line 115
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$2;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 1

    .line 118
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$2;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->volume_SoftIn:Landroid/preference/CheckBoxPreference;

    invoke-virtual {p1}, Landroid/preference/CheckBoxPreference;->isChecked()Z

    move-result p1

    iget-object v0, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$2;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-object v0, v0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->volume_SAWin:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v0}, Landroid/preference/CheckBoxPreference;->isChecked()Z

    move-result v0

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    .line 119
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$2;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->volume_SoftIn:Landroid/preference/CheckBoxPreference;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
