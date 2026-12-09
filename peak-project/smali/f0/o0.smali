.class public final Lf0/o0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public M:I

.field public synthetic N:LV/y0;

.field public synthetic O:J

.field public final synthetic P:LU4/w;

.field public final synthetic Q:Lv0/Y;

.field public final synthetic R:LW/i;


# direct methods
.method public constructor <init>(LU4/w;Lv0/Y;LW/i;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lf0/o0;->P:LU4/w;

    iput-object p2, p0, Lf0/o0;->Q:Lv0/Y;

    iput-object p3, p0, Lf0/o0;->R:LW/i;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    check-cast p1, LV/y0;

    check-cast p2, LN0/b;

    iget-wide v0, p2, LN0/b;->a:J

    check-cast p3, LB4/d;

    new-instance p2, Lf0/o0;

    iget-object v2, p0, Lf0/o0;->P:LU4/w;

    iget-object v3, p0, Lf0/o0;->Q:Lv0/Y;

    iget-object v4, p0, Lf0/o0;->R:LW/i;

    invoke-direct {p2, v2, v3, v4, p3}, Lf0/o0;-><init>(LU4/w;Lv0/Y;LW/i;LB4/d;)V

    iput-object p1, p2, Lf0/o0;->N:LV/y0;

    iput-wide v0, p2, Lf0/o0;->O:J

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {p2, p1}, Lf0/o0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lf0/o0;->M:I

    iget-object v2, p0, Lf0/o0;->P:LU4/w;

    const/4 v3, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v5, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lf0/o0;->N:LV/y0;

    iget-wide v8, p0, Lf0/o0;->O:J

    new-instance v1, Lf0/m0;

    const/4 v11, 0x0

    iget-object v7, p0, Lf0/o0;->Q:Lv0/Y;

    iget-object v10, p0, Lf0/o0;->R:LW/i;

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lf0/m0;-><init>(Lv0/Y;JLW/i;LB4/d;)V

    invoke-static {v2, v4, v4, v1, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    iput v5, p0, Lf0/o0;->M:I

    invoke-virtual {p1, p0}, LV/y0;->y(LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    new-instance v0, Lf0/n0;

    iget-object v1, p0, Lf0/o0;->R:LW/i;

    iget-object v5, p0, Lf0/o0;->Q:Lv0/Y;

    invoke-direct {v0, v5, p1, v1, v4}, Lf0/n0;-><init>(Lv0/Y;ZLW/i;LB4/d;)V

    invoke-static {v2, v4, v4, v0, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
