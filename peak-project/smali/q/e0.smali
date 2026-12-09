.class public final Lq/e0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final s:[Landroid/hardware/camera2/params/MeteringRectangle;


# instance fields
.field public final a:Lq/j;

.field public final b:LB/k;

.field public final c:LB/f;

.field public volatile d:Z

.field public volatile e:Landroid/util/Rational;

.field public final f:Lq3/i;

.field public g:Z

.field public h:Ljava/lang/Integer;

.field public i:Ljava/util/concurrent/ScheduledFuture;

.field public j:Ljava/util/concurrent/ScheduledFuture;

.field public k:J

.field public l:Z

.field public m:I

.field public n:Lq/b0;

.field public o:[Landroid/hardware/camera2/params/MeteringRectangle;

.field public p:[Landroid/hardware/camera2/params/MeteringRectangle;

.field public q:[Landroid/hardware/camera2/params/MeteringRectangle;

.field public r:LI1/i;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Landroid/hardware/camera2/params/MeteringRectangle;

    sput-object v0, Lq/e0;->s:[Landroid/hardware/camera2/params/MeteringRectangle;

    return-void
.end method

.method public constructor <init>(Lq/j;LB/f;LB/k;Lq/p;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lq/e0;->d:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lq/e0;->e:Landroid/util/Rational;

    iput-boolean v0, p0, Lq/e0;->g:Z

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, p0, Lq/e0;->h:Ljava/lang/Integer;

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lq/e0;->k:J

    iput-boolean v0, p0, Lq/e0;->l:Z

    const/4 v0, 0x1

    iput v0, p0, Lq/e0;->m:I

    iput-object v1, p0, Lq/e0;->n:Lq/b0;

    sget-object v0, Lq/e0;->s:[Landroid/hardware/camera2/params/MeteringRectangle;

    iput-object v0, p0, Lq/e0;->o:[Landroid/hardware/camera2/params/MeteringRectangle;

    iput-object v0, p0, Lq/e0;->p:[Landroid/hardware/camera2/params/MeteringRectangle;

    iput-object v0, p0, Lq/e0;->q:[Landroid/hardware/camera2/params/MeteringRectangle;

    iput-object v1, p0, Lq/e0;->r:LI1/i;

    iput-object p1, p0, Lq/e0;->a:Lq/j;

    iput-object p3, p0, Lq/e0;->b:LB/k;

    iput-object p2, p0, Lq/e0;->c:LB/f;

    new-instance p1, Lq3/i;

    const/16 p2, 0x1c

    invoke-direct {p1, p2, p4}, Lq3/i;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lq/e0;->f:Lq3/i;

    return-void
.end method


# virtual methods
.method public final a(ZZ)V
    .locals 4

    iget-boolean v0, p0, Lq/e0;->d:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lz/w;

    invoke-direct {v0}, Lz/w;-><init>()V

    const/4 v1, 0x1

    iput-boolean v1, v0, Lz/w;->f:Z

    iget v1, p0, Lq/e0;->m:I

    iput v1, v0, Lz/w;->c:I

    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object v1

    const/4 v2, 0x2

    if-eqz p1, :cond_1

    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1}, Lp/b;->F(Landroid/hardware/camera2/CaptureRequest$Key;)Lz/c;

    move-result-object p1

    invoke-virtual {v1, p1, v3}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    :cond_1
    if-eqz p2, :cond_2

    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_PRECAPTURE_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1}, Lp/b;->F(Landroid/hardware/camera2/CaptureRequest$Key;)Lz/c;

    move-result-object p1

    invoke-virtual {v1, p1, p2}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    :cond_2
    new-instance p1, Lp/b;

    invoke-static {v1}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object p2

    invoke-direct {p1, p2}, Lq/p;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Lz/w;->c(Lz/A;)V

    iget-object p1, p0, Lq/e0;->a:Lq/j;

    invoke-virtual {v0}, Lz/w;->d()Lz/x;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lq/j;->t(Ljava/util/List;)V

    return-void
.end method

.method public final b()V
    .locals 5

    const/4 v0, 0x0

    iget-object v1, p0, Lq/e0;->a:Lq/j;

    iget-object v2, v1, Lq/j;->I:Lq/h;

    iget-object v2, v2, Lq/h;->b:Ljava/lang/Object;

    check-cast v2, Ljava/util/HashSet;

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lq/e0;->n:Lq/b0;

    iget-object v2, v1, Lq/j;->I:Lq/h;

    iget-object v2, v2, Lq/h;->b:Ljava/lang/Object;

    check-cast v2, Ljava/util/HashSet;

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lq/e0;->r:LI1/i;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    new-instance v3, LF0/i;

    const-string v4, "Cancelled by cancelFocusAndMetering()"

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, LI1/i;->b(Ljava/lang/Throwable;)Z

    iput-object v2, p0, Lq/e0;->r:LI1/i;

    :cond_0
    iget-object v0, p0, Lq/e0;->i:Ljava/util/concurrent/ScheduledFuture;

    const/4 v3, 0x1

    if-eqz v0, :cond_1

    invoke-interface {v0, v3}, Ljava/util/concurrent/Future;->cancel(Z)Z

    iput-object v2, p0, Lq/e0;->i:Ljava/util/concurrent/ScheduledFuture;

    :cond_1
    iget-object v0, p0, Lq/e0;->j:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v0, :cond_2

    invoke-interface {v0, v3}, Ljava/util/concurrent/Future;->cancel(Z)Z

    iput-object v2, p0, Lq/e0;->j:Ljava/util/concurrent/ScheduledFuture;

    :cond_2
    iget-object v0, p0, Lq/e0;->o:[Landroid/hardware/camera2/params/MeteringRectangle;

    array-length v0, v0

    const/4 v2, 0x0

    if-lez v0, :cond_3

    move v0, v3

    goto :goto_0

    :cond_3
    move v0, v2

    :goto_0
    if-eqz v0, :cond_4

    invoke-virtual {p0, v3, v2}, Lq/e0;->a(ZZ)V

    :cond_4
    sget-object v0, Lq/e0;->s:[Landroid/hardware/camera2/params/MeteringRectangle;

    iput-object v0, p0, Lq/e0;->o:[Landroid/hardware/camera2/params/MeteringRectangle;

    iput-object v0, p0, Lq/e0;->p:[Landroid/hardware/camera2/params/MeteringRectangle;

    iput-object v0, p0, Lq/e0;->q:[Landroid/hardware/camera2/params/MeteringRectangle;

    iput-boolean v2, p0, Lq/e0;->g:Z

    invoke-virtual {v1}, Lq/j;->u()J

    return-void
.end method

.method public final c(Ljava/util/List;ILandroid/util/Rational;Landroid/graphics/Rect;I)Ljava/util/List;
    .locals 19

    move/from16 v0, p2

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    if-nez v0, :cond_1

    :cond_0
    move-object/from16 v8, p0

    goto/16 :goto_4

    :cond_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Landroid/util/Rational;

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Rect;->height()I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/util/Rational;-><init>(II)V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lx/F;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ne v7, v0, :cond_4

    :cond_3
    move-object/from16 v8, p0

    goto/16 :goto_3

    :cond_4
    iget v7, v6, Lx/F;->a:F

    const/4 v8, 0x0

    cmpl-float v9, v7, v8

    if-ltz v9, :cond_9

    const/high16 v9, 0x3f800000    # 1.0f

    cmpg-float v10, v7, v9

    if-gtz v10, :cond_9

    iget v6, v6, Lx/F;->b:F

    cmpl-float v8, v6, v8

    if-ltz v8, :cond_9

    cmpg-float v8, v6, v9

    if-gtz v8, :cond_9

    move-object/from16 v8, p0

    iget-object v10, v8, Lq/e0;->f:Lq3/i;

    const/4 v11, 0x1

    move/from16 v12, p5

    if-ne v12, v11, :cond_5

    iget-object v10, v10, Lq3/i;->J:Ljava/lang/Object;

    check-cast v10, Lq/p;

    const-class v11, Lt/b;

    invoke-virtual {v10, v11}, Lq/p;->A(Ljava/lang/Class;)Z

    move-result v10

    if-eqz v10, :cond_5

    new-instance v10, Landroid/graphics/PointF;

    sub-float v7, v9, v7

    invoke-direct {v10, v7, v6}, Landroid/graphics/PointF;-><init>(FF)V

    goto :goto_1

    :cond_5
    new-instance v10, Landroid/graphics/PointF;

    invoke-direct {v10, v7, v6}, Landroid/graphics/PointF;-><init>(FF)V

    :goto_1
    invoke-virtual {v1, v4}, Landroid/util/Rational;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    invoke-virtual {v1, v4}, Landroid/util/Rational;->compareTo(Landroid/util/Rational;)I

    move-result v6

    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    if-lez v6, :cond_6

    invoke-virtual/range {p3 .. p3}, Landroid/util/Rational;->doubleValue()D

    move-result-wide v6

    invoke-virtual {v4}, Landroid/util/Rational;->doubleValue()D

    move-result-wide v17

    div-double v6, v6, v17

    double-to-float v6, v6

    move-object v7, v10

    float-to-double v9, v6

    sub-double/2addr v9, v15

    div-double/2addr v9, v13

    double-to-float v9, v9

    iget v10, v7, Landroid/graphics/PointF;->y:F

    add-float/2addr v9, v10

    const/high16 v10, 0x3f800000    # 1.0f

    div-float v6, v10, v6

    mul-float/2addr v6, v9

    iput v6, v7, Landroid/graphics/PointF;->y:F

    goto :goto_2

    :cond_6
    move-object v7, v10

    invoke-virtual {v4}, Landroid/util/Rational;->doubleValue()D

    move-result-wide v9

    invoke-virtual/range {p3 .. p3}, Landroid/util/Rational;->doubleValue()D

    move-result-wide v17

    div-double v9, v9, v17

    double-to-float v6, v9

    float-to-double v9, v6

    sub-double/2addr v9, v15

    div-double/2addr v9, v13

    double-to-float v9, v9

    iget v10, v7, Landroid/graphics/PointF;->x:F

    add-float/2addr v9, v10

    const/high16 v10, 0x3f800000    # 1.0f

    div-float v6, v10, v6

    mul-float/2addr v6, v9

    iput v6, v7, Landroid/graphics/PointF;->x:F

    goto :goto_2

    :cond_7
    move-object v7, v10

    :goto_2
    iget v6, v2, Landroid/graphics/Rect;->left:I

    int-to-float v6, v6

    iget v9, v7, Landroid/graphics/PointF;->x:F

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Rect;->width()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v9, v10

    add-float/2addr v9, v6

    float-to-int v6, v9

    iget v9, v2, Landroid/graphics/Rect;->top:I

    int-to-float v9, v9

    iget v7, v7, Landroid/graphics/PointF;->y:F

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Rect;->height()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v7, v10

    add-float/2addr v7, v9

    float-to-int v7, v7

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Rect;->width()I

    move-result v9

    int-to-float v9, v9

    const v10, 0x3e19999a    # 0.15f

    mul-float/2addr v9, v10

    float-to-int v9, v9

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Rect;->height()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v10, v11

    float-to-int v10, v10

    new-instance v11, Landroid/graphics/Rect;

    div-int/lit8 v9, v9, 0x2

    sub-int v13, v6, v9

    div-int/lit8 v10, v10, 0x2

    sub-int v14, v7, v10

    add-int/2addr v6, v9

    add-int/2addr v7, v10

    invoke-direct {v11, v13, v14, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    iget v6, v11, Landroid/graphics/Rect;->left:I

    iget v7, v2, Landroid/graphics/Rect;->right:I

    iget v9, v2, Landroid/graphics/Rect;->left:I

    invoke-static {v6, v9}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    iput v6, v11, Landroid/graphics/Rect;->left:I

    iget v6, v11, Landroid/graphics/Rect;->right:I

    iget v7, v2, Landroid/graphics/Rect;->right:I

    iget v9, v2, Landroid/graphics/Rect;->left:I

    invoke-static {v6, v9}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    iput v6, v11, Landroid/graphics/Rect;->right:I

    iget v6, v11, Landroid/graphics/Rect;->top:I

    iget v7, v2, Landroid/graphics/Rect;->bottom:I

    iget v9, v2, Landroid/graphics/Rect;->top:I

    invoke-static {v6, v9}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    iput v6, v11, Landroid/graphics/Rect;->top:I

    iget v6, v11, Landroid/graphics/Rect;->bottom:I

    iget v7, v2, Landroid/graphics/Rect;->bottom:I

    iget v9, v2, Landroid/graphics/Rect;->top:I

    invoke-static {v6, v9}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    iput v6, v11, Landroid/graphics/Rect;->bottom:I

    new-instance v6, Landroid/hardware/camera2/params/MeteringRectangle;

    const/16 v7, 0x3e8

    invoke-direct {v6, v11, v7}, Landroid/hardware/camera2/params/MeteringRectangle;-><init>(Landroid/graphics/Rect;I)V

    invoke-virtual {v6}, Landroid/hardware/camera2/params/MeteringRectangle;->getWidth()I

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v6}, Landroid/hardware/camera2/params/MeteringRectangle;->getHeight()I

    move-result v7

    if-nez v7, :cond_8

    goto/16 :goto_0

    :cond_8
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_9
    move-object/from16 v8, p0

    move/from16 v12, p5

    goto/16 :goto_0

    :goto_3
    invoke-static {v3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :goto_4
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final d(Z)V
    .locals 5

    iget-boolean v0, p0, Lq/e0;->d:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lz/w;

    invoke-direct {v0}, Lz/w;-><init>()V

    iget v1, p0, Lq/e0;->m:I

    iput v1, v0, Lz/w;->c:I

    const/4 v1, 0x1

    iput-boolean v1, v0, Lz/w;->f:Z

    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object v2

    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3}, Lp/b;->F(Landroid/hardware/camera2/CaptureRequest$Key;)Lz/c;

    move-result-object v3

    invoke-virtual {v2, v3, v4}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    if-eqz p1, :cond_1

    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v3, p0, Lq/e0;->a:Lq/j;

    invoke-virtual {v3, v1}, Lq/j;->j(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1}, Lp/b;->F(Landroid/hardware/camera2/CaptureRequest$Key;)Lz/c;

    move-result-object p1

    invoke-virtual {v2, p1, v1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    :cond_1
    new-instance p1, Lp/b;

    invoke-static {v2}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v1

    invoke-direct {p1, v1}, Lq/p;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Lz/w;->c(Lz/A;)V

    new-instance p1, Lq/d0;

    const/4 v1, 0x0

    invoke-direct {p1, v1}, Lq/d0;-><init>(I)V

    invoke-virtual {v0, p1}, Lz/w;->b(Lz/i;)V

    iget-object p1, p0, Lq/e0;->a:Lq/j;

    invoke-virtual {v0}, Lz/w;->d()Lz/x;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lq/j;->t(Ljava/util/List;)V

    return-void
.end method
