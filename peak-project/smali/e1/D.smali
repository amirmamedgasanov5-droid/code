.class public final Le1/D;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/M;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Le1/M;

.field public final synthetic c:Le1/H;

.field public final synthetic d:I

.field public final synthetic e:Le1/M;


# direct methods
.method public synthetic constructor <init>(Le1/M;Le1/H;ILe1/M;I)V
    .locals 0

    iput p5, p0, Le1/D;->a:I

    iput-object p2, p0, Le1/D;->c:Le1/H;

    iput p3, p0, Le1/D;->d:I

    iput-object p4, p0, Le1/D;->e:Le1/M;

    iput-object p1, p0, Le1/D;->b:Le1/M;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Le1/D;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Le1/D;->b:Le1/M;

    invoke-interface {v0}, Le1/M;->a()I

    move-result v0

    return v0

    :pswitch_0
    iget-object v0, p0, Le1/D;->b:Le1/M;

    invoke-interface {v0}, Le1/M;->a()I

    move-result v0

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b()I
    .locals 1

    iget v0, p0, Le1/D;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Le1/D;->b:Le1/M;

    invoke-interface {v0}, Le1/M;->b()I

    move-result v0

    return v0

    :pswitch_0
    iget-object v0, p0, Le1/D;->b:Le1/M;

    invoke-interface {v0}, Le1/M;->b()I

    move-result v0

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final c()Ljava/util/Map;
    .locals 1

    iget v0, p0, Le1/D;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Le1/D;->b:Le1/M;

    invoke-interface {v0}, Le1/M;->c()Ljava/util/Map;

    move-result-object v0

    return-object v0

    :pswitch_0
    iget-object v0, p0, Le1/D;->b:Le1/M;

    invoke-interface {v0}, Le1/M;->c()Ljava/util/Map;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final d()V
    .locals 15

    iget v0, p0, Le1/D;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Le1/D;->c:Le1/H;

    iget v1, p0, Le1/D;->d:I

    iput v1, v0, Le1/H;->L:I

    iget-object v1, p0, Le1/D;->e:Le1/M;

    invoke-interface {v1}, Le1/M;->d()V

    iget v1, v0, Le1/H;->L:I

    invoke-virtual {v0, v1}, Le1/H;->b(I)V

    return-void

    :pswitch_0
    iget-object v0, p0, Le1/D;->c:Le1/H;

    iget v1, p0, Le1/D;->d:I

    iput v1, v0, Le1/H;->M:I

    iget-object v1, p0, Le1/D;->e:Le1/M;

    invoke-interface {v1}, Le1/M;->d()V

    iget-object v1, v0, Le1/H;->T:LO/L;

    iget-object v2, v1, LO/L;->a:[J

    array-length v3, v2

    add-int/lit8 v3, v3, -0x2

    if-ltz v3, :cond_4

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    aget-wide v6, v2, v5

    not-long v8, v6

    const/4 v10, 0x7

    shl-long/2addr v8, v10

    and-long/2addr v8, v6

    const-wide v10, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v8, v10

    cmp-long v8, v8, v10

    if-eqz v8, :cond_3

    sub-int v8, v5, v3

    not-int v8, v8

    ushr-int/lit8 v8, v8, 0x1f

    const/16 v9, 0x8

    rsub-int/lit8 v8, v8, 0x8

    move v10, v4

    :goto_1
    if-ge v10, v8, :cond_2

    const-wide/16 v11, 0xff

    and-long/2addr v11, v6

    const-wide/16 v13, 0x80

    cmp-long v11, v11, v13

    if-gez v11, :cond_1

    shl-int/lit8 v11, v5, 0x3

    add-int/2addr v11, v10

    iget-object v12, v1, LO/L;->b:[Ljava/lang/Object;

    aget-object v12, v12, v11

    iget-object v13, v1, LO/L;->c:[Ljava/lang/Object;

    aget-object v13, v13, v11

    check-cast v13, Le1/f0;

    iget-object v14, v0, Le1/H;->U:Lx0/b;

    invoke-virtual {v14, v12}, Lx0/b;->j(Ljava/lang/Object;)I

    move-result v12

    if-ltz v12, :cond_0

    iget v14, v0, Le1/H;->M:I

    if-lt v12, v14, :cond_1

    :cond_0
    invoke-interface {v13}, Le1/f0;->a()V

    invoke-virtual {v1, v11}, LO/L;->l(I)Ljava/lang/Object;

    :cond_1
    shr-long/2addr v6, v9

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_2
    if-ne v8, v9, :cond_4

    :cond_3
    if-eq v5, v3, :cond_4

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final e()LK4/c;
    .locals 1

    iget v0, p0, Le1/D;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Le1/D;->b:Le1/M;

    invoke-interface {v0}, Le1/M;->e()LK4/c;

    move-result-object v0

    return-object v0

    :pswitch_0
    iget-object v0, p0, Le1/D;->b:Le1/M;

    invoke-interface {v0}, Le1/M;->e()LK4/c;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
