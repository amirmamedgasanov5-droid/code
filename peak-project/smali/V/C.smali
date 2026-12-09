.class public final LV/C;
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
    .locals 2

    iput-object p1, p0, LV/C;->R:Ljava/lang/Object;

    iget p1, p0, LV/C;->S:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LV/C;->S:I

    const/4 p1, 0x0

    const-wide/16 v0, 0x0

    invoke-static {p1, v0, v1, p1, p0}, LV/K;->e(La1/F;JLB4/b;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
