.class public final LM2/K;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LO0/P;


# instance fields
.field public final a:F

.field public final b:F


# direct methods
.method public constructor <init>(FF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LM2/K;->a:F

    iput p2, p0, LM2/K;->b:F

    return-void
.end method


# virtual methods
.method public final a(JLD1/m;LD1/c;)LO0/q;
    .locals 10

    const-string v0, "layoutDirection"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "density"

    invoke-static {p4, p3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide p3, 0xffffffffL

    and-long v0, p1, p3

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    iget v2, p0, LM2/K;->b:F

    mul-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iget v3, p0, LM2/K;->a:F

    div-float/2addr v1, v3

    const/16 v3, 0x20

    shr-long/2addr p1, v3

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    div-float/2addr p2, v2

    invoke-static {v1, p2}, LO3/y3;->b(FF)F

    move-result p2

    new-instance v1, LO0/J;

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    div-float/2addr p1, v2

    invoke-static {p2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p2

    int-to-long v4, p2

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long p1, p1

    shl-long v2, v4, v3

    and-long/2addr p1, p3

    or-long v8, v2, p1

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v4 .. v9}, LO3/Z2;->a(FFFFJ)LN0/d;

    move-result-object p1

    invoke-direct {v1, p1}, LO0/J;-><init>(LN0/d;)V

    return-object v1
.end method
