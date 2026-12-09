.class public final LL2/j;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/view/View;

.field public final b:Landroid/os/Vibrator;

.field public final c:Z

.field public final d:Landroid/media/AudioManager;

.field public e:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .locals 2

    const-string v0, "view"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, LL2/j;->a:Landroid/view/View;

    const-class p2, Landroid/os/Vibrator;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Vibrator;

    iput-object p2, p0, LL2/j;->b:Landroid/os/Vibrator;

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/os/Vibrator;->hasVibrator()Z

    move-result p2

    const/4 v1, 0x1

    if-ne p2, v1, :cond_0

    move v0, v1

    :cond_0
    iput-boolean v0, p0, LL2/j;->c:Z

    const-class p2, Landroid/media/AudioManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, LL2/j;->d:Landroid/media/AudioManager;

    return-void
.end method

.method public static h(Landroid/os/Vibrator;Landroid/os/VibrationEffect;)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    invoke-static {}, LL2/i;->d()Landroid/os/VibrationAttributes;

    move-result-object v0

    invoke-static {p0, p1, v0}, LL2/i;->l(Landroid/os/Vibrator;Landroid/os/VibrationEffect;Landroid/os/VibrationAttributes;)V

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;Landroid/media/AudioAttributes;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 6

    const/16 v4, 0xdc

    const v5, 0x3f333333    # 0.7f

    const/4 v1, 0x5

    const-wide/16 v2, 0x28

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, LL2/j;->c(IJIF)V

    return-void
.end method

.method public final b()V
    .locals 6

    const/16 v4, 0x6e

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v1, 0x0

    const-wide/16 v2, 0xc

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, LL2/j;->c(IJIF)V

    return-void
.end method

.method public final c(IJIF)V
    .locals 2

    iget-object v0, p0, LL2/j;->b:Landroid/os/Vibrator;

    if-eqz v0, :cond_3

    iget-boolean v1, p0, LL2/j;->c:Z

    if-eqz v1, :cond_3

    sget p5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt p5, v1, :cond_1

    const/16 v1, 0x1e

    if-lt p5, v1, :cond_0

    filled-new-array {p1}, [I

    move-result-object p5

    invoke-static {v0, p5}, LL2/h;->c(Landroid/os/Vibrator;[I)I

    move-result p5

    const/4 v1, 0x1

    if-ne p5, v1, :cond_1

    :cond_0
    invoke-static {p1}, LA3/a;->c(I)Landroid/os/VibrationEffect;

    move-result-object p1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/os/Vibrator;->hasAmplitudeControl()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {p2, p3, p4}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object p1

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    invoke-static {p2, p3, p1}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object p1

    :goto_0
    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v0, p1}, LL2/j;->h(Landroid/os/Vibrator;Landroid/os/VibrationEffect;)V

    goto :goto_1

    :cond_3
    iget-object p1, p0, LL2/j;->a:Landroid/view/View;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/view/View;->performHapticFeedback(I)Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iget-wide p3, p0, LL2/j;->e:J

    sub-long p3, p1, p3

    const-wide/16 v0, 0x2d

    cmp-long p3, p3, v0

    if-gez p3, :cond_4

    goto :goto_1

    :cond_4
    iput-wide p1, p0, LL2/j;->e:J

    iget-object p1, p0, LL2/j;->d:Landroid/media/AudioManager;

    if-eqz p1, :cond_5

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p5}, Landroid/media/AudioManager;->playSoundEffect(IF)V

    :cond_5
    :goto_1
    return-void
.end method

.method public final d()V
    .locals 6

    const/16 v4, 0x46

    const/high16 v5, 0x3e800000    # 0.25f

    const/4 v1, 0x2

    const-wide/16 v2, 0x8

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, LL2/j;->c(IJIF)V

    return-void
.end method

.method public final e()V
    .locals 5

    const/16 v0, 0xa

    iget-object v1, p0, LL2/j;->b:Landroid/os/Vibrator;

    if-eqz v1, :cond_2

    iget-boolean v2, p0, LL2/j;->c:Z

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    new-array v2, v0, [J

    fill-array-data v2, :array_0

    invoke-virtual {v1}, Landroid/os/Vibrator;->hasAmplitudeControl()Z

    move-result v3

    const/4 v4, -0x1

    if-eqz v3, :cond_1

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    invoke-static {v2, v0, v4}, Landroid/os/VibrationEffect;->createWaveform([J[II)Landroid/os/VibrationEffect;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-static {v2, v4}, Landroid/os/VibrationEffect;->createWaveform([JI)Landroid/os/VibrationEffect;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v1, v0}, LL2/j;->h(Landroid/os/Vibrator;Landroid/os/VibrationEffect;)V

    return-void

    :cond_2
    :goto_1
    invoke-virtual {p0}, LL2/j;->a()V

    return-void

    :array_0
    .array-data 8
        0x0
        0x1e
        0x46
        0x1e
        0x46
        0x1e
        0x46
        0x1e
        0x46
        0x1e
    .end array-data

    :array_1
    .array-data 4
        0x0
        0xff
        0x0
        0xdc
        0x0
        0xaa
        0x0
        0x82
        0x0
        0x5a
    .end array-data
.end method

.method public final f()V
    .locals 6

    const/16 v4, 0x96

    const v5, 0x3f333333    # 0.7f

    const/4 v1, 0x1

    const-wide/16 v2, 0x1e

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, LL2/j;->c(IJIF)V

    return-void
.end method

.method public final g()V
    .locals 5

    iget-object v0, p0, LL2/j;->b:Landroid/os/Vibrator;

    if-eqz v0, :cond_1

    iget-boolean v1, p0, LL2/j;->c:Z

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/os/Vibrator;->hasAmplitudeControl()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    new-array v1, v1, [J

    fill-array-data v1, :array_0

    const/16 v2, 0xbe

    const/4 v3, 0x0

    const/16 v4, 0xff

    filled-new-array {v3, v4, v3, v2}, [I

    move-result-object v2

    const/4 v3, -0x1

    invoke-static {v1, v2, v3}, Landroid/os/VibrationEffect;->createWaveform([J[II)Landroid/os/VibrationEffect;

    move-result-object v1

    const-string v2, "createWaveform(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1}, LL2/j;->h(Landroid/os/Vibrator;Landroid/os/VibrationEffect;)V

    return-void

    :cond_1
    :goto_0
    invoke-virtual {p0}, LL2/j;->f()V

    return-void

    :array_0
    .array-data 8
        0x0
        0x1c
        0x23
        0x2e
    .end array-data
.end method
