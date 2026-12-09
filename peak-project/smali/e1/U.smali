.class public final Le1/U;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/y;


# instance fields
.field public W:LK4/c;

.field public X:J


# virtual methods
.method public final Z0()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final a0(J)V
    .locals 2

    iget-wide v0, p0, Le1/U;->X:J

    invoke-static {v0, v1, p1, p2}, LD1/l;->a(JJ)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Le1/U;->W:LK4/c;

    new-instance v1, LD1/l;

    invoke-direct {v1, p1, p2}, LD1/l;-><init>(J)V

    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iput-wide p1, p0, Le1/U;->X:J

    :cond_0
    return-void
.end method
