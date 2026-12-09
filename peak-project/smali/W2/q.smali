.class public final LW2/q;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:LW2/c;

.field public N:Lv0/d0;

.field public O:I

.field public P:I

.field public Q:I

.field public R:I

.field public S:I

.field public final synthetic T:LW2/d;

.field public final synthetic U:LL2/j;

.field public final synthetic V:Lv0/Y;

.field public final synthetic W:Lv0/Y;

.field public final synthetic X:Lv0/Y;

.field public final synthetic Y:Lv0/d0;

.field public final synthetic Z:Lv0/Y;

.field public final synthetic a0:Lv0/d0;


# direct methods
.method public constructor <init>(LW2/d;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/d0;Lv0/Y;Lv0/d0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LW2/q;->T:LW2/d;

    iput-object p2, p0, LW2/q;->U:LL2/j;

    iput-object p3, p0, LW2/q;->V:Lv0/Y;

    iput-object p4, p0, LW2/q;->W:Lv0/Y;

    iput-object p5, p0, LW2/q;->X:Lv0/Y;

    iput-object p6, p0, LW2/q;->Y:Lv0/d0;

    iput-object p7, p0, LW2/q;->Z:Lv0/Y;

    iput-object p8, p0, LW2/q;->a0:Lv0/d0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p9}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 10

    new-instance p2, LW2/q;

    iget-object v5, p0, LW2/q;->X:Lv0/Y;

    iget-object v6, p0, LW2/q;->Y:Lv0/d0;

    iget-object v1, p0, LW2/q;->T:LW2/d;

    iget-object v2, p0, LW2/q;->U:LL2/j;

    iget-object v3, p0, LW2/q;->V:Lv0/Y;

    iget-object v4, p0, LW2/q;->W:Lv0/Y;

    iget-object v7, p0, LW2/q;->Z:Lv0/Y;

    iget-object v8, p0, LW2/q;->a0:Lv0/d0;

    move-object v0, p2

    move-object v9, p1

    invoke-direct/range {v0 .. v9}, LW2/q;-><init>(LW2/d;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/d0;Lv0/Y;Lv0/d0;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 26

    move-object/from16 v0, p0

    const/4 v1, 0x1

    sget-object v2, LC4/a;->I:LC4/a;

    iget v3, v0, LW2/q;->S:I

    iget-object v4, v0, LW2/q;->X:Lv0/Y;

    iget-object v8, v0, LW2/q;->a0:Lv0/d0;

    const-string v9, ""

    const-string v10, "toLowerCase(...)"

    iget-object v11, v0, LW2/q;->Z:Lv0/Y;

    iget-object v12, v0, LW2/q;->T:LW2/d;

    iget-object v13, v0, LW2/q;->V:Lv0/Y;

    iget-object v14, v0, LW2/q;->W:Lv0/Y;

    const/4 v15, 0x3

    const/4 v6, 0x2

    if-eqz v3, :cond_3

    if-eq v3, v1, :cond_2

    if-eq v3, v6, :cond_1

    if-ne v3, v15, :cond_0

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    const/4 v1, 0x0

    goto/16 :goto_12

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget v3, v0, LW2/q;->P:I

    iget v6, v0, LW2/q;->O:I

    iget-object v7, v0, LW2/q;->N:Lv0/d0;

    iget-object v15, v0, LW2/q;->M:LW2/c;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move v5, v1

    move-object v1, v15

    move-object v15, v7

    move v7, v6

    goto/16 :goto_8

    :cond_2
    iget v3, v0, LW2/q;->R:I

    iget v6, v0, LW2/q;->Q:I

    iget v7, v0, LW2/q;->P:I

    iget v15, v0, LW2/q;->O:I

    iget-object v1, v0, LW2/q;->N:Lv0/d0;

    iget-object v5, v0, LW2/q;->M:LW2/c;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v24, v5

    move v5, v6

    move v6, v15

    const/4 v15, 0x0

    move/from16 v25, v7

    move-object v7, v1

    move v1, v3

    move/from16 v3, v25

    goto/16 :goto_7

    :cond_3
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object v1, LW2/s;->b:Le0/c;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v13, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    const/4 v1, 0x0

    invoke-interface {v14, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_4

    invoke-virtual {v12, v1}, LW2/d;->a(Ljava/lang/String;)LW2/c;

    move-result-object v1

    goto :goto_0

    :cond_4
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v5, v0, LW2/q;->Y:Lv0/d0;

    invoke-virtual {v5}, Lv0/d0;->h()I

    move-result v6

    const/4 v7, 0x1

    add-int/lit8 v15, v6, 0x1

    invoke-virtual {v5, v15}, Lv0/d0;->i(I)V

    if-eqz v3, :cond_5

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v10}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    const/4 v3, 0x0

    :goto_1
    if-nez v3, :cond_6

    move-object v3, v9

    :cond_6
    const-string v5, "pull-?up|chin|pulldown|lat "

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    const-string v7, "compile(...)"

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    sget-object v23, LW2/f;->N:LW2/f;

    if-eqz v5, :cond_7

    :goto_2
    move-object/from16 v3, v23

    goto/16 :goto_4

    :cond_7
    const-string v5, "leg ext|leg curl|hip thrust"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    sget-object v20, LW2/f;->K:LW2/f;

    if-eqz v5, :cond_8

    :goto_3
    move-object/from16 v3, v20

    goto/16 :goto_4

    :cond_8
    const-string v5, "squat|leg press|lunge|calf|step"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    sget-object v19, LW2/f;->I:LW2/f;

    if-eqz v5, :cond_9

    move-object/from16 v3, v19

    goto/16 :goto_4

    :cond_9
    const-string v5, "deadlift|rdl|row|good morning"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    sget-object v22, LW2/f;->M:LW2/f;

    if-eqz v5, :cond_a

    move-object/from16 v3, v22

    goto :goto_4

    :cond_a
    const-string v5, "shoulder|overhead|military|arnold|lateral|raise"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_b

    goto :goto_3

    :cond_b
    const-string v5, "curl|bicep|tricep|extension|hammer"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    sget-object v21, LW2/f;->L:LW2/f;

    if-eqz v5, :cond_c

    move-object/from16 v3, v21

    goto :goto_4

    :cond_c
    const-string v5, "bench|chest|fly|press|push|dip|skull"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    sget-object v18, LW2/f;->J:LW2/f;

    if-eqz v3, :cond_d

    move-object/from16 v3, v18

    goto :goto_4

    :cond_d
    filled-new-array/range {v18 .. v23}, [LW2/f;

    move-result-object v3

    invoke-static {v3}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    rem-int/lit8 v6, v6, 0x6

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v23, v3

    check-cast v23, LW2/f;

    goto/16 :goto_2

    :goto_4
    invoke-interface {v11, v3}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    if-eqz v1, :cond_e

    iget v3, v1, LW2/c;->d:I

    goto :goto_5

    :cond_e
    sget-object v3, LN4/d;->I:LN4/c;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, LN4/d;->J:LN4/a;

    invoke-virtual {v3}, LN4/d;->b()I

    move-result v3

    :goto_5
    const/16 v5, 0x8

    const/4 v6, 0x3

    invoke-static {v3, v6, v5}, LO3/y3;->e(III)I

    move-result v3

    move-object v5, v8

    const/4 v6, 0x0

    :goto_6
    if-ge v6, v3, :cond_11

    sget-object v7, LW2/s;->b:Le0/c;

    const/4 v7, 0x1

    invoke-virtual {v5, v7}, Lv0/d0;->i(I)V

    iput-object v1, v0, LW2/q;->M:LW2/c;

    iput-object v5, v0, LW2/q;->N:Lv0/d0;

    iput v3, v0, LW2/q;->O:I

    iput v6, v0, LW2/q;->P:I

    iput v6, v0, LW2/q;->Q:I

    const/4 v15, 0x0

    iput v15, v0, LW2/q;->R:I

    iput v7, v0, LW2/q;->S:I

    move-object/from16 v18, v5

    move/from16 v17, v6

    const-wide/16 v5, 0x168

    invoke-static {v5, v6, v0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v2, :cond_f

    return-object v2

    :cond_f
    move-object/from16 v24, v1

    move v6, v3

    move v1, v15

    move/from16 v3, v17

    move v5, v3

    move-object/from16 v7, v18

    :goto_7
    sget-object v17, LW2/s;->b:Le0/c;

    invoke-virtual {v7, v15}, Lv0/d0;->i(I)V

    move-object/from16 v15, v24

    iput-object v15, v0, LW2/q;->M:LW2/c;

    iput-object v7, v0, LW2/q;->N:Lv0/d0;

    iput v6, v0, LW2/q;->O:I

    iput v3, v0, LW2/q;->P:I

    iput v5, v0, LW2/q;->Q:I

    iput v1, v0, LW2/q;->R:I

    const/4 v5, 0x2

    iput v5, v0, LW2/q;->S:I

    move/from16 p1, v6

    const-wide/16 v5, 0x168

    invoke-static {v5, v6, v0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v2, :cond_10

    return-object v2

    :cond_10
    move-object v1, v15

    const/4 v5, 0x1

    move-object v15, v7

    move/from16 v7, p1

    :goto_8
    add-int/lit8 v6, v3, 0x1

    move v3, v7

    move-object v5, v15

    goto :goto_6

    :cond_11
    const/4 v5, 0x1

    sget-object v6, LW2/f;->O:LW2/f;

    sget-object v7, LW2/s;->b:Le0/c;

    invoke-interface {v11, v6}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v8, v5}, Lv0/d0;->i(I)V

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v5, "{r}"

    const-string v6, "{w}"

    if-nez v1, :cond_16

    invoke-static {}, LW2/g;->a()LP3/j5;

    move-result-object v7

    if-eqz v7, :cond_12

    iget-object v7, v7, LP3/j5;->N:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    goto :goto_9

    :cond_12
    sget-object v7, LW2/h;->f:Ljava/util/List;

    :goto_9
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_13
    :goto_a
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_14

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v15, v11

    check-cast v15, Ljava/lang/String;

    invoke-static {v15, v6}, LS4/j;->l(Ljava/lang/CharSequence;Ljava/lang/String;)Z

    move-result v16

    if-nez v16, :cond_13

    invoke-static {v15, v5}, LS4/j;->l(Ljava/lang/CharSequence;Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_13

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_14
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_18

    invoke-static {}, LW2/g;->a()LP3/j5;

    move-result-object v7

    if-eqz v7, :cond_15

    iget-object v7, v7, LP3/j5;->M:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    :goto_b
    move-object v8, v7

    goto :goto_c

    :cond_15
    sget-object v7, LW2/h;->e:Ljava/util/List;

    goto :goto_b

    :cond_16
    invoke-static {}, LW2/g;->a()LP3/j5;

    move-result-object v7

    if-eqz v7, :cond_17

    iget-object v7, v7, LP3/j5;->N:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    goto :goto_b

    :cond_17
    sget-object v7, LW2/h;->f:Ljava/util/List;

    goto :goto_b

    :cond_18
    :goto_c
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_d
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    move-object/from16 p1, v8

    iget-object v8, v12, LW2/d;->j:Ly4/j;

    if-eqz v15, :cond_1a

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    move-object/from16 v16, v9

    move-object v9, v15

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v8, v9}, Ly4/j;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_19

    invoke-virtual {v7, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_19
    move-object/from16 v8, p1

    move-object/from16 v9, v16

    goto :goto_d

    :cond_1a
    move-object/from16 v16, v9

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_1b

    move-object/from16 v7, p1

    :cond_1b
    sget-object v9, LN4/d;->I:LN4/c;

    invoke-static {v7, v9}, Ly4/l;->F(Ljava/util/List;LN4/c;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v8, v7}, Ly4/j;->addLast(Ljava/lang/Object;)V

    :goto_e
    iget v9, v8, Ly4/j;->K:I

    const/16 v11, 0x28

    if-le v9, v11, :cond_1c

    invoke-virtual {v8}, Ly4/j;->removeFirst()Ljava/lang/Object;

    goto :goto_e

    :cond_1c
    if-eqz v4, :cond_1d

    invoke-static {v4}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1d

    invoke-static {v4}, LK2/c;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1d

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v10}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_f

    :cond_1d
    const/4 v4, 0x0

    :goto_f
    if-nez v4, :cond_1e

    move-object/from16 v9, v16

    goto :goto_10

    :cond_1e
    move-object v9, v4

    :goto_10
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_1f

    const-string v4, "this"

    invoke-static {v4}, LK2/c;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :cond_1f
    const-string v4, "{e}"

    invoke-static {v7, v4, v9}, LS4/q;->h(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v1, :cond_20

    goto :goto_11

    :cond_20
    sget-object v7, LJ2/e;->a:LJ2/e;

    iget v7, v1, LW2/c;->c:F

    invoke-static {v7}, LJ2/e;->b(F)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v6, v7}, LS4/q;->h(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget v1, v1, LW2/c;->d:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v5, v1}, LS4/q;->h(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_11
    invoke-interface {v14, v4}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v1, v0, LW2/q;->U:LL2/j;

    invoke-virtual {v1}, LL2/j;->b()V

    const/4 v1, 0x0

    iput-object v1, v0, LW2/q;->M:LW2/c;

    iput-object v1, v0, LW2/q;->N:Lv0/d0;

    iput v3, v0, LW2/q;->O:I

    const/4 v3, 0x3

    iput v3, v0, LW2/q;->S:I

    const-wide/16 v3, 0x1068

    invoke-static {v3, v4, v0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_21

    return-object v2

    :cond_21
    :goto_12
    sget-object v2, LW2/s;->b:Le0/c;

    invoke-interface {v14, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v13, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LW2/q;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LW2/q;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LW2/q;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
