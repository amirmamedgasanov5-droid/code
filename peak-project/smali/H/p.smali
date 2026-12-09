.class public final synthetic LH/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LC/a;


# instance fields
.field public final synthetic I:LH/r;

.field public final synthetic J:LH/q;

.field public final synthetic K:I

.field public final synthetic L:Landroid/util/Size;

.field public final synthetic M:Landroid/graphics/Rect;

.field public final synthetic N:I

.field public final synthetic O:Z

.field public final synthetic P:Lz/s;


# direct methods
.method public synthetic constructor <init>(LH/r;LH/q;ILandroid/util/Size;Landroid/graphics/Rect;IZLz/s;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LH/p;->I:LH/r;

    iput-object p2, p0, LH/p;->J:LH/q;

    iput p3, p0, LH/p;->K:I

    iput-object p4, p0, LH/p;->L:Landroid/util/Size;

    iput-object p5, p0, LH/p;->M:Landroid/graphics/Rect;

    iput p6, p0, LH/p;->N:I

    iput-boolean p7, p0, LH/p;->O:Z

    iput-object p8, p0, LH/p;->P:Lz/s;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)LW3/a;
    .locals 11

    iget-object v0, p0, LH/p;->J:LH/q;

    move-object v2, p1

    check-cast v2, Landroid/view/Surface;

    iget-object p1, p0, LH/p;->I:LH/r;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    invoke-virtual {v0}, Lz/D;->d()V
    :try_end_0
    .catch Lz/C; {:try_start_0 .. :try_end_0} :catch_0

    new-instance v10, LH/s;

    iget-object v1, p1, LH/r;->f:Lz/f;

    iget-object v4, v1, Lz/f;->a:Landroid/util/Size;

    iget-boolean v8, p0, LH/p;->O:Z

    iget-object v9, p0, LH/p;->P:Lz/s;

    iget v3, p0, LH/p;->K:I

    iget-object v5, p0, LH/p;->L:Landroid/util/Size;

    iget-object v6, p0, LH/p;->M:Landroid/graphics/Rect;

    iget v7, p0, LH/p;->N:I

    move-object v1, v10

    invoke-direct/range {v1 .. v9}, LH/s;-><init>(Landroid/view/Surface;ILandroid/util/Size;Landroid/util/Size;Landroid/graphics/Rect;IZLz/s;)V

    new-instance v1, LG1/a;

    const/4 v2, 0x6

    invoke-direct {v1, v2, v0}, LG1/a;-><init>(ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v0

    iget-object v2, v10, LH/s;->R:LI1/l;

    iget-object v2, v2, LI1/l;->J:LI1/k;

    invoke-virtual {v2, v1, v0}, LI1/h;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    iput-object v10, p1, LH/r;->i:LH/s;

    invoke-static {v10}, LC/h;->c(Ljava/lang/Object;)LC/j;

    move-result-object p1

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v0, LC/j;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, LC/j;-><init>(ILjava/lang/Object;)V

    move-object p1, v0

    :goto_0
    return-object p1
.end method
