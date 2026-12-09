.class Ling/galgaev/quran/common/PlayQuran_Zubri_Native$VaiSpan;
.super Landroid/text/style/ClickableSpan;
.source "PlayQuran_Zubri_Native.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri_Native;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VaiSpan"
.end annotation


# instance fields
.field final color:I

.field final nAya:I

.field final nWord:I

.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;III)V
    .locals 0

    .line 799
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$VaiSpan;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    .line 800
    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$VaiSpan;->nAya:I

    .line 801
    iput p3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$VaiSpan;->nWord:I

    .line 802
    iput p4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$VaiSpan;->color:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 809
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$VaiSpan;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$VaiSpan;->nAya:I

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$VaiSpan;->nWord:I

    invoke-virtual {p1, v0, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->startWordAct(II)V

    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1

    .line 814
    invoke-super {p0, p1}, Landroid/text/style/ClickableSpan;->updateDrawState(Landroid/text/TextPaint;)V

    const/4 v0, 0x0

    .line 815
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    .line 816
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$VaiSpan;->color:I

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    return-void
.end method
