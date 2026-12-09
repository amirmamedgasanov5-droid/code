.class public final LV/J;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LK4/c;

.field public M:La1/F;

.field public N:LV/v0;

.field public O:La1/F;

.field public P:Lkotlin/jvm/internal/t;

.field public synthetic Q:Ljava/lang/Object;

.field public R:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, LV/J;->Q:Ljava/lang/Object;

    iget p1, p0, LV/J;->R:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LV/J;->R:I

    const/4 p1, 0x0

    const-wide/16 v0, 0x0

    invoke-static {p1, v0, v1, p1, p0}, LV/K;->k(La1/F;JLK4/c;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
