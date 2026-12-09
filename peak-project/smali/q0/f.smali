.class public final Lq0/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:LK4/a;

.field public final synthetic J:Z


# direct methods
.method public constructor <init>(LK4/a;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/f;->I:LK4/a;

    iput-boolean p2, p0, Lq0/f;->J:Z

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    check-cast p1, LH0/q;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    const p3, -0xbba9706

    invoke-virtual {p2, p3}, Lv0/r;->Z(I)V

    sget-object p3, Lq0/h0;->a:Lv0/B;

    invoke-virtual {p2, p3}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lq0/g0;

    iget-wide v0, p3, Lq0/g0;->a:J

    invoke-virtual {p2, v0, v1}, Lv0/r;->e(J)Z

    move-result p3

    iget-object v2, p0, Lq0/f;->I:LK4/a;

    invoke-virtual {p2, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr p3, v3

    iget-boolean v3, p0, Lq0/f;->J:Z

    invoke-virtual {p2, v3}, Lv0/r;->g(Z)Z

    move-result v4

    or-int/2addr p3, v4

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez p3, :cond_0

    sget-object p3, Lv0/n;->a:Lv0/U;

    if-ne v4, p3, :cond_1

    :cond_0
    new-instance v4, LN2/e;

    invoke-direct {v4, v0, v1, v2, v3}, LN2/e;-><init>(JLK4/a;Z)V

    invoke-virtual {p2, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast v4, LK4/c;

    invoke-static {p1, v4}, Landroidx/compose/ui/draw/a;->b(LH0/q;LK4/c;)LH0/q;

    move-result-object p1

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Lv0/r;->p(Z)V

    return-object p1
.end method
