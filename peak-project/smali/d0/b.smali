.class public final Ld0/b;
.super LT/B;
.source "SourceFile"


# instance fields
.field public s0:Z

.field public t0:LK4/c;

.field public final u0:LA2/e;


# direct methods
.method public constructor <init>(ZLW/i;ZLo1/g;LK4/c;)V
    .locals 8

    new-instance v7, Ld0/a;

    invoke-direct {v7, p5, p1}, Ld0/a;-><init>(LK4/c;Z)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p2

    move v4, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v7}, LT/B;-><init>(LW/i;LT/g0;ZZLjava/lang/String;Lo1/g;LK4/a;)V

    iput-boolean p1, p0, Ld0/b;->s0:Z

    iput-object p5, p0, Ld0/b;->t0:LK4/c;

    new-instance p1, LA2/e;

    const/16 p2, 0x13

    invoke-direct {p1, p2, p0}, LA2/e;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Ld0/b;->u0:LA2/e;

    return-void
.end method


# virtual methods
.method public final n1(Lo1/j;)V
    .locals 4

    iget-boolean v0, p0, Ld0/b;->s0:Z

    if-eqz v0, :cond_0

    sget-object v0, Lq1/a;->I:Lq1/a;

    goto :goto_0

    :cond_0
    sget-object v0, Lq1/a;->J:Lq1/a;

    :goto_0
    sget-object v1, Lo1/v;->a:[LQ4/h;

    sget-object v1, Lo1/t;->H:Lo1/w;

    sget-object v2, Lo1/v;->a:[LQ4/h;

    const/16 v3, 0x18

    aget-object v2, v2, v3

    invoke-virtual {v1, p1, v0}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    return-void
.end method
