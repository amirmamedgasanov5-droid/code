.class Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;
.super Landroid/text/style/ClickableSpan;
.source "PlayQuran_Zubri.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VaiSpan"
.end annotation


# instance fields
.field final color:I

.field isNowRead:Z

.field final nAya:I

.field final nWord:I

.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri;IIIZ)V
    .locals 0

    .line 1133
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    const/4 p1, 0x0

    .line 1131
    iput-boolean p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;->isNowRead:Z

    .line 1134
    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;->nAya:I

    .line 1135
    iput p3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;->nWord:I

    .line 1136
    iput p4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;->color:I

    .line 1137
    iput-boolean p5, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;->isNowRead:Z

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1142
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "PlayQuran_Zubri word click "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->RES_WORDS:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;->nAya:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "_"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;->nWord:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1144
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;->nAya:I

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;->nWord:I

    invoke-virtual {p1, v0, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->startWordAct(II)V

    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 2

    .line 1149
    invoke-super {p0, p1}, Landroid/text/style/ClickableSpan;->updateDrawState(Landroid/text/TextPaint;)V

    const/4 v0, 0x0

    .line 1150
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    .line 1152
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;->isNowRead:Z

    if-eqz v0, :cond_1

    .line 1153
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->wordsMushafVer:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 1154
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;->color:I

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    goto :goto_0

    :cond_0
    const v0, 0x60e7dac2

    .line 1156
    iput v0, p1, Landroid/text/TextPaint;->bgColor:I

    goto :goto_0

    .line 1159
    :cond_1
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;->color:I

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    :goto_0
    return-void
.end method
