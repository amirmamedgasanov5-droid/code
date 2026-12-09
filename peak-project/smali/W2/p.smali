.class public final LW2/p;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Lv0/Y;

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:Lv0/d0;


# direct methods
.method public constructor <init>(Lv0/Y;Lv0/Y;Lv0/d0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LW2/p;->N:Lv0/Y;

    iput-object p2, p0, LW2/p;->O:Lv0/Y;

    iput-object p3, p0, LW2/p;->P:Lv0/d0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, LW2/p;

    iget-object v0, p0, LW2/p;->O:Lv0/Y;

    iget-object v1, p0, LW2/p;->P:Lv0/d0;

    iget-object v2, p0, LW2/p;->N:Lv0/Y;

    invoke-direct {p2, v2, v0, v1, p1}, LW2/p;-><init>(Lv0/Y;Lv0/Y;Lv0/d0;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LW2/p;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    :cond_2
    iget-object p1, p0, LW2/p;->N:Lv0/Y;

    sget-object v1, LW2/s;->b:Le0/c;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_3

    sget-object p1, LW2/f;->O:LW2/f;

    iget-object v1, p0, LW2/p;->O:Lv0/Y;

    invoke-interface {v1, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object p1, p0, LW2/p;->P:Lv0/d0;

    invoke-virtual {p1}, Lv0/d0;->h()I

    move-result v1

    rsub-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1}, Lv0/d0;->i(I)V

    iput v2, p0, LW2/p;->M:I

    const-wide/16 v3, 0x2bc

    invoke-static {v3, v4, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LW2/p;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LW2/p;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LW2/p;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
