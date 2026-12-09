.class public final La0/k;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LO/y;

.field public final b:La0/i;

.field public final c:Lb0/H;

.field public final d:J

.field public final synthetic e:Z

.field public final synthetic f:Lb0/H;

.field public final synthetic g:I

.field public final synthetic h:I

.field public final synthetic i:LH0/f;

.field public final synthetic j:LH0/g;

.field public final synthetic k:Z

.field public final synthetic l:I

.field public final synthetic m:I

.field public final synthetic n:J

.field public final synthetic o:La0/s;


# direct methods
.method public constructor <init>(JZLa0/i;Lb0/H;IILH0/f;LH0/g;ZIIJLa0/s;)V
    .locals 0

    iput-boolean p3, p0, La0/k;->e:Z

    iput-object p5, p0, La0/k;->f:Lb0/H;

    iput p6, p0, La0/k;->g:I

    iput p7, p0, La0/k;->h:I

    iput-object p8, p0, La0/k;->i:LH0/f;

    iput-object p9, p0, La0/k;->j:LH0/g;

    iput-boolean p10, p0, La0/k;->k:Z

    iput p11, p0, La0/k;->l:I

    iput p12, p0, La0/k;->m:I

    iput-wide p13, p0, La0/k;->n:J

    iput-object p15, p0, La0/k;->o:La0/s;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object p6, LO/n;->a:LO/y;

    new-instance p6, LO/y;

    invoke-direct {p6}, LO/y;-><init>()V

    iput-object p6, p0, La0/k;->a:LO/y;

    iput-object p4, p0, La0/k;->b:La0/i;

    iput-object p5, p0, La0/k;->c:Lb0/H;

    const p4, 0x7fffffff

    if-eqz p3, :cond_0

    invoke-static {p1, p2}, LD1/a;->h(J)I

    move-result p5

    goto :goto_0

    :cond_0
    move p5, p4

    :goto_0
    if-nez p3, :cond_1

    invoke-static {p1, p2}, LD1/a;->g(J)I

    move-result p4

    :cond_1
    const/4 p1, 0x5

    invoke-static {p5, p4, p1}, LD1/b;->b(III)J

    move-result-wide p1

    iput-wide p1, p0, La0/k;->d:J

    return-void
.end method


# virtual methods
.method public final a(IJ)La0/o;
    .locals 20

    move-object/from16 v0, p0

    move/from16 v2, p1

    iget-object v1, v0, La0/k;->b:La0/i;

    invoke-virtual {v1, v2}, La0/i;->d(I)Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v1, v2}, La0/i;->b(I)Ljava/lang/Object;

    move-result-object v15

    iget-object v1, v0, La0/k;->a:LO/y;

    invoke-virtual {v1, v2}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    move-wide/from16 v11, p2

    goto :goto_2

    :cond_0
    iget-object v3, v0, La0/k;->c:Lb0/H;

    iget-object v5, v3, Lb0/H;->L:LO/y;

    invoke-virtual {v5, v2}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    if-eqz v6, :cond_1

    goto :goto_0

    :cond_1
    iget-object v6, v3, Lb0/H;->K:La0/i;

    invoke-virtual {v6, v2}, La0/i;->d(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v2}, La0/i;->b(I)Ljava/lang/Object;

    move-result-object v6

    iget-object v8, v3, Lb0/H;->I:Lb0/F;

    invoke-virtual {v8, v7, v2, v6}, Lb0/F;->a(Ljava/lang/Object;ILjava/lang/Object;)LK4/e;

    move-result-object v6

    iget-object v3, v3, Lb0/H;->J:Le1/i0;

    invoke-interface {v3, v6, v7}, Le1/i0;->R(LK4/e;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    invoke-virtual {v5, v2, v6}, LO/y;->h(ILjava/lang/Object;)V

    :goto_0
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v3

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v3}, Ljava/util/ArrayList;-><init>(I)V

    move v7, v4

    :goto_1
    if-ge v7, v3, :cond_2

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Le1/K;

    move-wide/from16 v11, p2

    invoke-interface {v8, v11, v12}, Le1/K;->q(J)Le1/X;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_2
    move-wide/from16 v11, p2

    invoke-virtual {v1, v2, v5}, LO/y;->h(ILjava/lang/Object;)V

    move-object v3, v5

    :goto_2
    iget v1, v0, La0/k;->g:I

    add-int/lit8 v1, v1, -0x1

    if-ne v2, v1, :cond_3

    move/from16 v16, v4

    goto :goto_3

    :cond_3
    iget v1, v0, La0/k;->h:I

    move/from16 v16, v1

    :goto_3
    new-instance v19, La0/o;

    iget-object v1, v0, La0/k;->f:Lb0/H;

    iget-object v1, v1, Lb0/H;->J:Le1/i0;

    invoke-interface {v1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v7

    iget-object v1, v0, La0/k;->o:La0/s;

    iget-object v1, v1, La0/s;->n:Landroidx/compose/foundation/lazy/layout/b;

    iget-boolean v8, v0, La0/k;->k:Z

    iget v9, v0, La0/k;->l:I

    iget-boolean v4, v0, La0/k;->e:Z

    iget-object v5, v0, La0/k;->i:LH0/f;

    iget-object v6, v0, La0/k;->j:LH0/g;

    iget v10, v0, La0/k;->m:I

    move-object/from16 v17, v1

    iget-wide v1, v0, La0/k;->n:J

    move-wide v12, v1

    move-object/from16 v1, v19

    move/from16 v2, p1

    move/from16 v11, v16

    move-object/from16 v16, v17

    move-wide/from16 v17, p2

    invoke-direct/range {v1 .. v18}, La0/o;-><init>(ILjava/util/List;ZLH0/f;LH0/g;LD1/m;ZIIIJLjava/lang/Object;Ljava/lang/Object;Landroidx/compose/foundation/lazy/layout/b;J)V

    return-object v19
.end method
