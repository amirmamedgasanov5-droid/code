.class public final LX2/v;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LX2/s;

.field public final synthetic O:Lv0/d0;


# direct methods
.method public constructor <init>(LX2/s;Lv0/d0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/v;->N:LX2/s;

    iput-object p2, p0, LX2/v;->O:Lv0/d0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, LX2/v;

    iget-object v0, p0, LX2/v;->N:LX2/s;

    iget-object v1, p0, LX2/v;->O:Lv0/d0;

    invoke-direct {p2, v0, v1, p1}, LX2/v;-><init>(LX2/s;Lv0/d0;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LX2/v;->M:I

    iget-object v2, p0, LX2/v;->N:LX2/s;

    iget-object v2, v2, LX2/s;->a:Ljava/util/List;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, v3, :cond_3

    iput v3, p0, LX2/v;->M:I

    const-wide/16 v4, 0x384

    invoke-static {v4, v5, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_1
    sget-object p1, LX2/w;->a:Ljava/util/List;

    iget-object p1, p0, LX2/v;->O:Lv0/d0;

    invoke-virtual {p1}, Lv0/d0;->h()I

    move-result v1

    add-int/2addr v1, v3

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    rem-int/2addr v1, v4

    invoke-virtual {p1, v1}, Lv0/d0;->i(I)V

    goto :goto_0

    :cond_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/v;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/v;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/v;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
