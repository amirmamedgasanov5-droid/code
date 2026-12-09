.class public Ling/galgaev/quran/saview/SaVideoView;
.super Landroid/widget/VideoView;
.source "SaVideoView.java"


# instance fields
.field private mVideoHeight:I

.field private mVideoWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 3

    .line 47
    invoke-super {p0, p1, p2}, Landroid/widget/VideoView;->onMeasure(II)V

    .line 52
    iget v0, p0, Ling/galgaev/quran/saview/SaVideoView;->mVideoWidth:I

    invoke-static {v0, p1}, Ling/galgaev/quran/saview/SaVideoView;->getDefaultSize(II)I

    move-result p1

    .line 53
    iget v0, p0, Ling/galgaev/quran/saview/SaVideoView;->mVideoHeight:I

    invoke-static {v0, p2}, Ling/galgaev/quran/saview/SaVideoView;->getDefaultSize(II)I

    move-result p2

    .line 67
    iget v0, p0, Ling/galgaev/quran/saview/SaVideoView;->mVideoWidth:I

    if-lez v0, :cond_0

    iget v1, p0, Ling/galgaev/quran/saview/SaVideoView;->mVideoHeight:I

    if-lez v1, :cond_0

    mul-int v1, v1, p1

    .line 68
    div-int p2, v1, v0

    .line 71
    :cond_0
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " \u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u0428\u0438\u0440\u0438\u043d\u0430 \u2192 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "  : \u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u0412\u044b\u0441\u043e\u0442\u0430 \u21a8 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/saview/SaVideoView;->setMeasuredDimension(II)V

    return-void
.end method

.method public setClipResolution([I)V
    .locals 2

    const/4 v0, 0x0

    .line 39
    aget v0, p1, v0

    iput v0, p0, Ling/galgaev/quran/saview/SaVideoView;->mVideoWidth:I

    const/4 v0, 0x1

    .line 40
    aget p1, p1, v0

    iput p1, p0, Ling/galgaev/quran/saview/SaVideoView;->mVideoHeight:I

    .line 41
    sget-object p1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0428\u0438\u0440\u0438\u043d\u0430 \u2192 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/saview/SaVideoView;->mVideoWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "  : \u0412\u044b\u0441\u043e\u0442\u0430 \u21a8 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/saview/SaVideoView;->mVideoHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
