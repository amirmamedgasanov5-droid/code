.class public final synthetic LY/h0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 0

    .line 1
    iput p5, p0, LY/h0;->I:I

    iput-object p1, p0, LY/h0;->K:Ljava/lang/Object;

    iput-object p2, p0, LY/h0;->L:Ljava/lang/Object;

    iput-object p3, p0, LY/h0;->M:Ljava/lang/Object;

    iput p4, p0, LY/h0;->J:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>([Le1/X;LY/i0;I[I)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, LY/h0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LY/h0;->K:Ljava/lang/Object;

    iput-object p2, p0, LY/h0;->L:Ljava/lang/Object;

    iput p3, p0, LY/h0;->J:I

    iput-object p4, p0, LY/h0;->M:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    iget v0, p0, LY/h0;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LY/h0;->K:Ljava/lang/Object;

    check-cast v0, Lv0/E;

    if-eq p1, v0, :cond_2

    instance-of v0, p1, LF0/D;

    if-eqz v0, :cond_1

    iget-object v0, p0, LY/h0;->L:Ljava/lang/Object;

    check-cast v0, LD0/h;

    iget v0, v0, LD0/h;->a:I

    iget v1, p0, LY/h0;->J:I

    sub-int/2addr v0, v1

    iget-object v1, p0, LY/h0;->M:Ljava/lang/Object;

    check-cast v1, LO/D;

    invoke-virtual {v1, p1}, LO/D;->d(Ljava/lang/Object;)I

    move-result v2

    if-ltz v2, :cond_0

    iget-object v3, v1, LO/D;->c:[I

    aget v2, v3, v2

    goto :goto_0

    :cond_0
    const v2, 0x7fffffff

    :goto_0
    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v1, v0, p1}, LO/D;->h(ILjava/lang/Object;)V

    :cond_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "A derived state calculation cannot read itself"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    check-cast p1, Le1/W;

    iget-object v0, p0, LY/h0;->K:Ljava/lang/Object;

    check-cast v0, Lf0/I;

    iget v2, v0, Lf0/I;->b:I

    iget-object v1, v0, Lf0/I;->d:LK4/a;

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf0/v0;

    if-eqz v1, :cond_3

    iget-object v1, v1, Lf0/v0;->a:Lr1/J;

    :goto_1
    move-object v4, v1

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    goto :goto_1

    :goto_2
    iget-object v1, p0, LY/h0;->L:Ljava/lang/Object;

    check-cast v1, Le1/N;

    invoke-interface {v1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v1

    sget-object v3, LD1/m;->J:LD1/m;

    const/4 v7, 0x0

    if-ne v1, v3, :cond_4

    const/4 v1, 0x1

    move v5, v1

    goto :goto_3

    :cond_4
    move v5, v7

    :goto_3
    iget-object v1, p0, LY/h0;->M:Ljava/lang/Object;

    move-object v8, v1

    check-cast v8, Le1/X;

    iget v6, v8, Le1/X;->I:I

    iget-object v3, v0, Lf0/I;->c:Lw1/C;

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lf0/O;->h(Le1/W;ILw1/C;Lr1/J;ZI)LN0/c;

    move-result-object v1

    sget-object v2, LV/v0;->J:LV/v0;

    iget v3, v8, Le1/X;->I:I

    iget-object v0, v0, Lf0/I;->a:Lf0/s0;

    iget v4, p0, LY/h0;->J:I

    invoke-virtual {v0, v2, v1, v4, v3}, Lf0/s0;->a(LV/v0;LN0/c;II)V

    iget-object v0, v0, Lf0/s0;->a:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v0

    neg-float v0, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {p1, v8, v0, v7}, Le1/W;->G(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, Le1/W;

    iget-object v0, p0, LY/h0;->K:Ljava/lang/Object;

    check-cast v0, [Le1/X;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_4
    if-ge v3, v1, :cond_8

    aget-object v5, v0, v3

    add-int/lit8 v6, v4, 0x1

    invoke-static {v5}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v5}, Le1/X;->U()Ljava/lang/Object;

    move-result-object v7

    instance-of v8, v7, LY/f0;

    const/4 v9, 0x0

    if-eqz v8, :cond_5

    check-cast v7, LY/f0;

    goto :goto_5

    :cond_5
    move-object v7, v9

    :goto_5
    iget-object v8, p0, LY/h0;->L:Ljava/lang/Object;

    check-cast v8, LY/i0;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v7, :cond_6

    iget-object v9, v7, LY/f0;->c:LY/w;

    :cond_6
    iget v7, p0, LY/h0;->J:I

    if-eqz v9, :cond_7

    iget v8, v5, Le1/X;->J:I

    sub-int/2addr v7, v8

    sget-object v8, LD1/m;->I:LD1/m;

    invoke-virtual {v9, v7, v8}, LY/w;->a(ILD1/m;)I

    move-result v7

    goto :goto_6

    :cond_7
    iget v9, v5, Le1/X;->J:I

    sub-int/2addr v7, v9

    iget-object v8, v8, LY/i0;->b:LH0/g;

    invoke-virtual {v8, v2, v7}, LH0/g;->a(II)I

    move-result v7

    :goto_6
    iget-object v8, p0, LY/h0;->M:Ljava/lang/Object;

    check-cast v8, [I

    aget v4, v8, v4

    invoke-static {p1, v5, v4, v7}, Le1/W;->B(Le1/W;Le1/X;II)V

    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_4

    :cond_8
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
