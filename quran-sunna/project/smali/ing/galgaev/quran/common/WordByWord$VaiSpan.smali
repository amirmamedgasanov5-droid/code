.class Ling/galgaev/quran/common/WordByWord$VaiSpan;
.super Landroid/text/style/ClickableSpan;
.source "WordByWord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/WordByWord;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VaiSpan"
.end annotation


# instance fields
.field final color:I

.field final nAya:I

.field final nWord:I

.field final synthetic this$0:Ling/galgaev/quran/common/WordByWord;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/common/WordByWord;III)V
    .locals 0

    .line 786
    iput-object p1, p0, Ling/galgaev/quran/common/WordByWord$VaiSpan;->this$0:Ling/galgaev/quran/common/WordByWord;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    .line 787
    iput p2, p0, Ling/galgaev/quran/common/WordByWord$VaiSpan;->nAya:I

    .line 788
    iput p3, p0, Ling/galgaev/quran/common/WordByWord$VaiSpan;->nWord:I

    .line 789
    iput p4, p0, Ling/galgaev/quran/common/WordByWord$VaiSpan;->color:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 795
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWord$VaiSpan;->this$0:Ling/galgaev/quran/common/WordByWord;

    invoke-static {p1}, Ling/galgaev/quran/common/WordByWord;->access$100(Ling/galgaev/quran/common/WordByWord;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 796
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWord$VaiSpan;->this$0:Ling/galgaev/quran/common/WordByWord;

    iget v0, p0, Ling/galgaev/quran/common/WordByWord$VaiSpan;->nAya:I

    iget v1, p0, Ling/galgaev/quran/common/WordByWord$VaiSpan;->nWord:I

    invoke-static {p1, v0, v1}, Ling/galgaev/quran/common/WordByWord;->access$000(Ling/galgaev/quran/common/WordByWord;II)V

    :cond_0
    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1

    .line 801
    invoke-super {p0, p1}, Landroid/text/style/ClickableSpan;->updateDrawState(Landroid/text/TextPaint;)V

    const/4 v0, 0x0

    .line 802
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    .line 803
    iget v0, p0, Ling/galgaev/quran/common/WordByWord$VaiSpan;->color:I

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    return-void
.end method
