.class public Lcom/mta/tehreer/layout/style/TypeSizeSpan;
.super Landroid/text/style/MetricAffectingSpan;
.source "TypeSizeSpan.java"


# instance fields
.field private final size:F


# direct methods
.method public constructor <init>(F)V
    .locals 0

    .line 34
    invoke-direct {p0}, Landroid/text/style/MetricAffectingSpan;-><init>()V

    .line 35
    iput p1, p0, Lcom/mta/tehreer/layout/style/TypeSizeSpan;->size:F

    return-void
.end method


# virtual methods
.method public getSize()F
    .locals 1

    .line 44
    iget v0, p0, Lcom/mta/tehreer/layout/style/TypeSizeSpan;->size:F

    return v0
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 0

    return-void
.end method

.method public updateMeasureState(Landroid/text/TextPaint;)V
    .locals 0

    return-void
.end method
