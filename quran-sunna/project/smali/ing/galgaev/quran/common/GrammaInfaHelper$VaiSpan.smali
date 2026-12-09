.class Ling/galgaev/quran/common/GrammaInfaHelper$VaiSpan;
.super Landroid/text/style/ClickableSpan;
.source "GrammaInfaHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/GrammaInfaHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VaiSpan"
.end annotation


# instance fields
.field color:I

.field nAya:I

.field nWord:I

.field final synthetic this$0:Ling/galgaev/quran/common/GrammaInfaHelper;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/common/GrammaInfaHelper;I)V
    .locals 0

    .line 391
    iput-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper$VaiSpan;->this$0:Ling/galgaev/quran/common/GrammaInfaHelper;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    const/4 p1, 0x1

    .line 389
    iput p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper$VaiSpan;->nAya:I

    iput p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper$VaiSpan;->nWord:I

    .line 392
    iput p2, p0, Ling/galgaev/quran/common/GrammaInfaHelper$VaiSpan;->color:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1

    .line 409
    invoke-super {p0, p1}, Landroid/text/style/ClickableSpan;->updateDrawState(Landroid/text/TextPaint;)V

    const/4 v0, 0x0

    .line 410
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    .line 411
    iget v0, p0, Ling/galgaev/quran/common/GrammaInfaHelper$VaiSpan;->color:I

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    return-void
.end method
