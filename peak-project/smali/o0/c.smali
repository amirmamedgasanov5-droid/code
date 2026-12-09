.class public final Lo0/c;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:Lh1/S;

.field public final synthetic P:LV/m0;

.field public final synthetic Q:Lo0/e;

.field public final synthetic R:Lo0/r;


# direct methods
.method public constructor <init>(Lh1/S;LV/m0;Lo0/e;Lo0/r;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lo0/c;->O:Lh1/S;

    iput-object p2, p0, Lo0/c;->P:LV/m0;

    iput-object p3, p0, Lo0/c;->Q:Lo0/e;

    iput-object p4, p0, Lo0/c;->R:Lo0/r;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance v6, Lo0/c;

    iget-object v1, p0, Lo0/c;->O:Lh1/S;

    iget-object v2, p0, Lo0/c;->P:LV/m0;

    iget-object v3, p0, Lo0/c;->Q:Lo0/e;

    iget-object v4, p0, Lo0/c;->R:Lo0/r;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lo0/c;-><init>(Lh1/S;LV/m0;Lo0/e;Lo0/r;LB4/d;)V

    iput-object p2, v6, Lo0/c;->N:Ljava/lang/Object;

    return-object v6
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lo0/c;->M:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    iget-object v4, p0, Lo0/c;->Q:Lo0/e;

    if-eqz v1, :cond_1

    if-eq v1, v3, :cond_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_0
    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lo0/c;->N:Ljava/lang/Object;

    check-cast p1, LU4/w;

    sget-object v1, Lo0/u;->a:Lo0/t;

    iget-object v5, p0, Lo0/c;->O:Lh1/S;

    iget-object v6, v5, Lh1/S;->I:Landroid/view/View;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lo0/p;

    invoke-direct {v1, v6}, Lo0/p;-><init>(Landroid/view/View;)V

    new-instance v6, Lo0/v;

    iget-object v7, v5, Lh1/S;->I:Landroid/view/View;

    new-instance v8, Lo0/b;

    iget-object v9, p0, Lo0/c;->R:Lo0/r;

    invoke-direct {v8, v9}, Lo0/b;-><init>(Lo0/r;)V

    invoke-direct {v6, v7, v8, v1}, Lo0/v;-><init>(Landroid/view/View;Lo0/b;Lo0/p;)V

    sget-boolean v7, Ln0/c;->a:Z

    if-eqz v7, :cond_2

    new-instance v7, Lo0/a;

    invoke-direct {v7, v4, v1, v2}, Lo0/a;-><init>(Lo0/e;Lo0/p;LB4/d;)V

    const/4 v1, 0x3

    invoke-static {p1, v2, v2, v7, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_2
    iget-object p1, p0, Lo0/c;->P:LV/m0;

    if-eqz p1, :cond_3

    invoke-virtual {p1, v6}, LV/m0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    iput-object v6, v4, Lo0/e;->c:Lo0/v;

    :try_start_1
    iput v3, p0, Lo0/c;->M:I

    invoke-virtual {v5, v6, p0}, Lh1/S;->a(Lo0/v;LD4/c;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v0

    :goto_0
    iput-object v2, v4, Lo0/e;->c:Lo0/v;

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lo0/c;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lo0/c;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lo0/c;->h(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method
