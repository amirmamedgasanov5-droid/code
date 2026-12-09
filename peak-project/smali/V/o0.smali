.class public final LV/o0;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LV/u0;

.field public M:Lkotlin/jvm/internal/u;

.field public N:Lkotlin/jvm/internal/r;

.field public O:LV/X0;

.field public P:Lkotlin/jvm/internal/u;

.field public synthetic Q:Ljava/lang/Object;

.field public R:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iput-object p1, p0, LV/o0;->Q:Ljava/lang/Object;

    iget p1, p0, LV/o0;->R:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LV/o0;->R:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    move-object v7, p0

    invoke-static/range {v0 .. v7}, LV/u0;->b(LV/u0;Lkotlin/jvm/internal/u;Lkotlin/jvm/internal/r;LV/X0;Lkotlin/jvm/internal/u;JLD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
