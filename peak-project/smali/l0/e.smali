.class public final Ll0/e;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Ll0/f;

.field public final synthetic O:Lm0/f;

.field public final synthetic P:Ll0/d;


# direct methods
.method public constructor <init>(Ll0/f;Lm0/f;Ll0/d;LB4/d;)V
    .locals 0

    iput-object p1, p0, Ll0/e;->N:Ll0/f;

    iput-object p2, p0, Ll0/e;->O:Lm0/f;

    iput-object p3, p0, Ll0/e;->P:Ll0/d;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, Ll0/e;

    iget-object v0, p0, Ll0/e;->O:Lm0/f;

    iget-object v1, p0, Ll0/e;->P:Ll0/d;

    iget-object v2, p0, Ll0/e;->N:Ll0/f;

    invoke-direct {p2, v2, v0, v1, p1}, Ll0/e;-><init>(Ll0/f;Lm0/f;Ll0/d;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Ll0/e;->M:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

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

    iget-object p1, p0, Ll0/e;->N:Ll0/f;

    iget-object p1, p1, Ll0/f;->Y:Lq0/O;

    if-eqz p1, :cond_3

    iput v3, p0, Ll0/e;->M:I

    invoke-virtual {p1, p0}, Lq0/O;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    iput v2, p0, Ll0/e;->M:I

    iget-object p1, p0, Ll0/e;->O:Lm0/f;

    iget-object v1, p0, Ll0/e;->P:Ll0/d;

    invoke-interface {p1, v1, p0}, Lm0/f;->a(Lm0/e;LD4/j;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Ll0/e;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Ll0/e;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Ll0/e;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
