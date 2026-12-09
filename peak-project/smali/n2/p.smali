.class public final Ln2/p;
.super LP3/Y;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/d0;
.implements Lb/F;
.implements Le/f;
.implements LA2/f;
.implements Ln2/D;


# instance fields
.field public final I:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

.field public final J:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

.field public final K:Landroid/os/Handler;

.field public final L:Ln2/z;

.field public final synthetic M:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln2/p;->M:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Ln2/z;

    invoke-direct {v1}, Ln2/z;-><init>()V

    iput-object v1, p0, Ln2/p;->L:Ln2/z;

    iput-object p1, p0, Ln2/p;->I:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    iput-object p1, p0, Ln2/p;->J:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    iput-object v0, p0, Ln2/p;->K:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    return-void
.end method

.method public final b()Lb/l;
    .locals 1

    iget-object v0, p0, Ln2/p;->M:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    iget-object v0, v0, Lb/n;->P:Lb/l;

    return-object v0
.end method

.method public final c()Lb/D;
    .locals 1

    iget-object v0, p0, Ln2/p;->M:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    invoke-virtual {v0}, Lb/n;->c()Lb/D;

    move-result-object v0

    return-object v0
.end method

.method public final d()Lo0/p;
    .locals 1

    iget-object v0, p0, Ln2/p;->M:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    iget-object v0, v0, Lb/n;->L:Lo0/p;

    iget-object v0, v0, Lo0/p;->K:Ljava/lang/Object;

    check-cast v0, Lo0/p;

    return-object v0
.end method

.method public final e(I)Landroid/view/View;
    .locals 1

    iget-object v0, p0, Ln2/p;->M:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public final f()Landroidx/lifecycle/c0;
    .locals 1

    iget-object v0, p0, Ln2/p;->M:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    invoke-virtual {v0}, Lb/n;->f()Landroidx/lifecycle/c0;

    move-result-object v0

    return-object v0
.end method

.method public final g()Z
    .locals 1

    iget-object v0, p0, Ln2/p;->M:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final i()Landroidx/lifecycle/w;
    .locals 1

    iget-object v0, p0, Ln2/p;->M:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    iget-object v0, v0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->c0:Landroidx/lifecycle/w;

    return-object v0
.end method
