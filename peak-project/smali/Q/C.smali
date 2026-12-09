.class public final LQ/C;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, LQ/C;->I:I

    iput-object p2, p0, LQ/C;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 13

    const/4 v0, 0x1

    iget-object v1, p0, LQ/C;->J:Ljava/lang/Object;

    iget v2, p0, LQ/C;->I:I

    packed-switch v2, :pswitch_data_0

    check-cast v1, Lv0/k0;

    iget-object v2, v1, Lv0/k0;->a:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-instance v3, LO/L;

    invoke-direct {v3, v2}, LO/L;-><init>(I)V

    iget-object v1, v1, Lv0/k0;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v2, :cond_7

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lv0/Q;

    iget-object v7, v6, Lv0/Q;->b:Ljava/lang/Object;

    iget v8, v6, Lv0/Q;->a:I

    if-eqz v7, :cond_0

    new-instance v7, Lv0/P;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-object v9, v6, Lv0/Q;->b:Ljava/lang/Object;

    invoke-direct {v7, v8, v9}, Lv0/P;-><init>(Ljava/lang/Integer;Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    :goto_1
    invoke-virtual {v3, v7}, LO/L;->f(Ljava/lang/Object;)I

    move-result v8

    if-gez v8, :cond_1

    move v9, v0

    goto :goto_2

    :cond_1
    move v9, v4

    :goto_2
    if-eqz v9, :cond_2

    const/4 v10, 0x0

    goto :goto_3

    :cond_2
    iget-object v10, v3, LO/L;->c:[Ljava/lang/Object;

    aget-object v10, v10, v8

    :goto_3
    instance-of v11, v10, Ljava/util/List;

    if-eqz v11, :cond_3

    instance-of v11, v10, LL4/a;

    if-eqz v11, :cond_3

    instance-of v11, v10, LL4/c;

    :cond_3
    if-nez v10, :cond_4

    goto :goto_4

    :cond_4
    instance-of v11, v10, LO/H;

    if-eqz v11, :cond_5

    check-cast v10, LO/H;

    invoke-virtual {v10, v6}, LO/H;->a(Ljava/lang/Object;)V

    move-object v6, v10

    goto :goto_4

    :cond_5
    sget-object v11, LO/Q;->a:[Ljava/lang/Object;

    new-instance v11, LO/H;

    const/4 v12, 0x2

    invoke-direct {v11, v12}, LO/H;-><init>(I)V

    invoke-virtual {v11, v10}, LO/H;->a(Ljava/lang/Object;)V

    invoke-virtual {v11, v6}, LO/H;->a(Ljava/lang/Object;)V

    move-object v6, v11

    :goto_4
    if-eqz v9, :cond_6

    not-int v8, v8

    iget-object v9, v3, LO/L;->b:[Ljava/lang/Object;

    aput-object v7, v9, v8

    iget-object v7, v3, LO/L;->c:[Ljava/lang/Object;

    aput-object v6, v7, v8

    goto :goto_5

    :cond_6
    iget-object v7, v3, LO/L;->c:[Ljava/lang/Object;

    aput-object v6, v7, v8

    :goto_5
    add-int/2addr v5, v0

    goto :goto_0

    :cond_7
    new-instance v0, Lx0/a;

    invoke-direct {v0, v3}, Lx0/a;-><init>(LO/L;)V

    return-object v0

    :pswitch_0
    check-cast v1, LR/x0;

    invoke-virtual {v1}, LR/x0;->f()LR/s0;

    move-result-object v0

    return-object v0

    :pswitch_1
    check-cast v1, LR/x0;

    iget-object v0, v1, LR/x0;->d:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :pswitch_2
    check-cast v1, LR/x0;

    invoke-virtual {v1}, LR/x0;->f()LR/s0;

    move-result-object v0

    return-object v0

    :pswitch_3
    check-cast v1, LR/x0;

    iget-object v0, v1, LR/x0;->d:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
