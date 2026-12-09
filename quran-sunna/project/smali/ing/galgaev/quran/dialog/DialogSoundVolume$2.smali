.class Ling/galgaev/quran/dialog/DialogSoundVolume$2;
.super Ljava/lang/Object;
.source "DialogSoundVolume.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/DialogSoundVolume;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/DialogSoundVolume;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/DialogSoundVolume;)V
    .locals 0

    .line 99
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundVolume$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundVolume;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 103
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundVolume$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundVolume;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogSoundVolume;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    if-eqz p2, :cond_0

    goto :goto_0

    .line 109
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundVolume$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundVolume;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogSoundVolume;->cbQuaran:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-nez v0, :cond_1

    .line 110
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundVolume$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundVolume;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogSoundVolume;->cbQuaran:Landroid/widget/CheckBox;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 113
    :cond_1
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundVolume$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundVolume;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sbTranslate:Landroid/widget/SeekBar;

    invoke-virtual {v0, p2}, Landroid/widget/SeekBar;->setEnabled(Z)V

    const-string v0, "Audio_Translate"

    .line 114
    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 115
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
