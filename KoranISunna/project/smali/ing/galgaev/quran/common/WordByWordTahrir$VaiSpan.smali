.class Ling/galgaev/quran/common/WordByWordTahrir$VaiSpan;
.super Landroid/text/style/ClickableSpan;
.source "WordByWordTahrir.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/WordByWordTahrir;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VaiSpan"
.end annotation


# instance fields
.field final color:I

.field final nAya:I

.field final nWord:I

.field final synthetic this$0:Ling/galgaev/quran/common/WordByWordTahrir;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/common/WordByWordTahrir;III)V
    .locals 0

    .line 285
    iput-object p1, p0, Ling/galgaev/quran/common/WordByWordTahrir$VaiSpan;->this$0:Ling/galgaev/quran/common/WordByWordTahrir;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    .line 286
    iput p2, p0, Ling/galgaev/quran/common/WordByWordTahrir$VaiSpan;->nAya:I

    .line 287
    iput p3, p0, Ling/galgaev/quran/common/WordByWordTahrir$VaiSpan;->nWord:I

    .line 288
    iput p4, p0, Ling/galgaev/quran/common/WordByWordTahrir$VaiSpan;->color:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 293
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " tahrir click word"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir$VaiSpan;->this$0:Ling/galgaev/quran/common/WordByWordTahrir;

    invoke-static {v0}, Ling/galgaev/quran/common/WordByWordTahrir;->access$100(Ling/galgaev/quran/common/WordByWordTahrir;)Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " word action "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ling/galgaev/quran/common/WordByWordTahrir;->RES_WORDS:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/common/WordByWordTahrir$VaiSpan;->nAya:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "_"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/common/WordByWordTahrir$VaiSpan;->nWord:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 294
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWordTahrir$VaiSpan;->this$0:Ling/galgaev/quran/common/WordByWordTahrir;

    invoke-static {p1}, Ling/galgaev/quran/common/WordByWordTahrir;->access$100(Ling/galgaev/quran/common/WordByWordTahrir;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 295
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWordTahrir$VaiSpan;->this$0:Ling/galgaev/quran/common/WordByWordTahrir;

    iget v0, p0, Ling/galgaev/quran/common/WordByWordTahrir$VaiSpan;->nAya:I

    iget v1, p0, Ling/galgaev/quran/common/WordByWordTahrir$VaiSpan;->nWord:I

    invoke-static {p1, v0, v1}, Ling/galgaev/quran/common/WordByWordTahrir;->access$000(Ling/galgaev/quran/common/WordByWordTahrir;II)V

    :cond_0
    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1

    .line 300
    invoke-super {p0, p1}, Landroid/text/style/ClickableSpan;->updateDrawState(Landroid/text/TextPaint;)V

    const/4 v0, 0x0

    .line 301
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    .line 302
    iget v0, p0, Ling/galgaev/quran/common/WordByWordTahrir$VaiSpan;->color:I

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    return-void
.end method
