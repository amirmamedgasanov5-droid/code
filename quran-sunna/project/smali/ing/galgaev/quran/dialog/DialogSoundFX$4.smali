.class Ling/galgaev/quran/dialog/DialogSoundFX$4;
.super Ljava/lang/Object;
.source "DialogSoundFX.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/DialogSoundFX;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/DialogSoundFX;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V
    .locals 0

    .line 232
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$4;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 236
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$4;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogSoundFX;->sbRoom:Landroid/widget/SeekBar;

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 237
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$4;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogSoundFX;->sbFX_AUX_Volume:Landroid/widget/SeekBar;

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 238
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$4;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "reverb_OnOff_Quran"

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    .line 242
    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string p2, "reverb_inEND_OnOff_Quran"

    .line 244
    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 245
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX$4;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogSoundFX;->cbRvrbEnd:Landroid/widget/CheckBox;

    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_0

    .line 247
    :cond_0
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 250
    :goto_0
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
