.class Ling/galgaev/quran/dialog/DialogSoundFX$1;
.super Ljava/lang/Object;
.source "DialogSoundFX.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 175
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 178
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    invoke-virtual {p1}, Ling/galgaev/quran/dialog/DialogSoundFX;->setQuranFXSettings()V

    return-void
.end method
