.class public final Lv1/f;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Lv1/g;

.field public final synthetic O:Lv1/F;


# direct methods
.method public constructor <init>(Lv1/g;Lv1/F;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lv1/f;->N:Lv1/g;

    iput-object p2, p0, Lv1/f;->O:Lv1/F;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, Lv1/f;

    iget-object v0, p0, Lv1/f;->N:Lv1/g;

    iget-object v1, p0, Lv1/f;->O:Lv1/F;

    invoke-direct {p2, v0, v1, p1}, Lv1/f;-><init>(Lv1/g;Lv1/F;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lv1/f;->M:I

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

    iget-object p1, p0, Lv1/f;->N:Lv1/g;

    iget-object p1, p1, Lv1/g;->M:LC3/b;

    iput v2, p0, Lv1/f;->M:I

    iget-object v1, p0, Lv1/f;->O:Lv1/F;

    invoke-virtual {p1, v1, p0}, LC3/b;->a(Lv1/F;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lv1/f;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lv1/f;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lv1/f;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
