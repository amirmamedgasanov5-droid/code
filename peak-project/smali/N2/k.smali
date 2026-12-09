.class public final LN2/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# virtual methods
.method public final onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public final onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 5

    const-string v0, "e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v1, 0x5

    const/high16 v2, 0x3e800000    # 0.25f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    if-ne v0, v1, :cond_0

    sget-object v0, LN2/i;->a:Lv0/c0;

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget p1, p1, v4

    add-float/2addr p1, v3

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->log10(D)D

    move-result-wide v0

    double-to-float p1, v0

    mul-float/2addr p1, v2

    const v0, 0x3f0ccccd    # 0.55f

    add-float/2addr p1, v0

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {p1, v0, v1}, LO3/y3;->d(FFF)F

    move-result p1

    sget v0, LN2/i;->f:F

    sub-float/2addr p1, v0

    const v1, 0x3e19999a    # 0.15f

    mul-float/2addr p1, v1

    add-float/2addr p1, v0

    sput p1, LN2/i;->f:F

    sget-object v0, LN2/i;->c:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v1

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v1, 0x3ca3d70a    # 0.02f

    cmpl-float p1, p1, v1

    if-lez p1, :cond_4

    sget p1, LN2/i;->f:F

    invoke-virtual {v0, p1}, Lv0/c0;->i(F)V

    goto/16 :goto_2

    :cond_0
    sget-object v0, LN2/i;->a:Lv0/c0;

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, p1, v4

    const/4 v1, 0x1

    aget p1, p1, v1

    const v1, 0x411cf5c3    # 9.81f

    div-float/2addr v0, v1

    const v4, 0x3f666666    # 0.9f

    mul-float/2addr v0, v4

    sub-float/2addr v0, v2

    const/high16 v2, -0x40800000    # -1.0f

    invoke-static {v0, v2, v3}, LO3/y3;->d(FFF)F

    move-result v0

    neg-float p1, p1

    div-float/2addr p1, v1

    mul-float/2addr p1, v4

    invoke-static {p1, v2, v3}, LO3/y3;->d(FFF)F

    move-result p1

    float-to-double v1, v0

    float-to-double v3, p1

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v1

    double-to-float v1, v1

    const v2, 0x3da3d70a    # 0.08f

    cmpg-float v2, v1, v2

    const v3, 0x3f5c28f6    # 0.86f

    if-gez v2, :cond_1

    const/high16 v0, -0x41000000    # -0.5f

    goto :goto_0

    :cond_1
    div-float/2addr v0, v1

    mul-float/2addr v0, v3

    :goto_0
    if-gez v2, :cond_2

    const p1, -0x40cccccd    # -0.7f

    goto :goto_1

    :cond_2
    div-float/2addr p1, v1

    mul-float/2addr p1, v3

    :goto_1
    sget v1, LN2/i;->d:F

    sub-float/2addr v0, v1

    const v2, 0x3df5c28f    # 0.12f

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    sput v0, LN2/i;->d:F

    sget v1, LN2/i;->e:F

    sub-float/2addr p1, v1

    mul-float/2addr p1, v2

    add-float/2addr p1, v1

    sput p1, LN2/i;->e:F

    sget-object p1, LN2/i;->a:Lv0/c0;

    invoke-virtual {p1}, Lv0/c0;->h()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3

    sget v0, LN2/i;->d:F

    invoke-virtual {p1, v0}, Lv0/c0;->i(F)V

    :cond_3
    sget p1, LN2/i;->e:F

    sget-object v0, LN2/i;->b:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v2

    sub-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v1

    if-lez p1, :cond_4

    sget p1, LN2/i;->e:F

    invoke-virtual {v0, p1}, Lv0/c0;->i(F)V

    :cond_4
    :goto_2
    return-void
.end method
