.class Ling/galgaev/quran/common/PlayQuran_Zubri$17;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri;->Bottoms()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 1782
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1785
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Zubri;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    const-string v0, "Choose_Quran_text"

    invoke-interface {p1, v0}, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;->showDialogMushaf(Ljava/lang/String;)V

    return-void
.end method
