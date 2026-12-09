.class public final Lv0/s0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LV2/l1;

.field public final synthetic P:Lv0/V;


# direct methods
.method public constructor <init>(LV2/l1;Lv0/V;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lv0/s0;->O:LV2/l1;

    iput-object p2, p0, Lv0/s0;->P:Lv0/V;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance v0, Lv0/s0;

    iget-object v1, p0, Lv0/s0;->O:LV2/l1;

    iget-object v2, p0, Lv0/s0;->P:Lv0/V;

    invoke-direct {v0, v1, v2, p1}, Lv0/s0;-><init>(LV2/l1;Lv0/V;LB4/d;)V

    iput-object p2, v0, Lv0/s0;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lv0/s0;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lv0/s0;->N:Ljava/lang/Object;

    check-cast p1, LU4/w;

    iput v2, p0, Lv0/s0;->M:I

    iget-object v1, p0, Lv0/s0;->O:LV2/l1;

    iget-object v2, p0, Lv0/s0;->P:Lv0/V;

    invoke-virtual {v1, p1, v2, p0}, LV2/l1;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lv0/s0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lv0/s0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lv0/s0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
