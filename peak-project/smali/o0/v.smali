.class public final Lo0/v;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/view/View;

.field public final b:Lo0/p;

.field public c:LK4/c;

.field public d:LK4/c;

.field public e:Lf0/T;

.field public f:Lq0/Z;

.field public g:Lh1/O0;

.field public h:Lw1/u;

.field public i:Lw1/k;

.field public final j:Ljava/util/ArrayList;

.field public final k:Ljava/lang/Object;

.field public l:Landroid/graphics/Rect;

.field public final m:Lo0/s;


# direct methods
.method public constructor <init>(Landroid/view/View;Lo0/b;Lo0/p;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo0/v;->a:Landroid/view/View;

    iput-object p3, p0, Lo0/v;->b:Lo0/p;

    new-instance p1, Lf0/i0;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Lf0/i0;-><init>(I)V

    iput-object p1, p0, Lo0/v;->c:LK4/c;

    new-instance p1, Lf0/i0;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Lf0/i0;-><init>(I)V

    iput-object p1, p0, Lo0/v;->d:LK4/c;

    new-instance p1, Lw1/u;

    sget-wide v0, Lr1/M;->b:J

    const/4 v2, 0x4

    const-string v3, ""

    invoke-direct {p1, v2, v0, v1, v3}, Lw1/u;-><init>(IJLjava/lang/String;)V

    iput-object p1, p0, Lo0/v;->h:Lw1/u;

    sget-object p1, Lw1/k;->g:Lw1/k;

    iput-object p1, p0, Lo0/v;->i:Lw1/k;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lo0/v;->j:Ljava/util/ArrayList;

    sget-object p1, Lx4/e;->I:Lx4/e;

    new-instance v0, LA2/e;

    const/16 v1, 0x1b

    invoke-direct {v0, v1, p0}, LA2/e;-><init>(ILjava/lang/Object;)V

    invoke-static {p1, v0}, LP3/f5;->a(Lx4/e;LK4/a;)Lx4/d;

    move-result-object p1

    iput-object p1, p0, Lo0/v;->k:Ljava/lang/Object;

    new-instance p1, Lo0/s;

    invoke-direct {p1, p2, p3}, Lo0/s;-><init>(Lo0/b;Lo0/p;)V

    iput-object p1, p0, Lo0/v;->m:Lo0/s;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/inputmethod/EditorInfo;)Lo0/w;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x1

    iget-object v3, v0, Lo0/v;->h:Lw1/u;

    iget-object v4, v3, Lw1/u;->a:Lr1/g;

    iget-object v4, v4, Lr1/g;->J:Ljava/lang/String;

    iget-object v5, v0, Lo0/v;->i:Lw1/k;

    iget v6, v5, Lw1/k;->e:I

    invoke-static {v6, v2}, Lw1/j;->a(II)Z

    move-result v7

    const/4 v8, 0x4

    const/4 v9, 0x5

    const/4 v10, 0x7

    const/4 v11, 0x0

    const/4 v12, 0x6

    const/4 v13, 0x3

    const/4 v14, 0x2

    iget-boolean v15, v5, Lw1/k;->a:Z

    if-eqz v7, :cond_1

    if-eqz v15, :cond_0

    :goto_0
    move v6, v12

    goto :goto_1

    :cond_0
    move v6, v11

    goto :goto_1

    :cond_1
    invoke-static {v6, v11}, Lw1/j;->a(II)Z

    move-result v7

    if-eqz v7, :cond_2

    move v6, v2

    goto :goto_1

    :cond_2
    invoke-static {v6, v14}, Lw1/j;->a(II)Z

    move-result v7

    if-eqz v7, :cond_3

    move v6, v14

    goto :goto_1

    :cond_3
    invoke-static {v6, v12}, Lw1/j;->a(II)Z

    move-result v7

    if-eqz v7, :cond_4

    move v6, v9

    goto :goto_1

    :cond_4
    invoke-static {v6, v9}, Lw1/j;->a(II)Z

    move-result v7

    if-eqz v7, :cond_5

    move v6, v10

    goto :goto_1

    :cond_5
    invoke-static {v6, v13}, Lw1/j;->a(II)Z

    move-result v7

    if-eqz v7, :cond_6

    move v6, v13

    goto :goto_1

    :cond_6
    invoke-static {v6, v8}, Lw1/j;->a(II)Z

    move-result v7

    if-eqz v7, :cond_7

    move v6, v8

    goto :goto_1

    :cond_7
    invoke-static {v6, v10}, Lw1/j;->a(II)Z

    move-result v6

    if-eqz v6, :cond_1e

    goto :goto_0

    :goto_1
    iput v6, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    sget-object v6, Ly1/b;->K:Ly1/b;

    iget-object v7, v5, Lw1/k;->f:Ly1/b;

    invoke-static {v7, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    const/4 v6, 0x0

    iput-object v6, v1, Landroid/view/inputmethod/EditorInfo;->hintLocales:Landroid/os/LocaleList;

    goto :goto_3

    :cond_8
    new-instance v6, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v7, v10}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v6, v10}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v7, v7, Ly1/b;->I:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_9

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ly1/a;

    iget-object v10, v10, Ly1/a;->a:Ljava/util/Locale;

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_9
    new-array v7, v11, [Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/util/Locale;

    array-length v7, v6

    invoke-static {v6, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/util/Locale;

    new-instance v7, Landroid/os/LocaleList;

    invoke-direct {v7, v6}, Landroid/os/LocaleList;-><init>([Ljava/util/Locale;)V

    iput-object v7, v1, Landroid/view/inputmethod/EditorInfo;->hintLocales:Landroid/os/LocaleList;

    :goto_3
    iget v6, v5, Lw1/k;->d:I

    invoke-static {v6, v2}, Lw1/m;->a(II)Z

    move-result v7

    const/16 v10, 0x8

    if-eqz v7, :cond_a

    :goto_4
    move v7, v2

    goto :goto_5

    :cond_a
    invoke-static {v6, v14}, Lw1/m;->a(II)Z

    move-result v7

    if-eqz v7, :cond_b

    iget v7, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    const/high16 v8, -0x80000000

    or-int/2addr v7, v8

    iput v7, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    goto :goto_4

    :cond_b
    invoke-static {v6, v13}, Lw1/m;->a(II)Z

    move-result v7

    if-eqz v7, :cond_c

    move v7, v14

    goto :goto_5

    :cond_c
    invoke-static {v6, v8}, Lw1/m;->a(II)Z

    move-result v7

    if-eqz v7, :cond_d

    move v7, v13

    goto :goto_5

    :cond_d
    invoke-static {v6, v9}, Lw1/m;->a(II)Z

    move-result v7

    if-eqz v7, :cond_e

    const/16 v7, 0x11

    goto :goto_5

    :cond_e
    invoke-static {v6, v12}, Lw1/m;->a(II)Z

    move-result v7

    if-eqz v7, :cond_f

    const/16 v7, 0x21

    goto :goto_5

    :cond_f
    const/4 v7, 0x7

    invoke-static {v6, v7}, Lw1/m;->a(II)Z

    move-result v8

    if-eqz v8, :cond_10

    const/16 v7, 0x81

    goto :goto_5

    :cond_10
    invoke-static {v6, v10}, Lw1/m;->a(II)Z

    move-result v7

    if-eqz v7, :cond_11

    const/16 v7, 0x12

    goto :goto_5

    :cond_11
    const/16 v7, 0x9

    invoke-static {v6, v7}, Lw1/m;->a(II)Z

    move-result v7

    if-eqz v7, :cond_1d

    const/16 v7, 0x2002

    :goto_5
    iput v7, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    if-nez v15, :cond_12

    and-int/lit8 v8, v7, 0x1

    if-ne v8, v2, :cond_12

    const/high16 v8, 0x20000

    or-int/2addr v7, v8

    iput v7, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    iget v7, v5, Lw1/k;->e:I

    invoke-static {v7, v2}, Lw1/j;->a(II)Z

    move-result v7

    if-eqz v7, :cond_12

    iget v7, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    const/high16 v8, 0x40000000    # 2.0f

    or-int/2addr v7, v8

    iput v7, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    :cond_12
    iget v7, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    and-int/2addr v7, v2

    if-ne v7, v2, :cond_16

    iget v7, v5, Lw1/k;->b:I

    invoke-static {v7, v2}, Lw1/l;->a(II)Z

    move-result v8

    if-eqz v8, :cond_13

    iget v7, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/lit16 v7, v7, 0x1000

    iput v7, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_6

    :cond_13
    invoke-static {v7, v14}, Lw1/l;->a(II)Z

    move-result v8

    if-eqz v8, :cond_14

    iget v7, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/lit16 v7, v7, 0x2000

    iput v7, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_6

    :cond_14
    invoke-static {v7, v13}, Lw1/l;->a(II)Z

    move-result v7

    if-eqz v7, :cond_15

    iget v7, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/lit16 v7, v7, 0x4000

    iput v7, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    :cond_15
    :goto_6
    iget-boolean v5, v5, Lw1/k;->c:Z

    if-eqz v5, :cond_16

    iget v5, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const v7, 0x8000

    or-int/2addr v5, v7

    iput v5, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    :cond_16
    sget v5, Lr1/M;->c:I

    iget-wide v7, v3, Lw1/u;->b:J

    const/16 v3, 0x20

    shr-long v12, v7, v3

    long-to-int v3, v12

    iput v3, v1, Landroid/view/inputmethod/EditorInfo;->initialSelStart:I

    const-wide v12, 0xffffffffL

    and-long/2addr v7, v12

    long-to-int v3, v7

    iput v3, v1, Landroid/view/inputmethod/EditorInfo;->initialSelEnd:I

    invoke-static {v1, v4}, LO3/e4;->a(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;)V

    iget v3, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    const/high16 v4, 0x2000000

    or-int/2addr v3, v4

    iput v3, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    sget-boolean v3, Ln0/c;->a:Z

    const-string v4, "androidx.core.view.inputmethod.EditorInfoCompat.STYLUS_HANDWRITING_ENABLED"

    if-eqz v3, :cond_19

    const/4 v3, 0x7

    invoke-static {v6, v3}, Lw1/m;->a(II)Z

    move-result v3

    if-nez v3, :cond_19

    invoke-static {v6, v10}, Lw1/m;->a(II)Z

    move-result v3

    if-nez v3, :cond_19

    invoke-static {}, LQ1/a;->c()Z

    move-result v3

    if-eqz v3, :cond_17

    invoke-static {v1, v2}, LX1/a;->b(Landroid/view/inputmethod/EditorInfo;Z)V

    :cond_17
    iget-object v3, v1, Landroid/view/inputmethod/EditorInfo;->extras:Landroid/os/Bundle;

    if-nez v3, :cond_18

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    iput-object v3, v1, Landroid/view/inputmethod/EditorInfo;->extras:Landroid/os/Bundle;

    :cond_18
    iget-object v3, v1, Landroid/view/inputmethod/EditorInfo;->extras:Landroid/os/Bundle;

    invoke-virtual {v3, v4, v2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-static {}, LO0/x;->o()Ljava/lang/Class;

    move-result-object v5

    invoke-static {}, LO0/x;->D()Ljava/lang/Class;

    move-result-object v6

    invoke-static {}, LO0/x;->z()Ljava/lang/Class;

    move-result-object v7

    invoke-static {}, LO0/x;->C()Ljava/lang/Class;

    move-result-object v8

    invoke-static {}, Lo0/m;->q()Ljava/lang/Class;

    move-result-object v9

    invoke-static {}, Lo0/m;->x()Ljava/lang/Class;

    move-result-object v10

    invoke-static {}, Lo0/m;->z()Ljava/lang/Class;

    move-result-object v11

    filled-new-array/range {v5 .. v11}, [Ljava/lang/Class;

    move-result-object v2

    invoke-static {v2}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-static {v1, v2}, Lo0/m;->t(Landroid/view/inputmethod/EditorInfo;Ljava/util/List;)V

    invoke-static {}, LO0/x;->o()Ljava/lang/Class;

    move-result-object v2

    invoke-static {}, LO0/x;->D()Ljava/lang/Class;

    move-result-object v3

    invoke-static {}, LO0/x;->z()Ljava/lang/Class;

    move-result-object v4

    invoke-static {}, LO0/x;->C()Ljava/lang/Class;

    move-result-object v5

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v2

    invoke-static {v2}, Ly4/z;->c([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    invoke-static {v1, v2}, LO0/x;->w(Landroid/view/inputmethod/EditorInfo;Ljava/util/Set;)V

    goto :goto_7

    :cond_19
    invoke-static {}, LQ1/a;->c()Z

    move-result v2

    if-eqz v2, :cond_1a

    invoke-static {v1, v11}, LX1/a;->b(Landroid/view/inputmethod/EditorInfo;Z)V

    :cond_1a
    iget-object v2, v1, Landroid/view/inputmethod/EditorInfo;->extras:Landroid/os/Bundle;

    if-nez v2, :cond_1b

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    iput-object v2, v1, Landroid/view/inputmethod/EditorInfo;->extras:Landroid/os/Bundle;

    :cond_1b
    iget-object v2, v1, Landroid/view/inputmethod/EditorInfo;->extras:Landroid/os/Bundle;

    invoke-virtual {v2, v4, v11}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    :goto_7
    sget-object v2, Lo0/u;->a:Lo0/t;

    invoke-static {}, Li2/i;->d()Z

    move-result v2

    if-nez v2, :cond_1c

    goto :goto_8

    :cond_1c
    invoke-static {}, Li2/i;->a()Li2/i;

    move-result-object v2

    invoke-virtual {v2, v1}, Li2/i;->i(Landroid/view/inputmethod/EditorInfo;)V

    :goto_8
    iget-object v4, v0, Lo0/v;->h:Lw1/u;

    iget-object v1, v0, Lo0/v;->i:Lw1/k;

    iget-boolean v6, v1, Lw1/k;->c:Z

    new-instance v5, Lh4/c;

    const/16 v1, 0x1b

    invoke-direct {v5, v1, v0}, Lh4/c;-><init>(ILjava/lang/Object;)V

    iget-object v7, v0, Lo0/v;->e:Lf0/T;

    iget-object v8, v0, Lo0/v;->f:Lq0/Z;

    iget-object v9, v0, Lo0/v;->g:Lh1/O0;

    new-instance v1, Lo0/w;

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lo0/w;-><init>(Lw1/u;Lh4/c;ZLf0/T;Lq0/Z;Lh1/O0;)V

    iget-object v2, v0, Lo0/v;->j:Ljava/util/ArrayList;

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v1

    :cond_1d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid Keyboard Type"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1e
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "invalid ImeAction"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
