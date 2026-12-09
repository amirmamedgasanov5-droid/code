.class public Ln2/j;
.super Ln2/n;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final A0:Ln2/g;

.field public final B0:Ln2/h;

.field public C0:I

.field public D0:I

.field public E0:Z

.field public F0:Z

.field public G0:I

.field public H0:Z

.field public final I0:Lq3/i;

.field public J0:Landroid/app/Dialog;

.field public K0:Z

.field public L0:Z

.field public M0:Z

.field public N0:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ln2/n;-><init>()V

    new-instance v0, LB/c;

    const/16 v1, 0x9

    invoke-direct {v0, v1, p0}, LB/c;-><init>(ILjava/lang/Object;)V

    new-instance v0, Ln2/g;

    invoke-direct {v0, p0}, Ln2/g;-><init>(Ln2/j;)V

    iput-object v0, p0, Ln2/j;->A0:Ln2/g;

    new-instance v0, Ln2/h;

    invoke-direct {v0, p0}, Ln2/h;-><init>(Ln2/j;)V

    iput-object v0, p0, Ln2/j;->B0:Ln2/h;

    const/4 v0, 0x0

    iput v0, p0, Ln2/j;->C0:I

    iput v0, p0, Ln2/j;->D0:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Ln2/j;->E0:Z

    iput-boolean v1, p0, Ln2/j;->F0:Z

    const/4 v1, -0x1

    iput v1, p0, Ln2/j;->G0:I

    new-instance v1, Lq3/i;

    const/16 v2, 0x14

    invoke-direct {v1, v2, p0}, Lq3/i;-><init>(ILjava/lang/Object;)V

    iput-object v1, p0, Ln2/j;->I0:Lq3/i;

    iput-boolean v0, p0, Ln2/j;->N0:Z

    return-void
.end method


# virtual methods
.method public final A()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Ln2/n;->k0:Z

    iget-boolean v1, p0, Ln2/j;->M0:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Ln2/j;->L0:Z

    if-nez v1, :cond_0

    iput-boolean v0, p0, Ln2/j;->L0:Z

    :cond_0
    iget-object v0, p0, Ln2/n;->u0:Landroidx/lifecycle/E;

    iget-object v1, p0, Ln2/j;->I0:Lq3/i;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/C;->i(Landroidx/lifecycle/F;)V

    return-void
.end method

