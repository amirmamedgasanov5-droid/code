.class Ling/galgaev/quran/common/PlayQuran_Zubri_Native$8;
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

.field final synthetic val$morePanel:Landroid/widget/RelativeLayout;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;Landroid/widget/RelativeLayout;)V
    .locals 0

    .line 1640
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$8;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$8;->val$morePanel:Landroid/widget/RelativeLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1644
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$8;->val$morePanel:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1645
    :goto_0
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$8;->val$morePanel:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_1

    const/16 v0, 0x8

    :cond_1
    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void
.end method
