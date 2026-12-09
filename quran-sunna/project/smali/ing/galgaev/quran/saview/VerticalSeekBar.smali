.class public Ling/galgaev/quran/saview/VerticalSeekBar;
.super Landroid/widget/SeekBar;
.source "VerticalSeekBar.java"


# instance fields
.field protected changeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field protected w:I

.field protected x:I

.field protected y:I

.field protected z:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    const/high16 v0, -0x3d4c0000    # -90.0f

    .line 48
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->rotate(F)V

    .line 49
    invoke-virtual {p0}, Ling/galgaev/quran/saview/VerticalSeekBar;->getHeight()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 51
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 42
    invoke-super {p0, p2, p1}, Landroid/widget/SeekBar;->onMeasure(II)V

    .line 43
    invoke-virtual {p0}, Ling/galgaev/quran/saview/VerticalSeekBar;->getMeasuredHeight()I

    move-result p1

    invoke-virtual {p0}, Ling/galgaev/quran/saview/VerticalSeekBar;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/saview/VerticalSeekBar;->setMeasuredDimension(II)V

    return-void
.end method

.method protected declared-synchronized onSizeChanged(IIII)V
    .locals 0

    monitor-enter p0

    .line 32
    :try_start_0
    invoke-super {p0, p2, p1, p4, p3}, Landroid/widget/SeekBar;->onSizeChanged(IIII)V

    .line 34
    iput p1, p0, Ling/galgaev/quran/saview/VerticalSeekBar;->x:I

    .line 35
    iput p2, p0, Ling/galgaev/quran/saview/VerticalSeekBar;->y:I

    .line 36
    iput p3, p0, Ling/galgaev/quran/saview/VerticalSeekBar;->z:I

    .line 37
    iput p4, p0, Ling/galgaev/quran/saview/VerticalSeekBar;->w:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 56
    invoke-virtual {p0}, Ling/galgaev/quran/saview/VerticalSeekBar;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 60
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    if-eq v0, v2, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    goto :goto_0

    .line 72
    :cond_1
    invoke-virtual {p0}, Ling/galgaev/quran/saview/VerticalSeekBar;->getMax()I

    move-result v0

    invoke-virtual {p0}, Ling/galgaev/quran/saview/VerticalSeekBar;->getMax()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    mul-float v3, v3, p1

    invoke-virtual {p0}, Ling/galgaev/quran/saview/VerticalSeekBar;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v3, p1

    float-to-int p1, v3

    sub-int/2addr v0, p1

    .line 73
    invoke-virtual {p0, v0}, Ling/galgaev/quran/saview/VerticalSeekBar;->setProgress(I)V

    .line 74
    invoke-virtual {p0}, Ling/galgaev/quran/saview/VerticalSeekBar;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Ling/galgaev/quran/saview/VerticalSeekBar;->getHeight()I

    move-result v3

    invoke-virtual {p0, p1, v3, v1, v1}, Ling/galgaev/quran/saview/VerticalSeekBar;->onSizeChanged(IIII)V

    .line 75
    iget-object p1, p0, Ling/galgaev/quran/saview/VerticalSeekBar;->changeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_4

    invoke-interface {p1, p0, v0, v2}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    goto :goto_0

    .line 67
    :cond_2
    invoke-virtual {p0, v1}, Ling/galgaev/quran/saview/VerticalSeekBar;->setSelected(Z)V

    .line 68
    invoke-virtual {p0, v1}, Ling/galgaev/quran/saview/VerticalSeekBar;->setPressed(Z)V

    .line 69
    iget-object p1, p0, Ling/galgaev/quran/saview/VerticalSeekBar;->changeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_4

    invoke-interface {p1, p0}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStopTrackingTouch(Landroid/widget/SeekBar;)V

    goto :goto_0

    .line 62
    :cond_3
    invoke-virtual {p0, v2}, Ling/galgaev/quran/saview/VerticalSeekBar;->setSelected(Z)V

    .line 63
    invoke-virtual {p0, v2}, Ling/galgaev/quran/saview/VerticalSeekBar;->setPressed(Z)V

    .line 64
    iget-object p1, p0, Ling/galgaev/quran/saview/VerticalSeekBar;->changeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_4

    invoke-interface {p1, p0}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStartTrackingTouch(Landroid/widget/SeekBar;)V

    :cond_4
    :goto_0
    return v2
.end method

.method public declared-synchronized setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    .locals 0

    monitor-enter p0

    .line 86
    :try_start_0
    iput-object p1, p0, Ling/galgaev/quran/saview/VerticalSeekBar;->changeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 87
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setProgress(I)V
    .locals 5

    monitor-enter p0

    const/4 v0, 0x0

    if-ltz p1, :cond_0

    .line 92
    :try_start_0
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    goto :goto_0

    .line 95
    :cond_0
    invoke-super {p0, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 96
    :goto_0
    iget v1, p0, Ling/galgaev/quran/saview/VerticalSeekBar;->x:I

    iget v2, p0, Ling/galgaev/quran/saview/VerticalSeekBar;->y:I

    iget v3, p0, Ling/galgaev/quran/saview/VerticalSeekBar;->z:I

    iget v4, p0, Ling/galgaev/quran/saview/VerticalSeekBar;->w:I

    invoke-virtual {p0, v1, v2, v3, v4}, Ling/galgaev/quran/saview/VerticalSeekBar;->onSizeChanged(IIII)V

    .line 97
    iget-object v1, p0, Ling/galgaev/quran/saview/VerticalSeekBar;->changeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz v1, :cond_1

    iget-object v1, p0, Ling/galgaev/quran/saview/VerticalSeekBar;->changeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-interface {v1, p0, p1, v0}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
