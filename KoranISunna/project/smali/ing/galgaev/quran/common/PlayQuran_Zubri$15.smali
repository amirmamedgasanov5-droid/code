.class Ling/galgaev/quran/common/PlayQuran_Zubri$15;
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

.field final synthetic val$morePanel:Landroid/widget/RelativeLayout;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri;Landroid/widget/RelativeLayout;)V
    .locals 0

    .line 1749
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$15;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$15;->val$morePanel:Landroid/widget/RelativeLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1752
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$15;->val$morePanel:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1753
    :goto_0
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$15;->val$morePanel:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_1

    const/16 v0, 0x8

    :cond_1
    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void
.end method