.method public final B(Landroid/os/Bundle;)Landroid/view/LayoutInflater;
    .locals 8

    invoke-super {p0, p1}, Ln2/n;->B(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    move-result-object p1

    iget-boolean v0, p0, Ln2/j;->F0:Z

    const/4 v1, 0x2

    const-string v2, "FragmentManager"

    if-eqz v0, :cond_a

    iget-boolean v3, p0, Ln2/j;->H0:Z

    if-eqz v3, :cond_0

    goto/16 :goto_6

    :cond_0
    if-nez v0, :cond_1

    goto :goto_5

    :cond_1
    iget-boolean v0, p0, Ln2/j;->N0:Z

    if-nez v0, :cond_7

    const/4 v0, 0x0

    const/4 v3, 0x1

    :try_start_0
    iput-boolean v3, p0, Ln2/j;->H0:Z

    invoke-virtual {p0}, Ln2/j;->J()Landroid/app/Dialog;

    move-result-object v4

    iput-object v4, p0, Ln2/j;->J0:Landroid/app/Dialog;

    iget-boolean v5, p0, Ln2/j;->F0:Z

    const/4 v6, 0x0

    if-eqz v5, :cond_6

    iget v5, p0, Ln2/j;->C0:I

    if-eq v5, v3, :cond_3

    if-eq v5, v1, :cond_3

    const/4 v7, 0x3

    if-eq v5, v7, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v4}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v5

    if-eqz v5, :cond_3

    const/16 v7, 0x18

    invoke-virtual {v5, v7}, Landroid/view/Window;->addFlags(I)V

    :cond_3
    invoke-virtual {v4, v3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    :goto_0
    iget-object v4, p0, Ln2/n;->a0:Ln2/p;

    if-nez v4, :cond_4

    goto :goto_1

    :cond_4
    iget-object v6, v4, Ln2/p;->J:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    :goto_1
    if-eqz v6, :cond_5

    iget-object v4, p0, Ln2/j;->J0:Landroid/app/Dialog;

    invoke-virtual {v4, v6}, Landroid/app/Dialog;->setOwnerActivity(Landroid/app/Activity;)V

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_4

    :cond_5
    :goto_2
    iget-object v4, p0, Ln2/j;->J0:Landroid/app/Dialog;

    iget-boolean v5, p0, Ln2/j;->E0:Z

    invoke-virtual {v4, v5}, Landroid/app/Dialog;->setCancelable(Z)V

    iget-object v4, p0, Ln2/j;->J0:Landroid/app/Dialog;

    iget-object v5, p0, Ln2/j;->A0:Ln2/g;

    invoke-virtual {v4, v5}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    iget-object v4, p0, Ln2/j;->J0:Landroid/app/Dialog;

    iget-object v5, p0, Ln2/j;->B0:Ln2/h;

    invoke-virtual {v4, v5}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iput-boolean v3, p0, Ln2/j;->N0:Z

    goto :goto_3

    :cond_6
    iput-object v6, p0, Ln2/j;->J0:Landroid/app/Dialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_3
    iput-boolean v0, p0, Ln2/j;->H0:Z

    goto :goto_5

    :goto_4
    iput-boolean v0, p0, Ln2/j;->H0:Z

    throw p1

    :cond_7
    :goto_5
    invoke-static {v2, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "get layout inflater for DialogFragment "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " from dialog context"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    iget-object v0, p0, Ln2/j;->J0:Landroid/app/Dialog;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/LayoutInflater;->cloneInContext(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    :cond_9
    return-object p1

    :cond_a
    :goto_6
    invoke-static {v2, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_c

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getting layout inflater for DialogFragment "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Ln2/j;->F0:Z

    if-nez v1, :cond_b

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "mShowsDialog = false: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "mCreatingDialog = true: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    :goto_7
    return-object p1
.end method

.method public final D(Landroid/os/Bundle;)V
    .locals 3

    iget-object v0, p0, Ln2/j;->J0:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->onSaveInstanceState()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "android:dialogShowing"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "android:savedDialogState"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_0
    iget v0, p0, Ln2/j;->C0:I

    if-eqz v0, :cond_1

    const-string v1, "android:style"

    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    :cond_1
    iget v0, p0, Ln2/j;->D0:I

    if-eqz v0, :cond_2

    const-string v1, "android:theme"

    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    :cond_2
    iget-boolean v0, p0, Ln2/j;->E0:Z

    if-nez v0, :cond_3

    const-string v1, "android:cancelable"

    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_3
    iget-boolean v0, p0, Ln2/j;->F0:Z

    if-nez v0, :cond_4

    const-string v1, "android:showsDialog"

    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_4
    iget v0, p0, Ln2/j;->G0:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_5

    const-string v1, "android:backStackId"

    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    :cond_5
    return-void
.end method

.method public final E()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Ln2/n;->k0:Z

    iget-object v0, p0, Ln2/j;->J0:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-boolean v1, p0, Ln2/j;->K0:Z

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    iget-object v0, p0, Ln2/j;->J0:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p0}, Landroidx/lifecycle/Q;->h(Landroid/view/View;Landroidx/lifecycle/u;)V

    const v1, 0x7f0900cb

    invoke-virtual {v0, v1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    const v1, 0x7f0900ca

    invoke-virtual {v0, v1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final F()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Ln2/n;->k0:Z

    iget-object v0, p0, Ln2/j;->J0:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->hide()V

    :cond_0
    return-void
.end method

.method public final G(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Ln2/n;->G(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V

    iget-object p1, p0, Ln2/j;->J0:Landroid/app/Dialog;

    if-eqz p1, :cond_0

    if-eqz p3, :cond_0

    const-string p1, "android:savedDialogState"

    invoke-virtual {p3, p1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p2, p0, Ln2/j;->J0:Landroid/app/Dialog;

    invoke-virtual {p2, p1}, Landroid/app/Dialog;->onRestoreInstanceState(Landroid/os/Bundle;)V

    :cond_0
    return-void
.end method

.method public J()Landroid/app/Dialog;
    .locals 3

    const/4 v0, 0x3

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onCreateDialog called for DialogFragment "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    new-instance v0, Lb/o;

    invoke-virtual {p0}, Ln2/n;->H()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Ln2/j;->D0:I

    invoke-direct {v0, v1, v2}, Lb/o;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method public final j()LP3/Y;
    .locals 2

    new-instance v0, Ln2/l;

    invoke-direct {v0, p0}, Ln2/l;-><init>(Ln2/n;)V

    new-instance v1, Ln2/i;

    invoke-direct {v1, p0, v0}, Ln2/i;-><init>(Ln2/j;Ln2/l;)V

    return-object v1
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 0

    return-void
.end method

.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 4

    iget-boolean p1, p0, Ln2/j;->K0:Z

    if-nez p1, :cond_7

    const-string p1, "FragmentManager"

    const/4 v0, 0x3

    invoke-static {p1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onDismiss called for DialogFragment "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-boolean p1, p0, Ln2/j;->L0:Z

    if-eqz p1, :cond_1

    goto/16 :goto_1

    :cond_1
    const/4 p1, 0x1

    iput-boolean p1, p0, Ln2/j;->L0:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Ln2/j;->M0:Z

    iget-object v1, p0, Ln2/j;->J0:Landroid/app/Dialog;

    if-eqz v1, :cond_2

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v1, p0, Ln2/j;->J0:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    :cond_2
    iput-boolean p1, p0, Ln2/j;->K0:Z

    iget v1, p0, Ln2/j;->G0:I

    if-ltz v1, :cond_4

    invoke-virtual {p0}, Ln2/n;->o()Ln2/z;

    move-result-object v0

    iget v1, p0, Ln2/j;->G0:I

    if-ltz v1, :cond_3

    new-instance v2, Ln2/y;

    invoke-direct {v2, v0, v1}, Ln2/y;-><init>(Ln2/z;I)V

    invoke-virtual {v0, v2, p1}, Ln2/z;->w(Ln2/x;Z)V

    const/4 p1, -0x1

    iput p1, p0, Ln2/j;->G0:I

    goto :goto_1

    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Bad id: "

    invoke-static {v1, v0}, Lk/A;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    invoke-virtual {p0}, Ln2/n;->o()Ln2/z;

    move-result-object v1

    new-instance v2, Ln2/a;

    invoke-direct {v2, v1}, Ln2/a;-><init>(Ln2/z;)V

    iput-boolean p1, v2, Ln2/a;->o:Z

    iget-object v1, p0, Ln2/n;->Z:Ln2/z;

    if-eqz v1, :cond_6

    iget-object v3, v2, Ln2/a;->p:Ln2/z;

    if-ne v1, v3, :cond_5

    goto :goto_0

    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot remove Fragment attached to a different FragmentManager. Fragment "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ln2/n;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is already attached to a FragmentManager."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    :goto_0
    new-instance v1, Ln2/G;

    invoke-direct {v1, v0, p0}, Ln2/G;-><init>(ILn2/n;)V

    invoke-virtual {v2, v1}, Ln2/a;->b(Ln2/G;)V

    invoke-virtual {v2, p1}, Ln2/a;->d(Z)I

    :cond_7
    :goto_1
    return-void
.end method

.method public final u()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Ln2/n;->k0:Z

    return-void
.end method

.method public final w(Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;)V
    .locals 1

    invoke-super {p0, p1}, Ln2/n;->w(Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;)V

    iget-object p1, p0, Ln2/n;->u0:Landroidx/lifecycle/E;

    iget-object v0, p0, Ln2/j;->I0:Lq3/i;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/C;->f(Landroidx/lifecycle/F;)V

    iget-boolean p1, p0, Ln2/j;->M0:Z

    if-nez p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Ln2/j;->L0:Z

    :cond_0
    return-void
.end method

.method public final x(Landroid/os/Bundle;)V
    .locals 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Ln2/n;->k0:Z

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    const-string v2, "android:support:fragments"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v3, p0, Ln2/n;->b0:Ln2/z;

    invoke-virtual {v3, v2}, Ln2/z;->Q(Landroid/os/Parcelable;)V

    iget-object v2, p0, Ln2/n;->b0:Ln2/z;

    iput-boolean v1, v2, Ln2/z;->E:Z

    iput-boolean v1, v2, Ln2/z;->F:Z

    iget-object v3, v2, Ln2/z;->L:Ln2/C;

    iput-boolean v1, v3, Ln2/C;->g:Z

    invoke-virtual {v2, v0}, Ln2/z;->t(I)V

    :cond_0
    iget-object v2, p0, Ln2/n;->b0:Ln2/z;

    iget v3, v2, Ln2/z;->s:I

    if-lt v3, v0, :cond_1

    goto :goto_0

    :cond_1
    iput-boolean v1, v2, Ln2/z;->E:Z

    iput-boolean v1, v2, Ln2/z;->F:Z

    iget-object v3, v2, Ln2/z;->L:Ln2/C;

    iput-boolean v1, v3, Ln2/C;->g:Z

    invoke-virtual {v2, v0}, Ln2/z;->t(I)V

    :goto_0
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    iget v2, p0, Ln2/n;->e0:I

    if-nez v2, :cond_2

    move v2, v0

    goto :goto_1

    :cond_2
    move v2, v1

    :goto_1
    iput-boolean v2, p0, Ln2/j;->F0:Z

    if-eqz p1, :cond_3

    const-string v2, "android:style"

    invoke-virtual {p1, v2, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Ln2/j;->C0:I

    const-string v2, "android:theme"

    invoke-virtual {p1, v2, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Ln2/j;->D0:I

    const-string v1, "android:cancelable"

    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ln2/j;->E0:Z

    const-string v0, "android:showsDialog"

    iget-boolean v1, p0, Ln2/j;->F0:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ln2/j;->F0:Z

    const-string v0, "android:backStackId"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ln2/j;->G0:I

    :cond_3
    return-void
.end method

.method public final z()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Ln2/n;->k0:Z

    iget-object v1, p0, Ln2/j;->J0:Landroid/app/Dialog;

    if-eqz v1, :cond_1

    iput-boolean v0, p0, Ln2/j;->K0:Z

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v1, p0, Ln2/j;->J0:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    iget-boolean v1, p0, Ln2/j;->L0:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Ln2/j;->J0:Landroid/app/Dialog;

    invoke-virtual {p0, v1}, Ln2/j;->onDismiss(Landroid/content/DialogInterface;)V

    :cond_0
    iput-object v0, p0, Ln2/j;->J0:Landroid/app/Dialog;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ln2/j;->N0:Z

    :cond_1
    return-void
.end method
