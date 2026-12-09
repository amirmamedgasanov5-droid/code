.class public final LX2/r0;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LR/c;

.field public M:Ljava/lang/Float;

.field public N:LL2/j;

.field public O:LK4/c;

.field public P:Lv0/Y;

.field public Q:Lv0/Y;

.field public R:Lv0/Y;

.field public S:Lv0/T0;

.field public T:F

.field public U:F

.field public V:F

.field public synthetic W:Ljava/lang/Object;

.field public X:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    iput-object p1, p0, LX2/r0;->W:Ljava/lang/Object;

    iget p1, p0, LX2/r0;->X:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LX2/r0;->X:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v11, p0

    invoke-static/range {v0 .. v11}, LX2/s0;->d(LR/c;FFFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
