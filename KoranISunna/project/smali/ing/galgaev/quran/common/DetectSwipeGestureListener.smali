.class public Ling/galgaev/quran/common/DetectSwipeGestureListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "DetectSwipeGestureListener.java"


# static fields
.field private static MAX_SWIPE_DISTANCE_X:I = 0x3e8

.field private static MAX_SWIPE_DISTANCE_Y:I = 0x3e8

.field private static MIN_SWIPE_DISTANCE_X:I = 0x64

.field private static MIN_SWIPE_DISTANCE_Y:I = 0x64


# instance fields
.field private activity:Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 8
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput-object v0, p0, Ling/galgaev/quran/common/DetectSwipeGestureListener;->activity:Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;

    return-void
.end method


# virtual methods
.method public getActivity()Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;
    .locals 1

    .line 22
    iget-object v0, p0, Ling/galgaev/quran/common/DetectSwipeGestureListener;->activity:Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;

    return-object v0
.end method

.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 80
    iget-object p1, p0, Ling/galgaev/quran/common/DetectSwipeGestureListener;->activity:Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;

    invoke-interface {p1}, Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;->doubleTap()V

    const/4 p1, 0x1

    return p1
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 2

    .line 34
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p4

    sub-float/2addr p3, p4

    .line 37
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    sub-float/2addr p1, p2

    .line 40
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p2

    .line 41
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p4

    .line 44
    sget v0, Ling/galgaev/quran/common/DetectSwipeGestureListener;->MIN_SWIPE_DISTANCE_X:I

    int-to-float v0, v0

    const/4 v1, 0x0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_1

    sget v0, Ling/galgaev/quran/common/DetectSwipeGestureListener;->MAX_SWIPE_DISTANCE_X:I

    int-to-float v0, v0

    cmpg-float p2, p2, v0

    if-gtz p2, :cond_1

    cmpl-float p2, p3, v1

    if-lez p2, :cond_0

    .line 48
    iget-object p2, p0, Ling/galgaev/quran/common/DetectSwipeGestureListener;->activity:Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;

    invoke-interface {p2}, Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;->swipe()V

    goto :goto_0

    .line 51
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/common/DetectSwipeGestureListener;->activity:Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;

    invoke-interface {p2}, Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;->swipe()V

    .line 55
    :cond_1
    :goto_0
    sget p2, Ling/galgaev/quran/common/DetectSwipeGestureListener;->MIN_SWIPE_DISTANCE_Y:I

    int-to-float p2, p2

    cmpl-float p2, p4, p2

    if-ltz p2, :cond_3

    sget p2, Ling/galgaev/quran/common/DetectSwipeGestureListener;->MAX_SWIPE_DISTANCE_Y:I

    int-to-float p2, p2

    cmpg-float p2, p4, p2

    if-gtz p2, :cond_3

    cmpl-float p1, p1, v1

    if-lez p1, :cond_2

    .line 59
    iget-object p1, p0, Ling/galgaev/quran/common/DetectSwipeGestureListener;->activity:Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;

    invoke-interface {p1}, Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;->swipe()V

    goto :goto_1

    .line 62
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/common/DetectSwipeGestureListener;->activity:Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;

    invoke-interface {p1}, Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;->swipe()V

    :cond_3
    :goto_1
    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 73
    iget-object p1, p0, Ling/galgaev/quran/common/DetectSwipeGestureListener;->activity:Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;

    invoke-interface {p1}, Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;->singleTap()V

    const/4 p1, 0x1

    return p1
.end method

.method public setActivity(Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;)V
    .locals 0

    .line 26
    iput-object p1, p0, Ling/galgaev/quran/common/DetectSwipeGestureListener;->activity:Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;

    return-void
.end method
