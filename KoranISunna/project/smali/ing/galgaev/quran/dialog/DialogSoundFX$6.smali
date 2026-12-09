.class Ling/galgaev/quran/dialog/DialogSoundFX$6;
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

    .line 277
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$6;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 280
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$6;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogSoundFX;->access$200(Ling/galgaev/quran/dialog/DialogSoundFX;)Landroid/widget/LinearLayout;

    move-result-object p1

    if-eqz p2, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 281
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$6;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 282
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX$6;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogSoundFX;->fx_equalizer_on_off_univers:Ljava/lang/String;

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 283
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
