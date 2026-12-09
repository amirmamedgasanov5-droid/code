.class public final LX4/g;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LX4/f;

.field public M:LW4/p;

.field public N:LW4/b;

.field public O:Z

.field public synthetic P:Ljava/lang/Object;

.field public Q:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LX4/g;->P:Ljava/lang/Object;

    iget p1, p0, LX4/g;->Q:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LX4/g;->Q:I

    const/4 p1, 0x0

    const/4 v0, 0x0

    invoke-static {p1, p1, v0, p0}, LX4/F;->f(LX4/f;LW4/p;ZLB4/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
