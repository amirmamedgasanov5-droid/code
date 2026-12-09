.class public final LR0/m;
.super Landroid/view/View;
.source "SourceFile"


# static fields
.field public static final S:LH1/E;


# instance fields
.field public final I:LS0/a;

.field public final J:LO0/t;

.field public final K:LQ0/b;

.field public L:Z

.field public M:Landroid/graphics/Outline;

.field public N:Z

.field public O:LD1/c;

.field public P:LD1/m;

.field public Q:Lkotlin/jvm/internal/l;

.field public R:LR0/c;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LH1/E;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, LH1/E;-><init>(I)V

    sput-object v0, LR0/m;->S:LH1/E;

    return-void
.end method

.method public constructor <init>(LS0/a;LO0/t;LQ0/b;)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, LR0/m;->I:LS0/a;

    iput-object p2, p0, LR0/m;->J:LO0/t;

    iput-object p3, p0, LR0/m;->K:LQ0/b;

    sget-object p1, LR0/m;->S:LH1/E;

    invoke-virtual {p0, p1}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, LR0/m;->N:Z

    sget-object p1, LQ0/c;->a:LD1/d;

    iput-object p1, p0, LR0/m;->O:LD1/c;

    sget-object p1, LD1/m;->I:LD1/m;

    iput-object p1, p0, LR0/m;->P:LD1/m;

    sget-object p1, LR0/e;->a:LR0/d;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, LR0/b;->K:LR0/b;

    iput-object p1, p0, LR0/m;->Q:Lkotlin/jvm/internal/l;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setWillNotDraw(Z)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    return-void
.end method


# virtual methods
.method public final dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v1, p0

    iget-object v0, v1, LR0/m;->J:LO0/t;

    iget-object v2, v0, LO0/t;->a:LO0/b;

    iget-object v3, v2, LO0/b;->a:Landroid/graphics/Canvas;

    move-object/from16 v4, p1

    iput-object v4, v2, LO0/b;->a:Landroid/graphics/Canvas;

    iget-object v4, v1, LR0/m;->O:LD1/c;

    iget-object v5, v1, LR0/m;->P:LD1/m;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v7

    int-to-float v7, v7

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v8, v6

    invoke-static {v7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    const/16 v10, 0x20

    shl-long/2addr v8, v10

    const-wide v10, 0xffffffffL

    and-long/2addr v6, v10

    or-long/2addr v6, v8

    iget-object v8, v1, LR0/m;->R:LR0/c;

    iget-object v9, v1, LR0/m;->Q:Lkotlin/jvm/internal/l;

    iget-object v10, v1, LR0/m;->K:LQ0/b;

    iget-object v11, v10, LQ0/b;->J:LB/d;

    invoke-virtual {v11}, LB/d;->m()LD1/c;

    move-result-object v11

    iget-object v12, v10, LQ0/b;->J:LB/d;

    invoke-virtual {v12}, LB/d;->r()LD1/m;

    move-result-object v13

    invoke-virtual {v12}, LB/d;->j()LO0/s;

    move-result-object v14

    move-object/from16 p1, v14

    invoke-virtual {v12}, LB/d;->s()J

    move-result-wide v14

    iget-object v1, v12, LB/d;->K:Ljava/lang/Object;

    check-cast v1, LR0/c;

    invoke-virtual {v12, v4}, LB/d;->D(LD1/c;)V

    invoke-virtual {v12, v5}, LB/d;->F(LD1/m;)V

    invoke-virtual {v12, v2}, LB/d;->C(LO0/s;)V

    invoke-virtual {v12, v6, v7}, LB/d;->G(J)V

    iput-object v8, v12, LB/d;->K:Ljava/lang/Object;

    invoke-virtual {v2}, LO0/b;->g()V

    :try_start_0
    invoke-interface {v9, v10}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v2}, LO0/b;->b()V

    invoke-virtual {v12, v11}, LB/d;->D(LD1/c;)V

    invoke-virtual {v12, v13}, LB/d;->F(LD1/m;)V

    move-object/from16 v4, p1

    invoke-virtual {v12, v4}, LB/d;->C(LO0/s;)V

    invoke-virtual {v12, v14, v15}, LB/d;->G(J)V

    iput-object v1, v12, LB/d;->K:Ljava/lang/Object;

    iget-object v0, v0, LO0/t;->a:LO0/b;

    iput-object v3, v0, LO0/b;->a:Landroid/graphics/Canvas;

    const/4 v0, 0x0

    move-object/from16 v3, p0

    iput-boolean v0, v3, LR0/m;->L:Z

    return-void

    :catchall_0
    move-exception v0

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object v5, v0

    invoke-virtual {v2}, LO0/b;->b()V

    invoke-virtual {v12, v11}, LB/d;->D(LD1/c;)V

    invoke-virtual {v12, v13}, LB/d;->F(LD1/m;)V

    invoke-virtual {v12, v4}, LB/d;->C(LO0/s;)V

    invoke-virtual {v12, v14, v15}, LB/d;->G(J)V

    iput-object v1, v12, LB/d;->K:Ljava/lang/Object;

    throw v5
.end method

.method public final forceLayout()V
    .locals 0

    return-void
.end method

.method public final getCanUseCompositingLayer$ui_graphics_release()Z
    .locals 1

    iget-boolean v0, p0, LR0/m;->N:Z

    return v0
.end method

.method public final getCanvasHolder()LO0/t;
    .locals 1

    iget-object v0, p0, LR0/m;->J:LO0/t;

    return-object v0
.end method

.method public final getOwnerView()Landroid/view/View;
    .locals 1

    iget-object v0, p0, LR0/m;->I:LS0/a;

    return-object v0
.end method

.method public final hasOverlappingRendering()Z
    .locals 1

    iget-boolean v0, p0, LR0/m;->N:Z

    return v0
.end method

.method public final invalidate()V
    .locals 1

    iget-boolean v0, p0, LR0/m;->L:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, LR0/m;->L:Z

    invoke-super {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final onLayout(ZIIII)V
    .locals 0

    return-void
.end method

.method public final setCanUseCompositingLayer$ui_graphics_release(Z)V
    .locals 1

    iget-boolean v0, p0, LR0/m;->N:Z

    if-eq v0, p1, :cond_0

    iput-boolean p1, p0, LR0/m;->N:Z

    invoke-virtual {p0}, LR0/m;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setInvalidated(Z)V
    .locals 0

    iput-boolean p1, p0, LR0/m;->L:Z

    return-void
.end method
