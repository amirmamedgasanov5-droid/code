.class public final LC2/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LA2/f;

.field public final b:LA2/e;

.field public final c:Lg4/a;

.field public final d:Ljava/util/LinkedHashMap;

.field public e:Z

.field public f:Landroid/os/Bundle;

.field public g:Z

.field public h:Z


# direct methods
.method public constructor <init>(LA2/f;LA2/e;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LC2/b;->a:LA2/f;

    iput-object p2, p0, LC2/b;->b:LA2/e;

    new-instance p1, Lg4/a;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lg4/a;-><init>(I)V

    iput-object p1, p0, LC2/b;->c:Lg4/a;

    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, LC2/b;->d:Ljava/util/LinkedHashMap;

    const/4 p1, 0x1

    iput-boolean p1, p0, LC2/b;->h:Z

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget-object v0, p0, LC2/b;->a:LA2/f;

    invoke-interface {v0}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v1

    iget-object v1, v1, Landroidx/lifecycle/w;->c:Landroidx/lifecycle/p;

    sget-object v2, Landroidx/lifecycle/p;->J:Landroidx/lifecycle/p;

    if-ne v1, v2, :cond_1

    iget-boolean v1, p0, LC2/b;->e:Z

    if-nez v1, :cond_0

    iget-object v1, p0, LC2/b;->b:LA2/e;

    invoke-virtual {v1}, LA2/e;->invoke()Ljava/lang/Object;

    invoke-interface {v0}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v0

    new-instance v1, LC2/a;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p0}, LC2/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, LC2/b;->e:Z

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "SavedStateRegistry was already attached."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Restarter must be created only during owner\'s initialization stage"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
