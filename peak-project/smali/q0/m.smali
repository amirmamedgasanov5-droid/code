.class public final Lq0/m;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:Lq0/r;

.field public final synthetic P:Ljava/lang/String;

.field public final synthetic Q:J


# direct methods
.method public constructor <init>(Lq0/r;Ljava/lang/String;JLB4/d;)V
    .locals 0

    iput-object p1, p0, Lq0/m;->O:Lq0/r;

    iput-object p2, p0, Lq0/m;->P:Ljava/lang/String;

    iput-wide p3, p0, Lq0/m;->Q:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance v6, Lq0/m;

    iget-wide v3, p0, Lq0/m;->Q:J

    iget-object v1, p0, Lq0/m;->O:Lq0/r;

    iget-object v2, p0, Lq0/m;->P:Ljava/lang/String;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lq0/m;-><init>(Lq0/r;Ljava/lang/String;JLB4/d;)V

    iput-object p2, v6, Lq0/m;->N:Ljava/lang/Object;

    return-object v6
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lq0/m;->M:I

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

    iget-object p1, p0, Lq0/m;->N:Ljava/lang/Object;

    move-object v7, p1

    check-cast v7, Landroid/view/textclassifier/TextClassifier;

    iput v2, p0, Lq0/m;->M:I

    iget-object v4, p0, Lq0/m;->P:Ljava/lang/String;

    iget-wide v5, p0, Lq0/m;->Q:J

    iget-object v3, p0, Lq0/m;->O:Lq0/r;

    move-object v8, p0

    invoke-static/range {v3 .. v8}, Lq0/r;->a(Lq0/r;Ljava/lang/CharSequence;JLandroid/view/textclassifier/TextClassifier;LD4/c;)Ljava/lang/Object;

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

    check-cast p1, Landroid/view/textclassifier/TextClassifier;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lq0/m;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lq0/m;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lq0/m;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
