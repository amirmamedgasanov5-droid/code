.class public final Lf0/r0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:Lf0/s0;

.field public final synthetic J:Z

.field public final synthetic K:LW/i;


# direct methods
.method public constructor <init>(Lf0/s0;ZLW/i;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf0/r0;->I:Lf0/s0;

    iput-boolean p2, p0, Lf0/r0;->J:Z

    iput-object p3, p0, Lf0/r0;->K:LW/i;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    check-cast p1, LH0/q;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    const p1, 0x3001dc2a

    invoke-virtual {p2, p1}, Lv0/r;->Z(I)V

    sget-object p1, Lh1/n0;->n:Lv0/U0;

    invoke-virtual {p2, p1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object p1

    sget-object p3, LD1/m;->J:LD1/m;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p1, p3, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    iget-object p3, p0, Lf0/r0;->I:Lf0/s0;

    iget-object v2, p3, Lf0/s0;->f:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LV/v0;

    sget-object v4, LV/v0;->I:LV/v0;

    if-eq v3, v4, :cond_2

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    move p1, v1

    goto :goto_2

    :cond_2
    :goto_1
    move p1, v0

    :goto_2
    invoke-virtual {p2, p3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-nez v3, :cond_3

    if-ne v4, v5, :cond_4

    :cond_3
    new-instance v4, Lf0/a;

    const/4 v3, 0x1

    invoke-direct {v4, v3, p3}, Lf0/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p2, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v4, LK4/c;

    invoke-static {v4, p2}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v5, :cond_5

    new-instance v4, LI2/h;

    const/16 v6, 0xd

    invoke-direct {v4, v3, v6}, LI2/h;-><init>(Lv0/Y;I)V

    new-instance v3, LV/r;

    invoke-direct {v3, v4}, LV/r;-><init>(LK4/c;)V

    invoke-virtual {p2, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v4, v3

    :cond_5
    check-cast v4, LV/Q0;

    invoke-virtual {p2, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {p2, p3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v3, v6

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v3, :cond_6

    if-ne v6, v5, :cond_7

    :cond_6
    new-instance v6, Lf0/q0;

    invoke-direct {v6, v4, p3}, Lf0/q0;-><init>(LV/Q0;Lf0/s0;)V

    invoke-virtual {p2, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v6, Lf0/q0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LV/v0;

    iget-boolean v3, p0, Lf0/r0;->J:Z

    if-eqz v3, :cond_8

    iget-object p3, p3, Lf0/s0;->b:Lv0/c0;

    invoke-virtual {p3}, Lv0/c0;->h()F

    move-result p3

    const/4 v3, 0x0

    cmpg-float p3, p3, v3

    if-nez p3, :cond_9

    :cond_8
    move v0, v1

    :cond_9
    iget-object p3, p0, Lf0/r0;->K:LW/i;

    invoke-static {v6, v2, v0, p1, p3}, Landroidx/compose/foundation/gestures/a;->b(Lf0/q0;LV/v0;ZZLW/i;)LH0/q;

    move-result-object p1

    invoke-virtual {p2, v1}, Lv0/r;->p(Z)V

    return-object p1
.end method
