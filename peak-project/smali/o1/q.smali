.class public final Lo1/q;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lg1/I;

.field public final b:Lo1/d;

.field public final c:LO/y;

.field public final d:LO/H;


# direct methods
.method public constructor <init>(Lg1/I;Lo1/d;LO/y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo1/q;->a:Lg1/I;

    iput-object p2, p0, Lo1/q;->b:Lo1/d;

    iput-object p3, p0, Lo1/q;->c:LO/y;

    new-instance p1, LO/H;

    const/4 p2, 0x2

    invoke-direct {p1, p2}, LO/H;-><init>(I)V

    iput-object p1, p0, Lo1/q;->d:LO/H;

    return-void
.end method


# virtual methods
.method public final a()Lo1/o;
    .locals 5

    new-instance v0, Lo1/j;

    invoke-direct {v0}, Lo1/j;-><init>()V

    new-instance v1, Lo1/o;

    const/4 v2, 0x0

    iget-object v3, p0, Lo1/q;->b:Lo1/d;

    iget-object v4, p0, Lo1/q;->a:Lg1/I;

    invoke-direct {v1, v3, v2, v4, v0}, Lo1/o;-><init>(LH0/p;ZLg1/I;Lo1/j;)V

    return-object v1
.end method

.method public final b(Lg1/I;Lo1/j;)V
    .locals 13

    iget-object v0, p0, Lo1/q;->d:LO/H;

    iget-object v1, v0, LO/H;->a:[Ljava/lang/Object;

    iget v0, v0, LO/H;->b:I

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_b

    aget-object v4, v1, v3

    check-cast v4, LI0/d;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Lg1/I;->w()Lo1/j;

    move-result-object v5

    iget v6, p1, Lg1/I;->J:I

    const/4 v7, 0x0

    if-eqz p2, :cond_1

    sget-object v8, Lo1/t;->C:Lo1/w;

    iget-object v9, p2, Lo1/j;->I:LO/L;

    invoke-virtual {v9, v8}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_0

    move-object v8, v7

    :cond_0
    check-cast v8, Lr1/g;

    if-eqz v8, :cond_1

    iget-object v8, v8, Lr1/g;->J:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v8, v7

    :goto_1
    if-eqz v5, :cond_3

    sget-object v9, Lo1/t;->C:Lo1/w;

    iget-object v10, v5, Lo1/j;->I:LO/L;

    invoke-virtual {v10, v9}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_2

    move-object v9, v7

    :cond_2
    check-cast v9, Lr1/g;

    if-eqz v9, :cond_3

    iget-object v7, v9, Lr1/g;->J:Ljava/lang/String;

    :cond_3
    const/4 v9, 0x1

    if-eq v8, v7, :cond_6

    iget-object v10, v4, LI0/d;->c:Lh1/v;

    iget-object v11, v4, LI0/d;->a:Lh4/c;

    if-nez v8, :cond_4

    invoke-virtual {v11, v10, v6, v9}, Lh4/c;->p(Landroid/view/View;IZ)V

    goto :goto_2

    :cond_4
    if-nez v7, :cond_5

    invoke-virtual {v11, v10, v6, v2}, Lh4/c;->p(Landroid/view/View;IZ)V

    goto :goto_2

    :cond_5
    sget-object v8, Lo1/t;->q:Lo1/w;

    invoke-static {v5, v8}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LI0/e;

    sget-object v12, LI0/l;->a:LI0/e;

    invoke-static {v8, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-virtual {v7}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/view/autofill/AutofillValue;->forText(Ljava/lang/CharSequence;)Landroid/view/autofill/AutofillValue;

    move-result-object v7

    iget-object v8, v11, Lh4/c;->J:Ljava/lang/Object;

    check-cast v8, Landroid/view/autofill/AutofillManager;

    invoke-virtual {v8, v10, v6, v7}, Landroid/view/autofill/AutofillManager;->notifyValueChanged(Landroid/view/View;ILandroid/view/autofill/AutofillValue;)V

    :cond_6
    :goto_2
    if-eqz p2, :cond_7

    sget-object v7, Lo1/t;->p:Lo1/w;

    iget-object v8, p2, Lo1/j;->I:LO/L;

    invoke-virtual {v8, v7}, LO/L;->b(Ljava/lang/Object;)Z

    move-result v7

    if-ne v7, v9, :cond_7

    move v7, v9

    goto :goto_3

    :cond_7
    move v7, v2

    :goto_3
    if-eqz v5, :cond_8

    sget-object v8, Lo1/t;->p:Lo1/w;

    iget-object v5, v5, Lo1/j;->I:LO/L;

    invoke-virtual {v5, v8}, LO/L;->b(Ljava/lang/Object;)Z

    move-result v5

    if-ne v5, v9, :cond_8

    goto :goto_4

    :cond_8
    move v9, v2

    :goto_4
    if-eq v7, v9, :cond_a

    iget-object v4, v4, LI0/d;->h:LO/z;

    if-eqz v9, :cond_9

    invoke-virtual {v4, v6}, LO/z;->a(I)Z

    goto :goto_5

    :cond_9
    invoke-virtual {v4, v6}, LO/z;->e(I)Z

    :cond_a
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_b
    return-void
.end method
