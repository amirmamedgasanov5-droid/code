.class public final Lo0/d;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LV/m0;

.field public final synthetic P:Lo0/e;

.field public final synthetic Q:Lo0/r;


# direct methods
.method public constructor <init>(LV/m0;Lo0/e;Lo0/r;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lo0/d;->O:LV/m0;

    iput-object p2, p0, Lo0/d;->P:Lo0/e;

    iput-object p3, p0, Lo0/d;->Q:Lo0/r;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 4

    new-instance v0, Lo0/d;

    iget-object v1, p0, Lo0/d;->Q:Lo0/r;

    iget-object v2, p0, Lo0/d;->O:LV/m0;

    iget-object v3, p0, Lo0/d;->P:Lo0/e;

    invoke-direct {v0, v2, v3, v1, p1}, Lo0/d;-><init>(LV/m0;Lo0/e;Lo0/r;LB4/d;)V

    iput-object p2, v0, Lo0/d;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lo0/d;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-eq v1, v2, :cond_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lo0/d;->N:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, Lh1/S;

    new-instance p1, Lo0/c;

    iget-object v5, p0, Lo0/d;->O:LV/m0;

    iget-object v6, p0, Lo0/d;->P:Lo0/e;

    iget-object v7, p0, Lo0/d;->Q:Lo0/r;

    const/4 v8, 0x0

    move-object v3, p1

    invoke-direct/range {v3 .. v8}, Lo0/c;-><init>(Lh1/S;LV/m0;Lo0/e;Lo0/r;LB4/d;)V

    iput v2, p0, Lo0/d;->M:I

    invoke-static {p1, p0}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lh1/S;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lo0/d;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lo0/d;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lo0/d;->h(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method
