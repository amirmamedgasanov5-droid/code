.class public final LV/y;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LK4/e;

.field public M:La1/F;

.field public N:Lkotlin/jvm/internal/t;

.field public O:LP3/W7;

.field public P:La1/r;

.field public Q:F

.field public synthetic R:Ljava/lang/Object;

.field public S:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iput-object p1, p0, LV/y;->R:Ljava/lang/Object;

    iget p1, p0, LV/y;->S:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LV/y;->S:I

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, p0

    invoke-static/range {v0 .. v5}, LV/K;->b(La1/F;JILV/E;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
