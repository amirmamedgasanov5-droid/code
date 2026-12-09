.class public final LV/g;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LV/z1;

.field public final synthetic P:LV/i;

.field public final synthetic Q:LV/c;

.field public final synthetic R:LU4/Y;


# direct methods
.method public constructor <init>(LV/z1;LV/i;LV/c;LU4/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/g;->O:LV/z1;

    iput-object p2, p0, LV/g;->P:LV/i;

    iput-object p3, p0, LV/g;->Q:LV/c;

    iput-object p4, p0, LV/g;->R:LU4/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance v6, LV/g;

    iget-object v3, p0, LV/g;->Q:LV/c;

    iget-object v4, p0, LV/g;->R:LU4/Y;

    iget-object v1, p0, LV/g;->O:LV/z1;

    iget-object v2, p0, LV/g;->P:LV/i;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LV/g;-><init>(LV/z1;LV/i;LV/c;LU4/Y;LB4/d;)V

    iput-object p2, v6, LV/g;->N:Ljava/lang/Object;

    return-object v6
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/g;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV/g;->N:Ljava/lang/Object;

    check-cast p1, LV/U0;

    iget-object v1, p0, LV/g;->P:LV/i;

    iget-object v3, p0, LV/g;->Q:LV/c;

    invoke-static {v1, v3}, LV/i;->k1(LV/i;LV/c;)F

    move-result v4

    iget-object v5, p0, LV/g;->O:LV/z1;

    iput v4, v5, LV/z1;->e:F

    new-instance v4, LE0/f;

    iget-object v6, p0, LV/g;->R:LU4/Y;

    invoke-direct {v4, v1, v5, v6, p1}, LE0/f;-><init>(LV/i;LV/z1;LU4/Y;LV/U0;)V

    new-instance p1, LL2/o;

    const/4 v6, 0x1

    invoke-direct {p1, v1, v5, v3, v6}, LL2/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput v2, p0, LV/g;->M:I

    invoke-virtual {v5, v4, p1, p0}, LV/z1;->a(LE0/f;LL2/o;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LV/U0;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/g;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/g;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/g;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
