.class public final LT/G;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/p;


# instance fields
.field public final W:LW/i;

.field public X:Z

.field public Y:Z

.field public Z:Z


# direct methods
.method public constructor <init>(LW/i;)V
    .locals 0

    invoke-direct {p0}, LH0/p;-><init>()V

    iput-object p1, p0, LT/G;->W:LW/i;

    return-void
.end method


# virtual methods
.method public final c1()V
    .locals 4

    invoke-virtual {p0}, LH0/p;->Y0()LU4/w;

    move-result-object v0

    new-instance v1, LT/F;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, LT/F;-><init>(LT/G;LB4/d;)V

    const/4 v3, 0x3

    invoke-static {v0, v2, v2, v1, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    return-void
.end method

.method public final m0(Lg1/K;)V
    .locals 13

    invoke-virtual {p1}, Lg1/K;->c()V

    iget-boolean v0, p0, LT/G;->X:Z

    iget-object v1, p1, Lg1/K;->I:LQ0/b;

    if-eqz v0, :cond_0

    sget-wide v2, LO0/u;->b:J

    const v0, 0x3e99999a    # 0.3f

    invoke-static {v2, v3, v0}, LO0/u;->b(JF)J

    move-result-wide v5

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v9

    const-wide/16 v7, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x7a

    move-object v4, p1

    invoke-static/range {v4 .. v12}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, LT/G;->Y:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, LT/G;->Z:Z

    if-eqz v0, :cond_2

    :cond_1
    sget-wide v2, LO0/u;->b:J

    const v0, 0x3dcccccd    # 0.1f

    invoke-static {v2, v3, v0}, LO0/u;->b(JF)J

    move-result-wide v5

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v9

    const-wide/16 v7, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x7a

    move-object v4, p1

    invoke-static/range {v4 .. v12}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    :cond_2
    :goto_0
    return-void
.end method
