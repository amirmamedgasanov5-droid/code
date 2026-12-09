.class public final Lq0/q;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:Lc5/d;

.field public N:Lq0/r;

.field public O:Ljava/lang/CharSequence;

.field public P:J

.field public Q:I

.field public synthetic R:Ljava/lang/Object;

.field public final synthetic S:Ljava/lang/CharSequence;

.field public final synthetic T:J

.field public final synthetic U:Lq0/r;


# direct methods
.method public constructor <init>(Ljava/lang/CharSequence;JLq0/r;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lq0/q;->S:Ljava/lang/CharSequence;

    iput-wide p2, p0, Lq0/q;->T:J

    iput-object p4, p0, Lq0/q;->U:Lq0/r;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance v6, Lq0/q;

    iget-wide v2, p0, Lq0/q;->T:J

    iget-object v4, p0, Lq0/q;->U:Lq0/r;

    iget-object v1, p0, Lq0/q;->S:Ljava/lang/CharSequence;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lq0/q;-><init>(Ljava/lang/CharSequence;JLq0/r;LB4/d;)V

    iput-object p2, v6, Lq0/q;->R:Ljava/lang/Object;

    return-object v6
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lq0/q;->Q:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-wide v0, p0, Lq0/q;->P:J

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-wide v0, p0, Lq0/q;->P:J

    iget-object v2, p0, Lq0/q;->O:Ljava/lang/CharSequence;

    iget-object v3, p0, Lq0/q;->N:Lq0/r;

    iget-object v5, p0, Lq0/q;->M:Lc5/d;

    iget-object v6, p0, Lq0/q;->R:Ljava/lang/Object;

    check-cast v6, Landroid/view/textclassifier/TextSelection;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lq0/q;->R:Ljava/lang/Object;

    move-object v9, p1

    check-cast v9, Landroid/view/textclassifier/TextClassifier;

    invoke-static {}, Lq0/k;->o()V

    iget-wide v5, p0, Lq0/q;->T:J

    invoke-static {v5, v6}, Lr1/M;->f(J)I

    move-result p1

    invoke-static {v5, v6}, Lr1/M;->e(J)I

    move-result v1

    iget-object v5, p0, Lq0/q;->S:Ljava/lang/CharSequence;

    invoke-static {v5, p1, v1}, Lq0/k;->i(Ljava/lang/CharSequence;II)Landroid/view/textclassifier/TextSelection$Request$Builder;

    move-result-object p1

    iget-object v1, p0, Lq0/q;->U:Lq0/r;

    invoke-virtual {v1}, Lq0/r;->b()Landroid/os/LocaleList;

    move-result-object v6

    invoke-static {p1, v6}, Lq0/k;->h(Landroid/view/textclassifier/TextSelection$Request$Builder;Landroid/os/LocaleList;)Landroid/view/textclassifier/TextSelection$Request$Builder;

    move-result-object p1

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1f

    if-lt v6, v7, :cond_3

    invoke-static {p1}, LJ0/b;->B(Landroid/view/textclassifier/TextSelection$Request$Builder;)V

    :cond_3
    invoke-static {p1}, Lq0/k;->j(Landroid/view/textclassifier/TextSelection$Request$Builder;)Landroid/view/textclassifier/TextSelection$Request;

    move-result-object p1

    invoke-static {v9, p1}, Lq0/k;->k(Landroid/view/textclassifier/TextClassifier;Landroid/view/textclassifier/TextSelection$Request;)Landroid/view/textclassifier/TextSelection;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/textclassifier/TextSelection;->getSelectionStartIndex()I

    move-result v8

    invoke-virtual {p1}, Landroid/view/textclassifier/TextSelection;->getSelectionEndIndex()I

    move-result v10

    invoke-static {v8, v10}, Lr1/D;->b(II)J

    move-result-wide v11

    if-lt v6, v7, :cond_5

    invoke-static {p1}, LJ0/b;->k(Landroid/view/textclassifier/TextSelection;)Landroid/view/textclassifier/TextClassification;

    move-result-object v6

    if-eqz v6, :cond_5

    iput-object p1, p0, Lq0/q;->R:Ljava/lang/Object;

    iget-object v2, v1, Lq0/r;->e:Lc5/d;

    iput-object v2, p0, Lq0/q;->M:Lc5/d;

    iput-object v1, p0, Lq0/q;->N:Lq0/r;

    iput-object v5, p0, Lq0/q;->O:Ljava/lang/CharSequence;

    iput-wide v11, p0, Lq0/q;->P:J

    iput v3, p0, Lq0/q;->Q:I

    invoke-virtual {v2, v4, p0}, Lc5/d;->d(Ljava/lang/Object;LD4/c;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_4

    return-object v0

    :cond_4
    move-object v6, p1

    move-object v3, v1

    move-wide v0, v11

    move-object v13, v5

    move-object v5, v2

    move-object v2, v13

    :goto_0
    :try_start_0
    new-instance p1, Lq0/M;

    invoke-static {v6}, LJ0/b;->k(Landroid/view/textclassifier/TextSelection;)Landroid/view/textclassifier/TextClassification;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-direct {p1, v2, v0, v1, v6}, Lq0/M;-><init>(Ljava/lang/CharSequence;JLandroid/view/textclassifier/TextClassification;)V

    iget-object v2, v3, Lq0/r;->g:Lv0/g0;

    invoke-virtual {v2, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v5, v4}, Lc5/d;->f(Ljava/lang/Object;)V

    goto :goto_1

    :catchall_0
    move-exception p1

    invoke-virtual {v5, v4}, Lc5/d;->f(Ljava/lang/Object;)V

    throw p1

    :cond_5
    iput-wide v11, p0, Lq0/q;->P:J

    iput v2, p0, Lq0/q;->Q:I

    iget-object v5, p0, Lq0/q;->U:Lq0/r;

    iget-object v6, p0, Lq0/q;->S:Ljava/lang/CharSequence;

    move-wide v7, v11

    move-object v10, p0

    invoke-static/range {v5 .. v10}, Lq0/r;->a(Lq0/r;Ljava/lang/CharSequence;JLandroid/view/textclassifier/TextClassifier;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    return-object v0

    :cond_6
    move-wide v0, v11

    :goto_1
    new-instance p1, Lr1/M;

    invoke-direct {p1, v0, v1}, Lr1/M;-><init>(J)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/view/textclassifier/TextClassifier;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lq0/q;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lq0/q;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lq0/q;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
