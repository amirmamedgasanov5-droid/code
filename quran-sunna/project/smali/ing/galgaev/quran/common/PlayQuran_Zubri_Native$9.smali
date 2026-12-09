.class Ling/galgaev/quran/common/PlayQuran_Zubri_Native$9;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri_Native.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->Bottoms()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 1651
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1655
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    const-string v0, "Choose_Quran_text"

    invoke-interface {p1, v0}, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;->showDialogMushaf(Ljava/lang/String;)V

    return-void
.end method
