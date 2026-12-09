.class public final Lo0/q;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Lo0/r;

.field public final synthetic O:Lo0/d;


# direct methods
.method public constructor <init>(Lo0/r;Lo0/d;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lo0/q;->N:Lo0/r;

    iput-object p2, p0, Lo0/q;->O:Lo0/d;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, Lo0/q;

    iget-object v0, p0, Lo0/q;->O:Lo0/d;

    iget-object v1, p0, Lo0/q;->N:Lo0/r;

    invoke-direct {p2, v1, v0, p1}, Lo0/q;-><init>(Lo0/r;Lo0/d;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lo0/q;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-eq v1, v2, :cond_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput v2, p0, Lo0/q;->M:I

    iget-object p1, p0, Lo0/q;->O:Lo0/d;

    iget-object v1, p0, Lo0/q;->N:Lo0/r;

    invoke-static {v1, p1, p0}, Lh1/G0;->a(Lo0/r;Lo0/d;LD4/c;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lo0/q;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lo0/q;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lo0/q;->h(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method
