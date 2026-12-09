.class public final LI0/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LI0/g;
.implements LR/J0;
.implements Lf3/b;


# instance fields
.field public I:Ljava/lang/Object;

.field public J:Ljava/lang/Object;

.field public K:Ljava/lang/Object;

.field public L:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LR/A;)V
    .locals 2

    .line 22
    new-instance v0, Lh4/c;

    const/16 v1, 0x9

    invoke-direct {v0, v1, p1}, Lh4/c;-><init>(ILjava/lang/Object;)V

    .line 23
    invoke-direct {p0, v0}, LI0/a;-><init>(LR/s;)V

    return-void
.end method

.method public constructor <init>(LR/s;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LI0/a;->I:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Typeface;Lj2/b;)V
    .locals 5

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, LI0/a;->L:Ljava/lang/Object;

    .line 4
    iput-object p2, p0, LI0/a;->I:Ljava/lang/Object;

    .line 5
    new-instance p1, Li2/s;

    const/16 v0, 0x400

    invoke-direct {p1, v0}, Li2/s;-><init>(I)V

    iput-object p1, p0, LI0/a;->K:Ljava/lang/Object;

    const/4 p1, 0x6

    .line 6
    invoke-virtual {p2, p1}, Lj2/c;->a(I)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 7
    iget v2, p2, Lj2/c;->I:I

    add-int/2addr v0, v2

    .line 8
    iget-object v2, p2, Lj2/c;->L:Ljava/lang/Object;

    check-cast v2, Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    add-int/2addr v2, v0

    .line 9
    iget-object v0, p2, Lj2/c;->L:Ljava/lang/Object;

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    mul-int/lit8 v0, v0, 0x2

    .line 10
    new-array v0, v0, [C

    iput-object v0, p0, LI0/a;->J:Ljava/lang/Object;

    .line 11
    invoke-virtual {p2, p1}, Lj2/c;->a(I)I

    move-result p1

    if-eqz p1, :cond_1

    .line 12
    iget v0, p2, Lj2/c;->I:I

    add-int/2addr p1, v0

    .line 13
    iget-object v0, p2, Lj2/c;->L:Ljava/lang/Object;

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    add-int/2addr v0, p1

    .line 14
    iget-object p1, p2, Lj2/c;->L:Ljava/lang/Object;

    check-cast p1, Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    goto :goto_1

    :cond_1
    move p1, v1

    :goto_1
    move p2, v1

    :goto_2
    if-ge p2, p1, :cond_4

    .line 15
    new-instance v0, Li2/v;

    invoke-direct {v0, p0, p2}, Li2/v;-><init>(LI0/a;I)V

    .line 16
    invoke-virtual {v0}, Li2/v;->c()Lj2/a;

    move-result-object v2

    const/4 v3, 0x4

    .line 17
    invoke-virtual {v2, v3}, Lj2/c;->a(I)I

    move-result v3

    if-eqz v3, :cond_2

    iget-object v4, v2, Lj2/c;->L:Ljava/lang/Object;

    check-cast v4, Ljava/nio/ByteBuffer;

    iget v2, v2, Lj2/c;->I:I

    add-int/2addr v3, v2

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    goto :goto_3

    :cond_2
    move v2, v1

    :goto_3
    mul-int/lit8 v3, p2, 0x2

    .line 18
    iget-object v4, p0, LI0/a;->J:Ljava/lang/Object;

    check-cast v4, [C

    invoke-static {v2, v4, v3}, Ljava/lang/Character;->toChars(I[CI)I

    .line 19
    invoke-virtual {v0}, Li2/v;->b()I

    move-result v2

    const/4 v3, 0x1

    if-lez v2, :cond_3

    move v2, v3

    goto :goto_4

    :cond_3
    move v2, v1

    :goto_4
    const-string v4, "invalid metadata codepoint length"

    invoke-static {v4, v2}, LO3/S3;->a(Ljava/lang/String;Z)V

    .line 20
    invoke-virtual {v0}, Li2/v;->b()I

    move-result v2

    sub-int/2addr v2, v3

    iget-object v3, p0, LI0/a;->K:Ljava/lang/Object;

    check-cast v3, Li2/s;

    invoke-virtual {v3, v0, v1, v2}, Li2/s;->a(Li2/v;II)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    :cond_4
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput-object p1, p0, LI0/a;->I:Ljava/lang/Object;

    iput-object p2, p0, LI0/a;->J:Ljava/lang/Object;

    iput-object p3, p0, LI0/a;->K:Ljava/lang/Object;

    iput-object p4, p0, LI0/a;->L:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ln2/n;)V
    .locals 3

    iget-object v0, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    iput-boolean v0, p1, Ln2/n;->S:Z

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fragment already added: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public c(LR/r;LR/r;LR/r;)J
    .locals 8

    invoke-virtual {p1}, LR/r;->b()I

    move-result v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    iget-object v4, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v4, LR/s;

    invoke-interface {v4, v3}, LR/s;->get(I)LR/A;

    move-result-object v4

    invoke-virtual {p1, v3}, LR/r;->a(I)F

    move-result v5

    invoke-virtual {p2, v3}, LR/r;->a(I)F

    move-result v6

    invoke-virtual {p3, v3}, LR/r;->a(I)F

    move-result v7

    invoke-interface {v4, v5, v6, v7}, LR/A;->d(FFF)J

    move-result-wide v4

    invoke-static {v1, v2, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-wide v1
.end method

.method public d()Lz/e;
    .locals 5

    iget-object v0, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v0, Lz/D;

    if-nez v0, :cond_0

    const-string v0, " surface"

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    iget-object v1, p0, LI0/a;->J:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_1

    const-string v1, " sharedSurfaces"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_1
    iget-object v1, p0, LI0/a;->K:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_2

    const-string v1, " surfaceGroupId"

    invoke-static {v0, v1}, Lk/A;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_2
    iget-object v1, p0, LI0/a;->L:Ljava/lang/Object;

    check-cast v1, Lx/s;

    if-nez v1, :cond_3

    const-string v1, " dynamicRange"

    invoke-static {v0, v1}, Lk/A;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_3
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v0, Lz/e;

    iget-object v1, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v1, Lz/D;

    iget-object v2, p0, LI0/a;->J:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v3, p0, LI0/a;->K:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v4, p0, LI0/a;->L:Ljava/lang/Object;

    check-cast v4, Lx/s;

    invoke-direct {v0, v1, v2, v3, v4}, Lz/e;-><init>(Lz/D;Ljava/util/List;ILx/s;)V

    return-object v0

    :cond_4
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Missing required properties:"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public e()Lz/f;
    .locals 5

    iget-object v0, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v0, Landroid/util/Size;

    if-nez v0, :cond_0

    const-string v0, " resolution"

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    iget-object v1, p0, LI0/a;->J:Ljava/lang/Object;

    check-cast v1, Lx/s;

    if-nez v1, :cond_1

    const-string v1, " dynamicRange"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_1
    iget-object v1, p0, LI0/a;->K:Ljava/lang/Object;

    check-cast v1, Landroid/util/Range;

    if-nez v1, :cond_2

    const-string v1, " expectedFrameRateRange"

    invoke-static {v0, v1}, Lk/A;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v0, Lz/f;

    iget-object v1, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v1, Landroid/util/Size;

    iget-object v2, p0, LI0/a;->J:Ljava/lang/Object;

    check-cast v2, Lx/s;

    iget-object v3, p0, LI0/a;->K:Ljava/lang/Object;

    check-cast v3, Landroid/util/Range;

    iget-object v4, p0, LI0/a;->L:Ljava/lang/Object;

    check-cast v4, Lp/b;

    invoke-direct {v0, v1, v2, v3, v4}, Lz/f;-><init>(Landroid/util/Size;Lx/s;Landroid/util/Range;Lp/b;)V

    return-object v0

    :cond_3
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Missing required properties:"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public f(JLR/r;LR/r;LR/r;)LR/r;
    .locals 15

    move-object v0, p0

    iget-object v1, v0, LI0/a;->J:Ljava/lang/Object;

    check-cast v1, LR/r;

    if-nez v1, :cond_0

    invoke-virtual/range {p3 .. p3}, LR/r;->c()LR/r;

    move-result-object v1

    iput-object v1, v0, LI0/a;->J:Ljava/lang/Object;

    :cond_0
    iget-object v1, v0, LI0/a;->J:Ljava/lang/Object;

    check-cast v1, LR/r;

    const/4 v2, 0x0

    const-string v3, "valueVector"

    if-eqz v1, :cond_4

    invoke-virtual {v1}, LR/r;->b()I

    move-result v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_2

    iget-object v5, v0, LI0/a;->J:Ljava/lang/Object;

    check-cast v5, LR/r;

    if-eqz v5, :cond_1

    iget-object v6, v0, LI0/a;->I:Ljava/lang/Object;

    check-cast v6, LR/s;

    invoke-interface {v6, v4}, LR/s;->get(I)LR/A;

    move-result-object v7

    move-object/from16 v6, p3

    invoke-virtual {v6, v4}, LR/r;->a(I)F

    move-result v10

    move-object/from16 v13, p4

    invoke-virtual {v13, v4}, LR/r;->a(I)F

    move-result v11

    move-object/from16 v14, p5

    invoke-virtual {v14, v4}, LR/r;->a(I)F

    move-result v12

    move-wide/from16 v8, p1

    invoke-interface/range {v7 .. v12}, LR/A;->b(JFFF)F

    move-result v7

    invoke-virtual {v5, v4, v7}, LR/r;->e(IF)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v3}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v2

    :cond_2
    iget-object v1, v0, LI0/a;->J:Ljava/lang/Object;

    check-cast v1, LR/r;

    if-eqz v1, :cond_3

    return-object v1

    :cond_3
    invoke-static {v3}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v2

    :cond_4
    invoke-static {v3}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v2
.end method

.method public g(La1/j;Z)V
    .locals 7

    iget-object v0, p1, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La1/r;

    invoke-virtual {v4}, La1/r;->b()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {p0, p1}, LI0/a;->u(La1/j;)V

    goto :goto_2

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    iget-object v1, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v1, Le1/v;

    if-eqz v1, :cond_4

    const-wide/16 v3, 0x0

    invoke-interface {v1, v3, v4}, Le1/v;->j0(J)J

    move-result-wide v3

    new-instance v1, LG1/d;

    iget-object v5, p0, LI0/a;->L:Ljava/lang/Object;

    check-cast v5, La1/x;

    const/4 v6, 0x6

    invoke-direct {v1, p0, v6, v5}, LG1/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {p1, v3, v4, v1, v2}, La1/q;->i(La1/j;JLK4/c;Z)V

    iget-object v1, p0, LI0/a;->J:Ljava/lang/Object;

    check-cast v1, La1/v;

    sget-object v3, La1/v;->J:La1/v;

    if-ne v1, v3, :cond_3

    if-eqz p2, :cond_2

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result p2

    :goto_1
    if-ge v2, p2, :cond_2

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La1/r;

    invoke-virtual {v1}, La1/r;->a()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    iget-object p1, p1, La1/j;->b:LT3/h;

    if-eqz p1, :cond_3

    iget-boolean p2, v5, La1/x;->c:Z

    xor-int/lit8 p2, p2, 0x1

    iput-boolean p2, p1, LT3/h;->J:Z

    :cond_3
    :goto_2
    return-void

    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "layoutCoordinates not set"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public get()Ljava/lang/Object;
    .locals 5

    iget-object v0, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v0, Lw4/a;

    invoke-interface {v0}, Lw4/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Executor;

    iget-object v1, p0, LI0/a;->J:Ljava/lang/Object;

    check-cast v1, Lw4/a;

    invoke-interface {v1}, Lw4/a;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lj3/c;

    iget-object v2, p0, LI0/a;->K:Ljava/lang/Object;

    check-cast v2, LB/d;

    invoke-virtual {v2}, LB/d;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Li3/d;

    iget-object v3, p0, LI0/a;->L:Ljava/lang/Object;

    check-cast v3, Lw4/a;

    invoke-interface {v3}, Lw4/a;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lk3/c;

    new-instance v4, Li3/h;

    invoke-direct {v4, v0, v1, v2, v3}, Li3/h;-><init>(Ljava/util/concurrent/Executor;Lj3/c;Li3/d;Lk3/c;)V

    return-object v4
.end method

.method public i(Ljava/lang/String;)Ln2/n;
    .locals 1

    iget-object v0, p0, LI0/a;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ln2/F;

    if-eqz p1, :cond_0

    iget-object p1, p1, Ln2/F;->c:Ln2/n;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public j(Ljava/lang/String;)Ln2/n;
    .locals 3

    iget-object v0, p0, LI0/a;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ln2/F;

    if-eqz v1, :cond_0

    iget-object v1, v1, Ln2/F;->c:Ln2/n;

    iget-object v2, v1, Ln2/n;->M:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, v1, Ln2/n;->b0:Ln2/z;

    iget-object v1, v1, Ln2/z;->c:LI0/a;

    invoke-virtual {v1, p1}, LI0/a;->j(Ljava/lang/String;)Ln2/n;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_0

    return-object v1

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public k()Ljava/util/ArrayList;
    .locals 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, LI0/a;->J:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ln2/F;

    if-eqz v2, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public l()Ljava/util/ArrayList;
    .locals 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, LI0/a;->J:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ln2/F;

    if-eqz v2, :cond_0

    iget-object v2, v2, Ln2/F;->c:Ln2/n;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public m()Ljava/util/List;
    .locals 3

    iget-object v0, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public n(I)[Landroid/util/Size;
    .locals 3

    iget-object v0, p0, LI0/a;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/util/Size;

    if-nez v1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/util/Size;

    invoke-virtual {p1}, [Landroid/util/Size;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/util/Size;

    :goto_0
    return-object p1

    :cond_1
    iget-object v1, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v1, Lq/p;

    iget-object v1, v1, Lq/p;->I:Ljava/lang/Object;

    check-cast v1, Landroid/hardware/camera2/params/StreamConfigurationMap;

    invoke-virtual {v1, p1}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object v1

    if-eqz v1, :cond_3

    array-length v2, v1

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    iget-object v2, p0, LI0/a;->J:Ljava/lang/Object;

    check-cast v2, Lk/t;

    invoke-virtual {v2, v1, p1}, Lk/t;->v([Landroid/util/Size;I)[Landroid/util/Size;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1}, [Landroid/util/Size;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/util/Size;

    return-object p1

    :cond_3
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Retrieved output sizes array is null or empty for format "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "StreamConfigurationMapCompat"

    invoke-static {v0, p1}, LP3/c5;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public o(JLR/r;LR/r;LR/r;)LR/r;
    .locals 15

    move-object v0, p0

    iget-object v1, v0, LI0/a;->K:Ljava/lang/Object;

    check-cast v1, LR/r;

    if-nez v1, :cond_0

    invoke-virtual/range {p5 .. p5}, LR/r;->c()LR/r;

    move-result-object v1

    iput-object v1, v0, LI0/a;->K:Ljava/lang/Object;

    :cond_0
    iget-object v1, v0, LI0/a;->K:Ljava/lang/Object;

    check-cast v1, LR/r;

    const/4 v2, 0x0

    const-string v3, "velocityVector"

    if-eqz v1, :cond_4

    invoke-virtual {v1}, LR/r;->b()I

    move-result v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_2

    iget-object v5, v0, LI0/a;->K:Ljava/lang/Object;

    check-cast v5, LR/r;

    if-eqz v5, :cond_1

    iget-object v6, v0, LI0/a;->I:Ljava/lang/Object;

    check-cast v6, LR/s;

    invoke-interface {v6, v4}, LR/s;->get(I)LR/A;

    move-result-object v7

    move-object/from16 v6, p3

    invoke-virtual {v6, v4}, LR/r;->a(I)F

    move-result v10

    move-object/from16 v13, p4

    invoke-virtual {v13, v4}, LR/r;->a(I)F

    move-result v11

    move-object/from16 v14, p5

    invoke-virtual {v14, v4}, LR/r;->a(I)F

    move-result v12

    move-wide/from16 v8, p1

    invoke-interface/range {v7 .. v12}, LR/A;->c(JFFF)F

    move-result v7

    invoke-virtual {v5, v4, v7}, LR/r;->e(IF)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v3}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v2

    :cond_2
    iget-object v1, v0, LI0/a;->K:Ljava/lang/Object;

    check-cast v1, LR/r;

    if-eqz v1, :cond_3

    return-object v1

    :cond_3
    invoke-static {v3}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v2

    :cond_4
    invoke-static {v3}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v2
.end method

.method public q(Lkotlin/jvm/internal/e;Ljava/lang/String;)Landroidx/lifecycle/W;
    .locals 5

    const-string v0, "key"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LI0/a;->L:Ljava/lang/Object;

    check-cast v0, Lu2/b;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v1, Landroidx/lifecycle/c0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v1, Landroidx/lifecycle/c0;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/W;

    iget-object v2, p1, Lkotlin/jvm/internal/e;->I:Ljava/lang/Class;

    const-string v3, "jClass"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v3, Lkotlin/jvm/internal/e;->J:Ljava/util/Map;

    const-string v4, "null cannot be cast to non-null type kotlin.collections.Map<K of kotlin.collections.MapsKt__MapsKt.get, V of kotlin.collections.MapsKt__MapsKt.get>"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/x;->e(ILjava/lang/Object;)Z

    move-result v2

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/lang/Class;->isPrimitive()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/v;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v2

    invoke-static {v2}, LO3/I2;->b(LQ4/c;)Ljava/lang/Class;

    move-result-object v2

    :cond_1
    invoke-virtual {v2, v1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2

    :goto_0
    if-eqz v2, :cond_3

    iget-object p1, p0, LI0/a;->J:Ljava/lang/Object;

    check-cast p1, Landroidx/lifecycle/Y;

    instance-of p2, p1, Landroidx/lifecycle/a0;

    if-eqz p2, :cond_2

    check-cast p1, Landroidx/lifecycle/a0;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {p1, v1}, Landroidx/lifecycle/a0;->d(Landroidx/lifecycle/W;)V

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_5

    :cond_2
    :goto_1
    const-string p1, "null cannot be cast to non-null type T of androidx.lifecycle.viewmodel.ViewModelProviderImpl.getViewModel"

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_4

    :cond_3
    new-instance v1, Ls2/c;

    iget-object v2, p0, LI0/a;->K:Ljava/lang/Object;

    check-cast v2, Ls2/b;

    invoke-direct {v1, v2}, Ls2/c;-><init>(Ls2/b;)V

    sget-object v2, Landroidx/lifecycle/b0;->b:LN3/v;

    iget-object v3, v1, Ls2/b;->a:Ljava/util/LinkedHashMap;

    invoke-interface {v3, v2, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, LI0/a;->J:Ljava/lang/Object;

    check-cast v2, Landroidx/lifecycle/Y;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-interface {v2, p1, v1}, Landroidx/lifecycle/Y;->b(Lkotlin/jvm/internal/e;Ls2/c;)Landroidx/lifecycle/W;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/AbstractMethodError; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_2
    move-object v1, p1

    goto :goto_3

    :catch_0
    :try_start_2
    invoke-static {p1}, LO3/I2;->a(LQ4/c;)Ljava/lang/Class;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Landroidx/lifecycle/Y;->c(Ljava/lang/Class;Ls2/c;)Landroidx/lifecycle/W;

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/AbstractMethodError; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catch_1
    :try_start_3
    invoke-static {p1}, LO3/I2;->a(LQ4/c;)Ljava/lang/Class;

    move-result-object p1

    invoke-interface {v2, p1}, Landroidx/lifecycle/Y;->a(Ljava/lang/Class;)Landroidx/lifecycle/W;

    move-result-object p1

    goto :goto_2

    :goto_3
    iget-object p1, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast p1, Landroidx/lifecycle/c0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "viewModel"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Landroidx/lifecycle/c0;->a:Ljava/util/LinkedHashMap;

    invoke-interface {p1, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/lifecycle/W;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroidx/lifecycle/W;->b()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_4
    :goto_4
    monitor-exit v0

    return-object v1

    :goto_5
    monitor-exit v0

    throw p1
.end method

.method public r(Ln2/F;)V
    .locals 3

    iget-object v0, p1, Ln2/F;->c:Ln2/n;

    iget-object v1, v0, Ln2/n;->M:Ljava/lang/String;

    iget-object v2, p0, LI0/a;->J:Ljava/lang/Object;

    check-cast v2, Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v0, Ln2/n;->M:Ljava/lang/String;

    invoke-virtual {v2, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "FragmentManager"

    const/4 v1, 0x2

    invoke-static {p1, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Added fragment to active set "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method public s(Ln2/F;)V
    .locals 3

    iget-object p1, p1, Ln2/F;->c:Ln2/n;

    iget-boolean v0, p1, Ln2/n;->i0:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, LI0/a;->L:Ljava/lang/Object;

    check-cast v0, Ln2/C;

    invoke-virtual {v0, p1}, Ln2/C;->f(Ln2/n;)V

    :cond_0
    iget-object v0, p0, LI0/a;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    iget-object v1, p1, Ln2/n;->M:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ln2/F;

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v0, "FragmentManager"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Removed fragment from active set "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void
.end method

.method public t(LR/r;LR/r;LR/r;)LR/r;
    .locals 9

    iget-object v0, p0, LI0/a;->L:Ljava/lang/Object;

    check-cast v0, LR/r;

    if-nez v0, :cond_0

    invoke-virtual {p3}, LR/r;->c()LR/r;

    move-result-object v0

    iput-object v0, p0, LI0/a;->L:Ljava/lang/Object;

    :cond_0
    iget-object v0, p0, LI0/a;->L:Ljava/lang/Object;

    check-cast v0, LR/r;

    const/4 v1, 0x0

    const-string v2, "endVelocityVector"

    if-eqz v0, :cond_4

    invoke-virtual {v0}, LR/r;->b()I

    move-result v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_2

    iget-object v4, p0, LI0/a;->L:Ljava/lang/Object;

    check-cast v4, LR/r;

    if-eqz v4, :cond_1

    iget-object v5, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v5, LR/s;

    invoke-interface {v5, v3}, LR/s;->get(I)LR/A;

    move-result-object v5

    invoke-virtual {p1, v3}, LR/r;->a(I)F

    move-result v6

    invoke-virtual {p2, v3}, LR/r;->a(I)F

    move-result v7

    invoke-virtual {p3, v3}, LR/r;->a(I)F

    move-result v8

    invoke-interface {v5, v6, v7, v8}, LR/A;->f(FFF)F

    move-result v5

    invoke-virtual {v4, v3, v5}, LR/r;->e(IF)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v2}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v1

    :cond_2
    iget-object p1, p0, LI0/a;->L:Ljava/lang/Object;

    check-cast p1, LR/r;

    if-eqz p1, :cond_3

    return-object p1

    :cond_3
    invoke-static {v2}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v1

    :cond_4
    invoke-static {v2}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v1
.end method

.method public u(La1/j;)V
    .locals 5

    iget-object v0, p0, LI0/a;->J:Ljava/lang/Object;

    check-cast v0, La1/v;

    sget-object v1, La1/v;->J:La1/v;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v0, Le1/v;

    if-eqz v0, :cond_0

    const-wide/16 v1, 0x0

    invoke-interface {v0, v1, v2}, Le1/v;->j0(J)J

    move-result-wide v0

    new-instance v2, La1/w;

    iget-object v3, p0, LI0/a;->L:Ljava/lang/Object;

    check-cast v3, La1/x;

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, La1/w;-><init>(La1/x;I)V

    const/4 v3, 0x1

    invoke-static {p1, v0, v1, v2, v3}, La1/q;->i(La1/j;JLK4/c;Z)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "layoutCoordinates not set"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    sget-object p1, La1/v;->K:La1/v;

    iput-object p1, p0, LI0/a;->J:Ljava/lang/Object;

    return-void
.end method
