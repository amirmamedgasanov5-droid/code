.class public final Lq0/r;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LB4/i;

.field public final b:Landroid/content/Context;

.field public final c:Lq0/u;

.field public final d:Ly1/b;

.field public final e:Lc5/d;

.field public f:Landroid/view/textclassifier/TextClassifier;

.field public final g:Lv0/g0;

.field public final h:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LB4/i;Landroid/content/Context;Lq0/u;Ly1/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/r;->a:LB4/i;

    iput-object p2, p0, Lq0/r;->b:Landroid/content/Context;

    iput-object p3, p0, Lq0/r;->c:Lq0/u;

    iput-object p4, p0, Lq0/r;->d:Ly1/b;

    invoke-static {}, Lc5/e;->a()Lc5/d;

    move-result-object p1

    iput-object p1, p0, Lq0/r;->e:Lc5/d;

    const/4 p1, 0x0

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Lq0/r;->g:Lv0/g0;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/r;->h:Ljava/lang/Object;

    return-void
.end method

.method public static final a(Lq0/r;Ljava/lang/CharSequence;JLandroid/view/textclassifier/TextClassifier;LD4/c;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p5

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v1, Lq0/l;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lq0/l;

    iget v3, v2, Lq0/l;->R:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lq0/l;->R:I

    goto :goto_0

    :cond_0
    new-instance v2, Lq0/l;

    invoke-direct {v2, v0, v1}, Lq0/l;-><init>(Lq0/r;LD4/c;)V

    :goto_0
    iget-object v1, v2, Lq0/l;->P:Ljava/lang/Object;

    sget-object v3, LC4/a;->I:LC4/a;

    iget v4, v2, Lq0/l;->R:I

    sget-object v5, Lx4/n;->a:Lx4/n;

    const/4 v6, 0x1

    iget-object v7, v0, Lq0/r;->g:Lv0/g0;

    iget-object v8, v0, Lq0/r;->e:Lc5/d;

    const/4 v9, 0x2

    const/4 v10, 0x0

    if-eqz v4, :cond_3

    if-eq v4, v6, :cond_2

    if-ne v4, v9, :cond_1

    iget-wide v3, v2, Lq0/l;->O:J

    iget-object v8, v2, Lq0/l;->N:Lc5/d;

    iget-object v0, v2, Lq0/l;->M:Ljava/lang/Object;

    check-cast v0, Landroid/view/textclassifier/TextClassification;

    iget-object v2, v2, Lq0/l;->L:Ljava/lang/CharSequence;

    invoke-static {v1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object v1, v10

    goto/16 :goto_5

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-wide v11, v2, Lq0/l;->O:J

    iget-object v4, v2, Lq0/l;->N:Lc5/d;

    iget-object v13, v2, Lq0/l;->M:Ljava/lang/Object;

    check-cast v13, Landroid/view/textclassifier/TextClassifier;

    iget-object v14, v2, Lq0/l;->L:Ljava/lang/CharSequence;

    invoke-static {v1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {v1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v1, p1

    iput-object v1, v2, Lq0/l;->L:Ljava/lang/CharSequence;

    move-object/from16 v4, p4

    iput-object v4, v2, Lq0/l;->M:Ljava/lang/Object;

    iput-object v8, v2, Lq0/l;->N:Lc5/d;

    move-wide/from16 v11, p2

    iput-wide v11, v2, Lq0/l;->O:J

    iput v6, v2, Lq0/l;->R:I

    invoke-virtual {v8, v10, v2}, Lc5/d;->d(Ljava/lang/Object;LD4/c;)Ljava/lang/Object;

    move-result-object v13

    if-ne v13, v3, :cond_4

    goto/16 :goto_6

    :cond_4
    move-object v14, v1

    move-object v13, v4

    move-object v4, v8

    :goto_1
    :try_start_0
    invoke-virtual {v7}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq0/M;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_7

    :try_start_1
    sget-object v15, Lq0/s;->a:Lv0/U0;

    iget-wide v9, v1, Lq0/M;->b:J

    invoke-static {v11, v12, v9, v10}, Lr1/M;->b(JJ)Z

    move-result v9

    if-eqz v9, :cond_5

    iget-object v1, v1, Lq0/M;->a:Ljava/lang/CharSequence;

    invoke-static {v14, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_5

    move v1, v6

    goto :goto_2

    :cond_5
    const/4 v1, 0x0

    :goto_2
    if-ne v1, v6, :cond_6

    const/4 v1, 0x0

    invoke-virtual {v4, v1}, Lc5/d;->f(Ljava/lang/Object;)V

    :goto_3
    move-object v3, v5

    goto :goto_6

    :cond_6
    const/4 v1, 0x0

    goto :goto_4

    :catchall_0
    move-exception v0

    const/4 v1, 0x0

    goto :goto_7

    :cond_7
    move-object v1, v10

    :goto_4
    invoke-virtual {v4, v1}, Lc5/d;->f(Ljava/lang/Object;)V

    invoke-static {}, Lq0/k;->l()V

    invoke-static {v11, v12}, Lr1/M;->f(J)I

    move-result v1

    invoke-static {v11, v12}, Lr1/M;->e(J)I

    move-result v4

    invoke-static {v14, v1, v4}, Lq0/k;->b(Ljava/lang/CharSequence;II)Landroid/view/textclassifier/TextClassification$Request$Builder;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lq0/r;->b()Landroid/os/LocaleList;

    move-result-object v0

    invoke-static {v1, v0}, LI0/h;->l(Landroid/view/textclassifier/TextClassification$Request$Builder;Landroid/os/LocaleList;)Landroid/view/textclassifier/TextClassification$Request$Builder;

    move-result-object v0

    invoke-static {v0}, Lq0/k;->c(Landroid/view/textclassifier/TextClassification$Request$Builder;)Landroid/view/textclassifier/TextClassification$Request;

    move-result-object v0

    invoke-static {v13, v0}, Lq0/k;->d(Landroid/view/textclassifier/TextClassifier;Landroid/view/textclassifier/TextClassification$Request;)Landroid/view/textclassifier/TextClassification;

    move-result-object v0

    iput-object v14, v2, Lq0/l;->L:Ljava/lang/CharSequence;

    iput-object v0, v2, Lq0/l;->M:Ljava/lang/Object;

    iput-object v8, v2, Lq0/l;->N:Lc5/d;

    iput-wide v11, v2, Lq0/l;->O:J

    const/4 v1, 0x2

    iput v1, v2, Lq0/l;->R:I

    const/4 v1, 0x0

    invoke-virtual {v8, v1, v2}, Lc5/d;->d(Ljava/lang/Object;LD4/c;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v3, :cond_8

    goto :goto_6

    :cond_8
    move-wide v3, v11

    move-object v2, v14

    :goto_5
    :try_start_2
    new-instance v6, Lq0/M;

    invoke-direct {v6, v2, v3, v4, v0}, Lq0/M;-><init>(Ljava/lang/CharSequence;JLandroid/view/textclassifier/TextClassification;)V

    invoke-virtual {v7, v6}, Lv0/g0;->setValue(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-virtual {v8, v1}, Lc5/d;->f(Ljava/lang/Object;)V

    goto :goto_3

    :goto_6
    return-object v3

    :catchall_1
    move-exception v0

    invoke-virtual {v8, v1}, Lc5/d;->f(Ljava/lang/Object;)V

    throw v0

    :catchall_2
    move-exception v0

    move-object v1, v10

    :goto_7
    invoke-virtual {v4, v1}, Lc5/d;->f(Ljava/lang/Object;)V

    throw v0
.end method


# virtual methods
.method public final b()Landroid/os/LocaleList;
    .locals 4

    const/4 v0, 0x0

    iget-object v1, p0, Lq0/r;->d:Ly1/b;

    if-eqz v1, :cond_1

    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v1, v3}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v1, v1, Ly1/b;->I:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ly1/a;

    iget-object v3, v3, Ly1/a;->a:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-array v0, v0, [Ljava/util/Locale;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/util/Locale;

    array-length v1, v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/util/Locale;

    new-instance v1, Landroid/os/LocaleList;

    invoke-direct {v1, v0}, Landroid/os/LocaleList;-><init>([Ljava/util/Locale;)V

    goto :goto_1

    :cond_1
    new-instance v1, Landroid/os/LocaleList;

    sget-object v2, Ly1/c;->a:LB/d;

    invoke-virtual {v2}, LB/d;->l()Ly1/b;

    move-result-object v2

    iget-object v2, v2, Ly1/b;->I:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ly1/a;

    iget-object v0, v0, Ly1/a;->a:Ljava/util/Locale;

    filled-new-array {v0}, [Ljava/util/Locale;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/LocaleList;-><init>([Ljava/util/Locale;)V

    :goto_1
    return-object v1
.end method
