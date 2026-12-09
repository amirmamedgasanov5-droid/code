.class public final LO0/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LO0/z;


# static fields
.field public static f:Z = true


# instance fields
.field public final a:Lh1/v;

.field public final b:Ljava/lang/Object;

.field public c:LS0/b;

.field public d:Z

.field public final e:LO0/d;


# direct methods
.method public constructor <init>(Lh1/v;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LO0/f;->a:Lh1/v;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, LO0/f;->b:Ljava/lang/Object;

    new-instance v0, LO0/d;

    invoke-direct {v0, p0}, LO0/d;-><init>(LO0/f;)V

    iput-object v0, p0, LO0/f;->e:LO0/d;

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-boolean v2, p0, LO0/f;->d:Z

    if-nez v2, :cond_0

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, LO0/f;->d:Z

    :cond_0
    new-instance v0, LO0/e;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, LO0/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method


# virtual methods
.method public final a(LR0/c;)V
    .locals 2

    iget-object v0, p0, LO0/f;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p1, LR0/c;->s:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    iput-boolean v1, p1, LR0/c;->s:Z

    invoke-virtual {p1}, LR0/c;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method public final b()LR0/c;
    .locals 5

    iget-object v0, p0, LO0/f;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, LO0/f;->a:Lh1/v;

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_0

    invoke-static {v1}, LO0/a;->a(Lh1/v;)J

    :cond_0
    if-lt v2, v3, :cond_1

    new-instance v1, LR0/h;

    invoke-direct {v1}, LR0/h;-><init>()V

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :cond_1
    sget-boolean v1, LO0/f;->f:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_2

    :try_start_1
    new-instance v1, LR0/f;

    iget-object v2, p0, LO0/f;->a:Lh1/v;

    new-instance v3, LO0/t;

    invoke-direct {v3}, LO0/t;-><init>()V

    new-instance v4, LQ0/b;

    invoke-direct {v4}, LQ0/b;-><init>()V

    invoke-direct {v1, v2, v3, v4}, LR0/f;-><init>(Lh1/v;LO0/t;LQ0/b;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    const/4 v1, 0x0

    :try_start_2
    sput-boolean v1, LO0/f;->f:Z

    new-instance v1, LR0/j;

    iget-object v2, p0, LO0/f;->a:Lh1/v;

    invoke-virtual {p0, v2}, LO0/f;->c(Lh1/v;)LS0/a;

    move-result-object v2

    invoke-direct {v1, v2}, LR0/j;-><init>(LS0/a;)V

    goto :goto_0

    :cond_2
    new-instance v1, LR0/j;

    iget-object v2, p0, LO0/f;->a:Lh1/v;

    invoke-virtual {p0, v2}, LO0/f;->c(Lh1/v;)LS0/a;

    move-result-object v2

    invoke-direct {v1, v2}, LR0/j;-><init>(LS0/a;)V

    :goto_0
    new-instance v2, LR0/c;

    invoke-direct {v2, v1}, LR0/c;-><init>(LR0/e;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object v2

    :goto_1
    monitor-exit v0

    throw v1
.end method

.method public final c(Lh1/v;)LS0/a;
    .locals 3

    iget-object v0, p0, LO0/f;->c:LS0/b;

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, LS0/b;

    invoke-direct {v1, v0}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v2, 0x7f090066

    invoke-virtual {v1, v2, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    const/4 v0, -0x1

    invoke-virtual {p1, v1, v0}, Lh1/v;->addView(Landroid/view/View;I)V

    iput-object v1, p0, LO0/f;->c:LS0/b;

    move-object v0, v1

    :cond_0
    return-object v0
.end method
