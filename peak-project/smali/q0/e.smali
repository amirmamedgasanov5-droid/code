.class public final Lq0/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Lh1/O0;

.field public final synthetic J:J

.field public final synthetic K:Z

.field public final synthetic L:LH0/q;

.field public final synthetic M:Lq0/j;


# direct methods
.method public constructor <init>(Lh1/O0;JZLH0/q;Lq0/j;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/e;->I:Lh1/O0;

    iput-wide p2, p0, Lq0/e;->J:J

    iput-boolean p4, p0, Lq0/e;->K:Z

    iput-object p5, p0, Lq0/e;->L:LH0/q;

    iput-object p6, p0, Lq0/e;->M:Lq0/j;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    and-int/2addr p2, v2

    invoke-virtual {p1, p2, v0}, Lv0/r;->R(IZ)Z

    move-result p2

    if-eqz p2, :cond_1

    sget-object p2, Lh1/n0;->s:Lv0/U0;

    iget-object v0, p0, Lq0/e;->I:Lh1/O0;

    invoke-virtual {p2, v0}, Lv0/U0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object p2

    new-instance v6, Lq0/d;

    iget-object v4, p0, Lq0/e;->L:LH0/q;

    iget-object v5, p0, Lq0/e;->M:Lq0/j;

    iget-wide v1, p0, Lq0/e;->J:J

    iget-boolean v3, p0, Lq0/e;->K:Z

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lq0/d;-><init>(JZLH0/q;Lq0/j;)V

    const v0, 0x4b1ac501    # 1.0142977E7f

    invoke-static {v0, v6, p1}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/16 v1, 0x38

    invoke-static {p2, v0, p1, v1}, Lv0/b;->a(Lq/u0;LK4/e;Lv0/r;I)V

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
