.class Ling/galgaev/quran/common/PlayQuran_Zubri_Native$11;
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

    .line 1670
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$11;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1674
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$11;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    invoke-interface {p1}, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;->showRightPanel()V

    return-void
.end method
