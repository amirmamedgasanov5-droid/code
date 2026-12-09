.class public final LV/r0;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:Ljava/lang/Object;

.field public L:I

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:LA2/e;


# direct methods
.method public constructor <init>(LA2/e;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/r0;->N:LA2/e;

    invoke-direct {p0, p2}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, LV/r0;

    iget-object v1, p0, LV/r0;->N:LA2/e;

    invoke-direct {v0, v1, p1}, LV/r0;-><init>(LA2/e;LB4/d;)V

    iput-object p2, v0, LV/r0;->M:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/r0;->L:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v1, p0, LV/r0;->K:Ljava/lang/Object;

    iget-object v3, p0, LV/r0;->M:Ljava/lang/Object;

    check-cast v3, LR4/h;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV/r0;->M:Ljava/lang/Object;

    check-cast p1, LR4/h;

    move-object v3, p1

    :cond_2
    iget-object p1, p0, LV/r0;->N:LA2/e;

    invoke-virtual {p1}, LA2/e;->invoke()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_3

    iput-object v3, p0, LV/r0;->M:Ljava/lang/Object;

    iput-object p1, p0, LV/r0;->K:Ljava/lang/Object;

    iput v2, p0, LV/r0;->L:I

    invoke-virtual {v3, p0, p1}, LR4/h;->b(LB4/d;Ljava/lang/Object;)V

    return-object v0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_2

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LR4/h;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/r0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/r0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/r0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
