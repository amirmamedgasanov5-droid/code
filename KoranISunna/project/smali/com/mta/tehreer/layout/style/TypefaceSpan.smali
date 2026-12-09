.class public Lcom/mta/tehreer/layout/style/TypefaceSpan;
.super Landroid/text/style/MetricAffectingSpan;
.source "TypefaceSpan.java"


# instance fields
.field private final typeface:Lcom/mta/tehreer/graphics/Typeface;


# direct methods
.method public constructor <init>(Lcom/mta/tehreer/graphics/Typeface;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Landroid/text/style/MetricAffectingSpan;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/mta/tehreer/layout/style/TypefaceSpan;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    return-void
.end method


# virtual methods
.method public getTypeface()Lcom/mta/tehreer/graphics/Typeface;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/mta/tehreer/layout/style/TypefaceSpan;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    return-object v0
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 0

    return-void
.end method

.method public updateMeasureState(Landroid/text/TextPaint;)V
    .locals 0

    return-void
.end method
