.class public final LW2/o;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LU4/w;

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:LW2/d;

.field public final synthetic Q:LL2/j;

.field public final synthetic R:Lv0/Y;

.field public final synthetic S:Lv0/Y;

.field public final synthetic T:Lv0/Y;

.field public final synthetic U:Lv0/d0;

.field public final synthetic V:Lv0/Y;

.field public final synthetic W:Lv0/d0;


# direct methods
.method public constructor <init>(LU4/w;Lv0/Y;LW2/d;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/d0;Lv0/Y;Lv0/d0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LW2/o;->N:LU4/w;

    iput-object p2, p0, LW2/o;->O:Lv0/Y;

    iput-object p3, p0, LW2/o;->P:LW2/d;

    iput-object p4, p0, LW2/o;->Q:LL2/j;

    iput-object p5, p0, LW2/o;->R:Lv0/Y;

    iput-object p6, p0, LW2/o;->S:Lv0/Y;

    iput-object p7, p0, LW2/o;->T:Lv0/Y;

    iput-object p8, p0, LW2/o;->U:Lv0/d0;

    iput-object p9, p0, LW2/o;->V:Lv0/Y;

    iput-object p10, p0, LW2/o;->W:Lv0/d0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p11}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 12

    new-instance p2, LW2/o;

    iget-object v7, p0, LW2/o;->T:Lv0/Y;

    iget-object v8, p0, LW2/o;->U:Lv0/d0;

    iget-object v1, p0, LW2/o;->N:LU4/w;

    iget-object v2, p0, LW2/o;->O:Lv0/Y;

    iget-object v3, p0, LW2/o;->P:LW2/d;

    iget-object v4, p0, LW2/o;->Q:LL2/j;

    iget-object v5, p0, LW2/o;->R:Lv0/Y;

    iget-object v6, p0, LW2/o;->S:Lv0/Y;

    iget-object v9, p0, LW2/o;->V:Lv0/Y;

    iget-object v10, p0, LW2/o;->W:Lv0/d0;

    move-object v0, p2

    move-object v11, p1

    invoke-direct/range {v0 .. v11}, LW2/o;-><init>(LU4/w;Lv0/Y;LW2/d;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/d0;Lv0/Y;Lv0/d0;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LW2/o;->M:I

    iget-object v12, p0, LW2/o;->T:Lv0/Y;

    const/4 v13, 0x2

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v2, :cond_1

    if-ne v1, v13, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput v2, p0, LW2/o;->M:I

    const-wide/16 v1, 0x9c4

    invoke-static {v1, v2, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    iget-object v9, p0, LW2/o;->U:Lv0/d0;

    iget-object v2, p0, LW2/o;->N:LU4/w;

    iget-object v3, p0, LW2/o;->O:Lv0/Y;

    iget-object v4, p0, LW2/o;->P:LW2/d;

    iget-object v5, p0, LW2/o;->Q:LL2/j;

    iget-object v6, p0, LW2/o;->R:Lv0/Y;

    iget-object v7, p0, LW2/o;->S:Lv0/Y;

    iget-object v10, p0, LW2/o;->V:Lv0/Y;

    iget-object v11, p0, LW2/o;->W:Lv0/d0;

    move-object v8, v12

    invoke-static/range {v2 .. v11}, LW2/s;->d(LU4/w;Lv0/Y;LW2/d;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/d0;Lv0/Y;Lv0/d0;)V

    :cond_4
    :goto_1
    sget-object p1, LN4/d;->I:LN4/c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, LN4/d;->J:LN4/a;

    invoke-virtual {p1}, LN4/d;->d()J

    move-result-wide v1

    iput v13, p0, LW2/o;->M:I

    invoke-static {v1, v2, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_2
    sget-object p1, LW2/s;->b:Le0/c;

    iget-object p1, p0, LW2/o;->R:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_4

    iget-object v9, p0, LW2/o;->U:Lv0/d0;

    iget-object v2, p0, LW2/o;->N:LU4/w;

    iget-object v3, p0, LW2/o;->O:Lv0/Y;

    iget-object v4, p0, LW2/o;->P:LW2/d;

    iget-object v5, p0, LW2/o;->Q:LL2/j;

    iget-object v6, p0, LW2/o;->R:Lv0/Y;

    iget-object v7, p0, LW2/o;->S:Lv0/Y;

    iget-object v10, p0, LW2/o;->V:Lv0/Y;

    iget-object v11, p0, LW2/o;->W:Lv0/d0;

    move-object v8, v12

    invoke-static/range {v2 .. v11}, LW2/s;->d(LU4/w;Lv0/Y;LW2/d;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/d0;Lv0/Y;Lv0/d0;)V

    goto :goto_1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LW2/o;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LW2/o;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LW2/o;->h(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method
