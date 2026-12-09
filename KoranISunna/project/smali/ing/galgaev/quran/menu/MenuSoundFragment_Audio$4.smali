.class Ling/galgaev/quran/menu/MenuSoundFragment_Audio$4;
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

    .line 138
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$4;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 1

    .line 141
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuSoundFragment_Audio$4;->this$0:Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;->reverb_inEND_Quran:Landroid/preference/CheckBoxPreference;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    const/4 p1, 0x1

    return p1
.end method
