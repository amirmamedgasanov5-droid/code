.class public final Lv0/k;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:I

.field public L:I

.field public M:I

.field public N:I

.field public synthetic O:Ljava/lang/Object;

.field public final synthetic P:Lv0/l;


# direct methods
.method public constructor <init>(Lv0/l;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lv0/k;->P:Lv0/l;

    invoke-direct {p0, p2}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, Lv0/k;

    iget-object v1, p0, Lv0/k;->P:Lv0/l;

    invoke-direct {v0, v1, p1}, Lv0/k;-><init>(Lv0/l;LB4/d;)V

    iput-object p2, v0, Lv0/k;->O:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lv0/k;->N:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget v1, p0, Lv0/k;->M:I

    iget v3, p0, Lv0/k;->L:I

    iget v4, p0, Lv0/k;->K:I

    iget-object v5, p0, Lv0/k;->O:Ljava/lang/Object;

    check-cast v5, LR4/h;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lv0/k;->O:Ljava/lang/Object;

    move-object v5, p1

    check-cast v5, LR4/h;

    const/4 v1, 0x0

    move v3, v1

    move v4, v3

    :goto_0
    iget-object p1, p0, Lv0/k;->P:Lv0/l;

    iget v6, p1, Lv0/l;->L:I

    iget-object v7, p1, Lv0/l;->K:LO/x;

    iget v8, v7, LO/x;->b:I

    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-ge v4, v6, :cond_2

    add-int/lit8 v6, v4, 0x1

    invoke-virtual {v7, v4}, LO/x;->b(I)I

    move-result v8

    iget-object v9, p1, Lv0/l;->I:LO/H;

    const/16 v10, 0x20

    packed-switch v8, :pswitch_data_0

    const-string p1, "unknown op: "

    invoke-static {v8, p1}, Lk/A;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_2

    :pswitch_0
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "reuse "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v8, v1, 0x1

    iget-object p1, p1, Lv0/l;->J:LO/H;

    invoke-virtual {p1, v1}, LO/H;->e(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    move v1, v8

    goto/16 :goto_2

    :pswitch_1
    add-int/lit8 p1, v3, 0x1

    invoke-virtual {v9, v3}, LO/H;->e(I)Ljava/lang/Object;

    move-result-object v7

    const-string v8, "null cannot be cast to non-null type @[ExtensionFunctionType] kotlin.Function2<kotlin.Any?, kotlin.Any?, kotlin.Unit>"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v8, 0x2

    invoke-static {v8, v7}, Lkotlin/jvm/internal/x;->c(ILjava/lang/Object;)V

    check-cast v7, LK4/e;

    add-int/lit8 v3, v3, 0x2

    invoke-virtual {v9, p1}, LO/H;->e(I)Ljava/lang/Object;

    move-result-object p1

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "apply "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_2

    :pswitch_2
    add-int/lit8 p1, v4, 0x2

    invoke-virtual {v7, v6}, LO/x;->b(I)I

    move-result v6

    add-int/lit8 v7, v3, 0x1

    invoke-virtual {v9, v3}, LO/H;->e(I)Ljava/lang/Object;

    move-result-object v3

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "insertTopDown "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_1
    move v6, p1

    move-object p1, v3

    move v3, v7

    goto/16 :goto_2

    :pswitch_3
    add-int/lit8 p1, v4, 0x2

    invoke-virtual {v7, v6}, LO/x;->b(I)I

    move-result v6

    add-int/lit8 v7, v3, 0x1

    invoke-virtual {v9, v3}, LO/H;->e(I)Ljava/lang/Object;

    move-result-object v3

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "insertBottomUp "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :pswitch_4
    const-string p1, "clear"

    goto :goto_2

    :pswitch_5
    add-int/lit8 p1, v4, 0x2

    invoke-virtual {v7, v6}, LO/x;->b(I)I

    move-result v6

    add-int/lit8 v8, v4, 0x3

    invoke-virtual {v7, p1}, LO/x;->b(I)I

    move-result p1

    add-int/lit8 v9, v4, 0x4

    invoke-virtual {v7, v8}, LO/x;->b(I)I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v11, "move "

    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    move v6, v9

    goto :goto_2

    :pswitch_6
    add-int/lit8 p1, v4, 0x2

    invoke-virtual {v7, v6}, LO/x;->b(I)I

    move-result v6

    add-int/lit8 v8, v4, 0x3

    invoke-virtual {v7, p1}, LO/x;->b(I)I

    move-result p1

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "remove "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    move v6, v8

    goto :goto_2

    :pswitch_7
    add-int/lit8 p1, v3, 0x1

    invoke-virtual {v9, v3}, LO/H;->e(I)Ljava/lang/Object;

    move-result-object v3

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "down "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v12, v3

    move v3, p1

    move-object p1, v12

    goto :goto_2

    :pswitch_8
    const-string p1, "up"

    :goto_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object v5, p0, Lv0/k;->O:Ljava/lang/Object;

    iput v6, p0, Lv0/k;->K:I

    iput v3, p0, Lv0/k;->L:I

    iput v1, p0, Lv0/k;->M:I

    iput v2, p0, Lv0/k;->N:I

    invoke-virtual {v5, p0, p1}, LR4/h;->b(LB4/d;Ljava/lang/Object;)V

    return-object v0

    :cond_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LR4/h;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lv0/k;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lv0/k;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lv0/k;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
