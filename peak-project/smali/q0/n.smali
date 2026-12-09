.class public final Lq0/n;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Landroid/view/textclassifier/TextClassifier;

.field public final synthetic O:LD4/j;


# direct methods
.method public constructor <init>(Landroid/view/textclassifier/TextClassifier;LK4/e;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lq0/n;->N:Landroid/view/textclassifier/TextClassifier;

    check-cast p2, LD4/j;

    iput-object p2, p0, Lq0/n;->O:LD4/j;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, Lq0/n;

    iget-object v0, p0, Lq0/n;->O:LD4/j;

    iget-object v1, p0, Lq0/n;->N:Landroid/view/textclassifier/TextClassifier;

    invoke-direct {p2, v1, v0, p1}, Lq0/n;-><init>(Landroid/view/textclassifier/TextClassifier;LK4/e;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lq0/n;->M:I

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

    iget-object p1, p0, Lq0/n;->N:Landroid/view/textclassifier/TextClassifier;

    if-eqz p1, :cond_2

    iput v2, p0, Lq0/n;->M:I

    iget-object v1, p0, Lq0/n;->O:LD4/j;

    invoke-interface {v1, p1, p0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_2
    const/4 p1, 0x0

    :cond_3
    :goto_0
    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lq0/n;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lq0/n;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lq0/n;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
