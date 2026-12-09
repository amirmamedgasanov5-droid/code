.class public final Lg1/A0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:I

.field public b:Ljava/lang/Object;

.field public c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;

.field public e:Ljava/lang/Object;

.field public f:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x20

    .line 12
    new-array v1, v0, [Le1/n;

    iput-object v1, p0, Lg1/A0;->b:Ljava/lang/Object;

    .line 13
    new-array v1, v0, [F

    iput-object v1, p0, Lg1/A0;->c:Ljava/lang/Object;

    .line 14
    new-array v0, v0, [B

    iput-object v0, p0, Lg1/A0;->d:Ljava/lang/Object;

    .line 15
    sget-object v0, LO/U;->a:LO/M;

    .line 16
    new-instance v0, LO/M;

    invoke-direct {v0}, LO/M;-><init>()V

    .line 17
    iput-object v0, p0, Lg1/A0;->e:Ljava/lang/Object;

    .line 18
    new-instance v0, LO/M;

    invoke-direct {v0}, LO/M;-><init>()V

    .line 19
    iput-object v0, p0, Lg1/A0;->f:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 2
    iput v0, p0, Lg1/A0;->a:I

    .line 3
    iput-object p1, p0, Lg1/A0;->b:Ljava/lang/Object;

    .line 4
    sget-object p1, Lk/n;->b:Landroid/graphics/PorterDuff$Mode;

    .line 5
    const-class p1, Lk/n;

    monitor-enter p1

    .line 6
    :try_start_0
    sget-object v0, Lk/n;->c:Lk/n;

    if-nez v0, :cond_0

    .line 7
    invoke-static {}, Lk/n;->b()V

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    .line 8
    :cond_0
    :goto_0
    sget-object v0, Lk/n;->c:Lk/n;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p1

    .line 9
    iput-object v0, p0, Lg1/A0;->c:Ljava/lang/Object;

    return-void

    .line 10
    :goto_1
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method


# virtual methods
.method public a()V
    .locals 5

    iget-object v0, p0, Lg1/A0;->b:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_6

    iget-object v2, p0, Lg1/A0;->d:Ljava/lang/Object;

    check-cast v2, Lk/G0;

    if-eqz v2, :cond_4

    iget-object v2, p0, Lg1/A0;->f:Ljava/lang/Object;

    check-cast v2, Lk/G0;

    if-nez v2, :cond_0

    new-instance v2, Lk/G0;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lg1/A0;->f:Ljava/lang/Object;

    :cond_0
    iget-object v2, p0, Lg1/A0;->f:Ljava/lang/Object;

    check-cast v2, Lk/G0;

    const/4 v3, 0x0

    iput-object v3, v2, Lk/G0;->a:Landroid/content/res/ColorStateList;

    const/4 v4, 0x0

    iput-boolean v4, v2, Lk/G0;->d:Z

    iput-object v3, v2, Lk/G0;->b:Landroid/graphics/PorterDuff$Mode;

    iput-boolean v4, v2, Lk/G0;->c:Z

    sget-object v3, LV1/x;->a:Ljava/lang/reflect/Field;

    invoke-static {v0}, LV1/r;->c(Landroid/view/View;)Landroid/content/res/ColorStateList;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    iput-boolean v4, v2, Lk/G0;->d:Z

    iput-object v3, v2, Lk/G0;->a:Landroid/content/res/ColorStateList;

    :cond_1
    invoke-static {v0}, LV1/r;->d(Landroid/view/View;)Landroid/graphics/PorterDuff$Mode;

    move-result-object v3

    if-eqz v3, :cond_2

    iput-boolean v4, v2, Lk/G0;->c:Z

    iput-object v3, v2, Lk/G0;->b:Landroid/graphics/PorterDuff$Mode;

    :cond_2
    iget-boolean v3, v2, Lk/G0;->d:Z

    if-nez v3, :cond_3

    iget-boolean v3, v2, Lk/G0;->c:Z

    if-eqz v3, :cond_4

    :cond_3
    invoke-virtual {v0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v0

    invoke-static {v1, v2, v0}, Lk/n;->c(Landroid/graphics/drawable/Drawable;Lk/G0;[I)V

    return-void

    :cond_4
    iget-object v2, p0, Lg1/A0;->e:Ljava/lang/Object;

    check-cast v2, Lk/G0;

    if-eqz v2, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v0

    invoke-static {v1, v2, v0}, Lk/n;->c(Landroid/graphics/drawable/Drawable;Lk/G0;[I)V

    goto :goto_0

    :cond_5
    iget-object v2, p0, Lg1/A0;->d:Ljava/lang/Object;

    check-cast v2, Lk/G0;

    if-eqz v2, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v0

    invoke-static {v1, v2, v0}, Lk/n;->c(Landroid/graphics/drawable/Drawable;Lk/G0;[I)V

    :cond_6
    :goto_0
    return-void
.end method

.method public b(Landroid/util/AttributeSet;I)V
    .locals 9

    iget-object v0, p0, Lg1/A0;->b:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v4, Lg/a;->t:[I

    invoke-static {v1, p1, v4, p2}, LB/d;->w(Landroid/content/Context;Landroid/util/AttributeSet;[II)LB/d;

    move-result-object v1

    iget-object v2, v1, LB/d;->K:Ljava/lang/Object;

    move-object v8, v2

    check-cast v8, Landroid/content/res/TypedArray;

    iget-object v2, p0, Lg1/A0;->b:Ljava/lang/Object;

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v5, v1, LB/d;->K:Ljava/lang/Object;

    move-object v6, v5

    check-cast v6, Landroid/content/res/TypedArray;

    move-object v5, p1

    move v7, p2

    invoke-static/range {v2 .. v7}, LV1/x;->c(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;I)V

    const/4 p1, 0x0

    :try_start_0
    invoke-virtual {v8, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    const/4 v2, -0x1

    if-eqz p2, :cond_0

    invoke-virtual {v8, p1, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    iput p1, p0, Lg1/A0;->a:I

    iget-object p1, p0, Lg1/A0;->c:Ljava/lang/Object;

    check-cast p1, Lk/n;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    iget v3, p0, Lg1/A0;->a:I

    monitor-enter p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v4, p1, Lk/n;->a:Lk/n0;

    invoke-virtual {v4, p2, v3}, Lk/n0;->f(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    monitor-exit p1

    if-eqz p2, :cond_0

    invoke-virtual {p0, p2}, Lg1/A0;->d(Landroid/content/res/ColorStateList;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catchall_1
    move-exception p2

    :try_start_3
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw p2

    :cond_0
    :goto_0
    const/4 p1, 0x1

    invoke-virtual {v8, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {v1, p1}, LB/d;->k(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-static {v0, p1}, LV1/r;->e(Landroid/view/View;Landroid/content/res/ColorStateList;)V

    :cond_1
    const/4 p1, 0x2

    invoke-virtual {v8, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-virtual {v8, p1, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lk/N;->b(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;

    move-result-object p1

    invoke-static {v0, p1}, LV1/r;->f(Landroid/view/View;Landroid/graphics/PorterDuff$Mode;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_2
    invoke-virtual {v1}, LB/d;->z()V

    return-void

    :goto_1
    invoke-virtual {v1}, LB/d;->z()V

    throw p1
.end method

.method public c(I)V
    .locals 3

    iput p1, p0, Lg1/A0;->a:I

    iget-object v0, p0, Lg1/A0;->c:Ljava/lang/Object;

    check-cast v0, Lk/n;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lg1/A0;->b:Ljava/lang/Object;

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    monitor-enter v0

    :try_start_0
    iget-object v2, v0, Lk/n;->a:Lk/n0;

    invoke-virtual {v2, v1, p1}, Lk/n0;->f(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lg1/A0;->d(Landroid/content/res/ColorStateList;)V

    invoke-virtual {p0}, Lg1/A0;->a()V

    return-void
.end method

.method public d(Landroid/content/res/ColorStateList;)V
    .locals 1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lg1/A0;->d:Ljava/lang/Object;

    check-cast v0, Lk/G0;

    if-nez v0, :cond_0

    new-instance v0, Lk/G0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lg1/A0;->d:Ljava/lang/Object;

    :cond_0
    iget-object v0, p0, Lg1/A0;->d:Ljava/lang/Object;

    check-cast v0, Lk/G0;

    iput-object p1, v0, Lk/G0;->a:Landroid/content/res/ColorStateList;

    const/4 p1, 0x1

    iput-boolean p1, v0, Lk/G0;->d:Z

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    iput-object p1, p0, Lg1/A0;->d:Ljava/lang/Object;

    :goto_0
    invoke-virtual {p0}, Lg1/A0;->a()V

    return-void
.end method

.method public e(Landroid/content/res/ColorStateList;)V
    .locals 1

    iget-object v0, p0, Lg1/A0;->e:Ljava/lang/Object;

    check-cast v0, Lk/G0;

    if-nez v0, :cond_0

    new-instance v0, Lk/G0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lg1/A0;->e:Ljava/lang/Object;

    :cond_0
    iget-object v0, p0, Lg1/A0;->e:Ljava/lang/Object;

    check-cast v0, Lk/G0;

    iput-object p1, v0, Lk/G0;->a:Landroid/content/res/ColorStateList;

    const/4 p1, 0x1

    iput-boolean p1, v0, Lk/G0;->d:Z

    invoke-virtual {p0}, Lg1/A0;->a()V

    return-void
.end method

.method public f(Landroid/graphics/PorterDuff$Mode;)V
    .locals 1

    iget-object v0, p0, Lg1/A0;->e:Ljava/lang/Object;

    check-cast v0, Lk/G0;

    if-nez v0, :cond_0

    new-instance v0, Lk/G0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lg1/A0;->e:Ljava/lang/Object;

    :cond_0
    iget-object v0, p0, Lg1/A0;->e:Ljava/lang/Object;

    check-cast v0, Lk/G0;

    iput-object p1, v0, Lk/G0;->b:Landroid/graphics/PorterDuff$Mode;

    const/4 p1, 0x1

    iput-boolean p1, v0, Lk/G0;->c:Z

    invoke-virtual {p0}, Lg1/A0;->a()V

    return-void
.end method
