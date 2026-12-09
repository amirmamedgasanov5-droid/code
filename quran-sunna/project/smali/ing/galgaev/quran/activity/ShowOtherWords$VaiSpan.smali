.class Ling/galgaev/quran/activity/ShowOtherWords$VaiSpan;
.super Landroid/text/style/ClickableSpan;
.source "ShowOtherWords.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/activity/ShowOtherWords;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VaiSpan"
.end annotation


# instance fields
.field color:I

.field pos:I

.field final synthetic this$0:Ling/galgaev/quran/activity/ShowOtherWords;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/activity/ShowOtherWords;II)V
    .locals 0

    .line 290
    iput-object p1, p0, Ling/galgaev/quran/activity/ShowOtherWords$VaiSpan;->this$0:Ling/galgaev/quran/activity/ShowOtherWords;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    .line 291
    iput p2, p0, Ling/galgaev/quran/activity/ShowOtherWords$VaiSpan;->pos:I

    .line 292
    iput p3, p0, Ling/galgaev/quran/activity/ShowOtherWords$VaiSpan;->color:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 297
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowOtherWords$VaiSpan;->this$0:Ling/galgaev/quran/activity/ShowOtherWords;

    invoke-static {p1}, Ling/galgaev/quran/activity/ShowOtherWords;->access$400(Ling/galgaev/quran/activity/ShowOtherWords;)Ling/galgaev/quran/saview/SaViewPager;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords$VaiSpan;->this$0:Ling/galgaev/quran/activity/ShowOtherWords;

    iget v1, p0, Ling/galgaev/quran/activity/ShowOtherWords$VaiSpan;->pos:I

    invoke-static {v0, v1}, Ling/galgaev/quran/activity/ShowOtherWords;->access$300(Ling/galgaev/quran/activity/ShowOtherWords;I)I

    move-result v0

    invoke-virtual {p1, v0}, Ling/galgaev/quran/saview/SaViewPager;->setCurrentItem(I)V

    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1

    .line 302
    invoke-super {p0, p1}, Landroid/text/style/ClickableSpan;->updateDrawState(Landroid/text/TextPaint;)V

    const/4 v0, 0x0

    .line 303
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    .line 304
    iget v0, p0, Ling/galgaev/quran/activity/ShowOtherWords$VaiSpan;->color:I

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    return-void
.end method
