.class public final LY/q0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final u:Ljava/util/WeakHashMap;


# instance fields
.field public final a:LY/a;

.field public final b:LY/a;

.field public final c:LY/a;

.field public final d:LY/a;

.field public final e:LY/a;

.field public final f:LY/a;

.field public final g:LY/a;

.field public final h:LY/a;

.field public final i:LY/a;

.field public final j:LY/o0;

.field public final k:LY/o0;

.field public final l:LY/o0;

.field public final m:LY/o0;

.field public final n:LY/o0;

.field public final o:LY/o0;

.field public final p:LY/o0;

.field public final q:LY/o0;

.field public final r:Z

.field public s:I

.field public final t:LY/O;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, LY/q0;->u:Ljava/util/WeakHashMap;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 16

    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const-string v1, "captionBar"

    const/4 v2, 0x4

    invoke-static {v2, v1}, LY/b;->c(ILjava/lang/String;)LY/a;

    move-result-object v1

    iput-object v1, v0, LY/q0;->a:LY/a;

    const/16 v1, 0x80

    const-string v3, "displayCutout"

    invoke-static {v1, v3}, LY/b;->c(ILjava/lang/String;)LY/a;

    move-result-object v1

    iput-object v1, v0, LY/q0;->b:LY/a;

    const-string v3, "ime"

    const/16 v4, 0x8

    invoke-static {v4, v3}, LY/b;->c(ILjava/lang/String;)LY/a;

    move-result-object v3

    iput-object v3, v0, LY/q0;->c:LY/a;

    const/16 v5, 0x20

    const-string v6, "mandatorySystemGestures"

    invoke-static {v5, v6}, LY/b;->c(ILjava/lang/String;)LY/a;

    move-result-object v5

    iput-object v5, v0, LY/q0;->d:LY/a;

    const-string v6, "navigationBars"

    const/4 v7, 0x2

    invoke-static {v7, v6}, LY/b;->c(ILjava/lang/String;)LY/a;

    move-result-object v6

    iput-object v6, v0, LY/q0;->e:LY/a;

    const-string v6, "statusBars"

    const/4 v8, 0x1

    invoke-static {v8, v6}, LY/b;->c(ILjava/lang/String;)LY/a;

    move-result-object v6

    iput-object v6, v0, LY/q0;->f:LY/a;

    const-string v6, "systemBars"

    const/4 v9, 0x7

    invoke-static {v9, v6}, LY/b;->c(ILjava/lang/String;)LY/a;

    move-result-object v6

    iput-object v6, v0, LY/q0;->g:LY/a;

    const/16 v10, 0x10

    const-string v11, "systemGestures"

    invoke-static {v10, v11}, LY/b;->c(ILjava/lang/String;)LY/a;

    move-result-object v10

    iput-object v10, v0, LY/q0;->h:LY/a;

    const-string v11, "tappableElement"

    const/16 v12, 0x40

    invoke-static {v12, v11}, LY/b;->c(ILjava/lang/String;)LY/a;

    move-result-object v11

    iput-object v11, v0, LY/q0;->i:LY/a;

    sget-object v13, LN1/b;->e:LN1/b;

    new-instance v14, LY/o0;

    invoke-static {v13}, LY/c;->o(LN1/b;)LY/T;

    move-result-object v13

    const-string v15, "waterfall"

    invoke-direct {v14, v13, v15}, LY/o0;-><init>(LY/T;Ljava/lang/String;)V

    iput-object v14, v0, LY/q0;->j:LY/o0;

    new-instance v13, LY/m0;

    invoke-direct {v13, v6, v3}, LY/m0;-><init>(LY/p0;LY/p0;)V

    new-instance v3, LY/m0;

    invoke-direct {v3, v13, v1}, LY/m0;-><init>(LY/p0;LY/p0;)V

    new-instance v1, LY/m0;

    invoke-direct {v1, v11, v5}, LY/m0;-><init>(LY/p0;LY/p0;)V

    new-instance v3, LY/m0;

    invoke-direct {v3, v1, v10}, LY/m0;-><init>(LY/p0;LY/p0;)V

    new-instance v1, LY/m0;

    invoke-direct {v1, v3, v14}, LY/m0;-><init>(LY/p0;LY/p0;)V

    const-string v1, "captionBarIgnoringVisibility"

    invoke-static {v2, v1}, LY/b;->d(ILjava/lang/String;)LY/o0;

    move-result-object v1

    iput-object v1, v0, LY/q0;->k:LY/o0;

    const-string v1, "navigationBarsIgnoringVisibility"

    invoke-static {v7, v1}, LY/b;->d(ILjava/lang/String;)LY/o0;

    move-result-object v1

    iput-object v1, v0, LY/q0;->l:LY/o0;

    const-string v1, "statusBarsIgnoringVisibility"

    invoke-static {v8, v1}, LY/b;->d(ILjava/lang/String;)LY/o0;

    move-result-object v1

    iput-object v1, v0, LY/q0;->m:LY/o0;

    const-string v1, "systemBarsIgnoringVisibility"

    invoke-static {v9, v1}, LY/b;->d(ILjava/lang/String;)LY/o0;

    move-result-object v1

    iput-object v1, v0, LY/q0;->n:LY/o0;

    const-string v1, "tappableElementIgnoringVisibility"

    invoke-static {v12, v1}, LY/b;->d(ILjava/lang/String;)LY/o0;

    move-result-object v1

    iput-object v1, v0, LY/q0;->o:LY/o0;

    const-string v1, "imeAnimationTarget"

    invoke-static {v4, v1}, LY/b;->d(ILjava/lang/String;)LY/o0;

    move-result-object v1

    iput-object v1, v0, LY/q0;->p:LY/o0;

    const-string v1, "imeAnimationSource"

    invoke-static {v4, v1}, LY/b;->d(ILjava/lang/String;)LY/o0;

    move-result-object v1

    iput-object v1, v0, LY/q0;->q:LY/o0;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v2, v1, Landroid/view/View;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    check-cast v1, Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object v1, v3

    :goto_0
    if-eqz v1, :cond_1

    const v2, 0x7f09004e

    invoke-virtual {v1, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v3

    :goto_1
    instance-of v2, v1, Ljava/lang/Boolean;

    if-eqz v2, :cond_2

    move-object v3, v1

    check-cast v3, Ljava/lang/Boolean;

    :cond_2
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :goto_2
    iput-boolean v1, v0, LY/q0;->r:Z

    new-instance v1, LY/O;

    invoke-direct {v1, v0}, LY/O;-><init>(LY/q0;)V

    iput-object v1, v0, LY/q0;->t:LY/O;

    return-void
.end method

.method public static a(LY/q0;LV1/V;)V
    .locals 5

    iget-object v0, p0, LY/q0;->a:LY/a;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, LY/a;->f(LV1/V;I)V

    iget-object v0, p0, LY/q0;->c:LY/a;

    invoke-virtual {v0, p1, v1}, LY/a;->f(LV1/V;I)V

    iget-object v0, p0, LY/q0;->b:LY/a;

    invoke-virtual {v0, p1, v1}, LY/a;->f(LV1/V;I)V

    iget-object v0, p0, LY/q0;->e:LY/a;

    invoke-virtual {v0, p1, v1}, LY/a;->f(LV1/V;I)V

    iget-object v0, p0, LY/q0;->f:LY/a;

    invoke-virtual {v0, p1, v1}, LY/a;->f(LV1/V;I)V

    iget-object v0, p0, LY/q0;->g:LY/a;

    invoke-virtual {v0, p1, v1}, LY/a;->f(LV1/V;I)V

    iget-object v0, p0, LY/q0;->h:LY/a;

    invoke-virtual {v0, p1, v1}, LY/a;->f(LV1/V;I)V

    iget-object v0, p0, LY/q0;->i:LY/a;

    invoke-virtual {v0, p1, v1}, LY/a;->f(LV1/V;I)V

    iget-object v0, p0, LY/q0;->d:LY/a;

    invoke-virtual {v0, p1, v1}, LY/a;->f(LV1/V;I)V

    iget-object v0, p0, LY/q0;->k:LY/o0;

    iget-object v2, p1, LV1/V;->a:LV1/S;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, LV1/S;->h(I)LN1/b;

    move-result-object v2

    invoke-static {v2}, LY/c;->o(LN1/b;)LY/T;

    move-result-object v2

    invoke-virtual {v0, v2}, LY/o0;->f(LY/T;)V

    iget-object v0, p0, LY/q0;->l:LY/o0;

    iget-object v2, p1, LV1/V;->a:LV1/S;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, LV1/S;->h(I)LN1/b;

    move-result-object v2

    invoke-static {v2}, LY/c;->o(LN1/b;)LY/T;

    move-result-object v2

    invoke-virtual {v0, v2}, LY/o0;->f(LY/T;)V

    iget-object v0, p0, LY/q0;->m:LY/o0;

    iget-object v2, p1, LV1/V;->a:LV1/S;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, LV1/S;->h(I)LN1/b;

    move-result-object v2

    invoke-static {v2}, LY/c;->o(LN1/b;)LY/T;

    move-result-object v2

    invoke-virtual {v0, v2}, LY/o0;->f(LY/T;)V

    iget-object v0, p0, LY/q0;->n:LY/o0;

    iget-object v2, p1, LV1/V;->a:LV1/S;

    const/4 v4, 0x7

    invoke-virtual {v2, v4}, LV1/S;->h(I)LN1/b;

    move-result-object v2

    invoke-static {v2}, LY/c;->o(LN1/b;)LY/T;

    move-result-object v2

    invoke-virtual {v0, v2}, LY/o0;->f(LY/T;)V

    iget-object v0, p0, LY/q0;->o:LY/o0;

    iget-object v2, p1, LV1/V;->a:LV1/S;

    const/16 v4, 0x40

    invoke-virtual {v2, v4}, LV1/S;->h(I)LN1/b;

    move-result-object v2

    invoke-static {v2}, LY/c;->o(LN1/b;)LY/T;

    move-result-object v2

    invoke-virtual {v0, v2}, LY/o0;->f(LY/T;)V

    iget-object p1, p1, LV1/V;->a:LV1/S;

    invoke-virtual {p1}, LV1/S;->f()LV1/d;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, LV1/d;->a()LN1/b;

    move-result-object p1

    iget-object p0, p0, LY/q0;->j:LY/o0;

    invoke-static {p1}, LY/c;->o(LN1/b;)LY/T;

    move-result-object p1

    invoke-virtual {p0, p1}, LY/o0;->f(LY/T;)V

    :cond_0
    sget-object p0, LF0/q;->c:Ljava/lang/Object;

    monitor-enter p0

    :try_start_0
    sget-object p1, LF0/q;->j:LF0/c;

    iget-object p1, p1, LF0/d;->h:LO/M;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, LO/M;->h()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p1, v3, :cond_1

    move v1, v3

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_1
    :goto_0
    monitor-exit p0

    if-eqz v1, :cond_2

    invoke-static {}, LF0/q;->a()V

    :cond_2
    return-void

    :goto_1
    monitor-exit p0

    throw p1
.end method
