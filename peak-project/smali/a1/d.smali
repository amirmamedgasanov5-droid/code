.class public final La1/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Le1/v;

.field public b:Z

.field public c:Z

.field public d:Z

.field public e:Z

.field public final f:LO/H;

.field public final g:La1/i;

.field public final h:LO/B;


# direct methods
.method public constructor <init>(Le1/v;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La1/d;->a:Le1/v;

    new-instance p1, LO/H;

    invoke-direct {p1}, LO/H;-><init>()V

    iput-object p1, p0, La1/d;->f:LO/H;

    new-instance p1, La1/i;

    invoke-direct {p1}, La1/i;-><init>()V

    iput-object p1, p0, La1/d;->g:La1/i;

    new-instance p1, LO/B;

    const/16 v0, 0xa

    invoke-direct {p1, v0}, LO/B;-><init>(I)V

    iput-object p1, p0, La1/d;->h:LO/B;

    return-void
.end method


# virtual methods
.method public final a(JLjava/util/List;Z)V
    .locals 17

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    iget-object v3, v0, La1/d;->g:La1/i;

    iget-object v4, v0, La1/d;->h:LO/B;

    invoke-virtual {v4}, LO/B;->a()V

    invoke-interface/range {p3 .. p3}, Ljava/util/Collection;->size()I

    move-result v5

    const/4 v6, 0x1

    move-object v10, v3

    move v9, v6

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v5, :cond_7

    move-object/from16 v11, p3

    invoke-interface {v11, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, LH0/p;

    iget-boolean v13, v12, LH0/p;->V:Z

    if-eqz v13, :cond_6

    new-instance v13, LL0/c;

    const/4 v14, 0x2

    invoke-direct {v13, v0, v14, v12}, LL0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iput-object v13, v12, LH0/p;->U:LL0/c;

    if-eqz v9, :cond_4

    iget-object v13, v10, La1/i;->a:Lx0/b;

    iget-object v14, v13, Lx0/b;->I:[Ljava/lang/Object;

    iget v13, v13, Lx0/b;->K:I

    const/4 v15, 0x0

    :goto_1
    if-ge v15, v13, :cond_1

    aget-object v16, v14, v15

    move-object/from16 v7, v16

    check-cast v7, La1/h;

    iget-object v7, v7, La1/h;->c:LH0/p;

    invoke-static {v7, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v15, v15, 0x1

    goto :goto_1

    :cond_1
    const/16 v16, 0x0

    :goto_2
    move-object/from16 v7, v16

    check-cast v7, La1/h;

    if-eqz v7, :cond_3

    iput-boolean v6, v7, La1/h;->i:Z

    iget-object v10, v7, La1/h;->d:LA0/m;

    invoke-virtual {v10, v1, v2}, LA0/m;->a(J)V

    invoke-virtual {v4, v1, v2}, LO/B;->d(J)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_2

    new-instance v10, LO/H;

    invoke-direct {v10}, LO/H;-><init>()V

    invoke-virtual {v4, v1, v2, v10}, LO/B;->f(JLjava/lang/Object;)V

    :cond_2
    check-cast v10, LO/H;

    invoke-virtual {v10, v7}, LO/H;->a(Ljava/lang/Object;)V

    :goto_3
    move-object v10, v7

    goto :goto_4

    :cond_3
    const/4 v9, 0x0

    :cond_4
    new-instance v7, La1/h;

    invoke-direct {v7, v12}, La1/h;-><init>(LH0/p;)V

    iget-object v12, v7, La1/h;->d:LA0/m;

    invoke-virtual {v12, v1, v2}, LA0/m;->a(J)V

    invoke-virtual {v4, v1, v2}, LO/B;->d(J)Ljava/lang/Object;

    move-result-object v12

    if-nez v12, :cond_5

    new-instance v12, LO/H;

    invoke-direct {v12}, LO/H;-><init>()V

    invoke-virtual {v4, v1, v2, v12}, LO/B;->f(JLjava/lang/Object;)V

    :cond_5
    check-cast v12, LO/H;

    invoke-virtual {v12, v7}, LO/H;->a(Ljava/lang/Object;)V

    iget-object v10, v10, La1/i;->a:Lx0/b;

    invoke-virtual {v10, v7}, Lx0/b;->b(Ljava/lang/Object;)V

    goto :goto_3

    :cond_6
    :goto_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_7
    if-eqz p4, :cond_c

    iget-object v1, v4, LO/B;->b:[J

    iget-object v2, v4, LO/B;->c:[Ljava/lang/Object;

    iget-object v4, v4, LO/B;->a:[J

    array-length v5, v4

    add-int/lit8 v5, v5, -0x2

    if-ltz v5, :cond_c

    const/4 v6, 0x0

    :goto_5
    aget-wide v7, v4, v6

    not-long v9, v7

    const/4 v11, 0x7

    shl-long/2addr v9, v11

    and-long/2addr v9, v7

    const-wide v11, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v9, v11

    cmp-long v9, v9, v11

    if-eqz v9, :cond_b

    sub-int v9, v6, v5

    not-int v9, v9

    ushr-int/lit8 v9, v9, 0x1f

    const/16 v10, 0x8

    rsub-int/lit8 v9, v9, 0x8

    const/4 v11, 0x0

    :goto_6
    if-ge v11, v9, :cond_a

    const-wide/16 v12, 0xff

    and-long/2addr v12, v7

    const-wide/16 v14, 0x80

    cmp-long v12, v12, v14

    if-gez v12, :cond_9

    shl-int/lit8 v12, v6, 0x3

    add-int/2addr v12, v11

    aget-wide v13, v1, v12

    aget-object v12, v2, v12

    check-cast v12, LO/H;

    iget-object v15, v3, La1/i;->a:Lx0/b;

    iget-object v10, v15, Lx0/b;->I:[Ljava/lang/Object;

    iget v15, v15, Lx0/b;->K:I

    const/4 v0, 0x0

    :goto_7
    if-ge v0, v15, :cond_8

    aget-object v16, v10, v0

    move-object/from16 p2, v1

    move-object/from16 v1, v16

    check-cast v1, La1/h;

    invoke-virtual {v1, v13, v14, v12}, La1/h;->f(JLO/H;)V

    add-int/lit8 v0, v0, 0x1

    move-object/from16 v1, p2

    goto :goto_7

    :cond_8
    move-object/from16 p2, v1

    const/16 v0, 0x8

    goto :goto_8

    :cond_9
    move-object/from16 p2, v1

    move v0, v10

    :goto_8
    shr-long/2addr v7, v0

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, p2

    move v10, v0

    move-object/from16 v0, p0

    goto :goto_6

    :cond_a
    move-object/from16 p2, v1

    move v0, v10

    if-ne v9, v0, :cond_c

    goto :goto_9

    :cond_b
    move-object/from16 p2, v1

    :goto_9
    if-eq v6, v5, :cond_c

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    goto :goto_5

    :cond_c
    return-void
.end method

.method public final b(LT3/h;Z)Z
    .locals 9

    iget-object v0, p0, La1/d;->g:La1/i;

    iget-object v1, p1, LT3/h;->K:Ljava/lang/Object;

    check-cast v1, LO/s;

    iget-object v2, p0, La1/d;->a:Le1/v;

    invoke-virtual {v0, v1, v2, p1, p2}, La1/i;->a(LO/s;Le1/v;LT3/h;Z)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, La1/d;->b:Z

    iget-object v3, v0, La1/i;->a:Lx0/b;

    iget-object v4, v3, Lx0/b;->I:[Ljava/lang/Object;

    iget v5, v3, Lx0/b;->K:I

    move v6, v2

    move v7, v6

    :goto_0
    if-ge v6, v5, :cond_3

    aget-object v8, v4, v6

    check-cast v8, La1/h;

    invoke-virtual {v8, p1, p2}, La1/h;->e(LT3/h;Z)Z

    move-result v8

    if-nez v8, :cond_2

    if-eqz v7, :cond_1

    goto :goto_1

    :cond_1
    move v7, v2

    goto :goto_2

    :cond_2
    :goto_1
    move v7, v1

    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_3
    iget-object p2, v3, Lx0/b;->I:[Ljava/lang/Object;

    iget v3, v3, Lx0/b;->K:I

    move v4, v2

    move v5, v4

    :goto_3
    if-ge v4, v3, :cond_6

    aget-object v6, p2, v4

    check-cast v6, La1/h;

    invoke-virtual {v6, p1}, La1/h;->d(LT3/h;)Z

    move-result v6

    if-nez v6, :cond_5

    if-eqz v5, :cond_4

    goto :goto_4

    :cond_4
    move v5, v2

    goto :goto_5

    :cond_5
    :goto_4
    move v5, v1

    :goto_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_6
    invoke-virtual {v0, p1}, La1/i;->b(LT3/h;)V

    if-nez v5, :cond_8

    if-eqz v7, :cond_7

    goto :goto_6

    :cond_7
    move v1, v2

    :cond_8
    :goto_6
    iput-boolean v2, p0, La1/d;->b:Z

    iget-boolean p1, p0, La1/d;->e:Z

    if-eqz p1, :cond_a

    iput-boolean v2, p0, La1/d;->e:Z

    iget-object p1, p0, La1/d;->f:LO/H;

    iget p2, p1, LO/H;->b:I

    move v3, v2

    :goto_7
    if-ge v3, p2, :cond_9

    invoke-virtual {p1, v3}, LO/H;->e(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LH0/p;

    invoke-virtual {p0, v4}, La1/d;->d(LH0/p;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_9
    invoke-virtual {p1}, LO/H;->c()V

    :cond_a
    iget-boolean p1, p0, La1/d;->c:Z

    if-eqz p1, :cond_b

    iput-boolean v2, p0, La1/d;->c:Z

    invoke-virtual {p0}, La1/d;->c()V

    :cond_b
    iget-boolean p1, p0, La1/d;->d:Z

    if-eqz p1, :cond_c

    iput-boolean v2, p0, La1/d;->d:Z

    iget-object p1, v0, La1/i;->a:Lx0/b;

    invoke-virtual {p1}, Lx0/b;->h()V

    :cond_c
    return v1
.end method

.method public final c()V
    .locals 6

    iget-boolean v0, p0, La1/d;->b:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iput-boolean v1, p0, La1/d;->c:Z

    return-void

    :cond_0
    iget-object v0, p0, La1/d;->g:La1/i;

    iget-object v2, v0, La1/i;->a:Lx0/b;

    iget-object v3, v2, Lx0/b;->I:[Ljava/lang/Object;

    iget v2, v2, Lx0/b;->K:I

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v3, v4

    check-cast v5, La1/h;

    invoke-virtual {v5}, La1/h;->c()V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    iget-boolean v2, p0, La1/d;->d:Z

    if-eqz v2, :cond_2

    iput-boolean v1, p0, La1/d;->d:Z

    goto :goto_1

    :cond_2
    iget-object v0, v0, La1/i;->a:Lx0/b;

    invoke-virtual {v0}, Lx0/b;->h()V

    :goto_1
    return-void
.end method

.method public final d(LH0/p;)V
    .locals 6

    iget-boolean v0, p0, La1/d;->b:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iput-boolean v1, p0, La1/d;->e:Z

    iget-object v0, p0, La1/d;->f:LO/H;

    invoke-virtual {v0, p1}, LO/H;->a(Ljava/lang/Object;)V

    return-void

    :cond_0
    iget-object v0, p0, La1/d;->g:La1/i;

    iget-object v2, v0, La1/i;->b:LO/H;

    invoke-virtual {v2}, LO/H;->c()V

    invoke-virtual {v2, v0}, LO/H;->a(Ljava/lang/Object;)V

    :cond_1
    invoke-virtual {v2}, LO/H;->h()Z

    move-result v0

    if-eqz v0, :cond_3

    iget v0, v2, LO/H;->b:I

    sub-int/2addr v0, v1

    invoke-virtual {v2, v0}, LO/H;->j(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La1/i;

    const/4 v3, 0x0

    :goto_0
    iget-object v4, v0, La1/i;->a:Lx0/b;

    iget v5, v4, Lx0/b;->K:I

    if-ge v3, v5, :cond_1

    iget-object v4, v4, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v4, v4, v3

    check-cast v4, La1/h;

    iget-object v5, v4, La1/h;->c:LH0/p;

    invoke-static {v5, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    iget-object v5, v0, La1/i;->a:Lx0/b;

    invoke-virtual {v5, v4}, Lx0/b;->k(Ljava/lang/Object;)Z

    invoke-virtual {v4}, La1/h;->c()V

    goto :goto_0

    :cond_2
    invoke-virtual {v2, v4}, LO/H;->a(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method
