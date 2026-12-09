.class public final LX4/u;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LK4/e;

.field public M:Lkotlin/jvm/internal/u;

.field public N:LW/n;

.field public synthetic O:Ljava/lang/Object;

.field public P:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LX4/u;->O:Ljava/lang/Object;

    iget p1, p0, LX4/u;->P:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LX4/u;->P:I

    const/4 p1, 0x0

    invoke-static {p1, p1, p0}, LX4/F;->g(LX4/e;LK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
