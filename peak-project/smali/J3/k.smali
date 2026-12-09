.class public final LJ3/k;
.super Lcom/google/android/gms/common/internal/a;
.source "SourceFile"


# instance fields
.field public final y:Ln3/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;LP3/j5;Ln3/b;Lt3/p;Lt3/p;)V
    .locals 7

    const/16 v3, 0x44

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/google/android/gms/common/internal/a;-><init>(Landroid/content/Context;Landroid/os/Looper;ILP3/j5;Ls3/g;Ls3/h;)V

    new-instance p1, Lk/t;

    if-nez p4, :cond_0

    sget-object p4, Ln3/b;->K:Ln3/b;

    :cond_0
    const/4 p2, 0x3

    const/4 p3, 0x0

    invoke-direct {p1, p2, p3}, Lk/t;-><init>(IZ)V

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object p2, p1, Lk/t;->J:Ljava/lang/Object;

    sget-object p2, Ln3/b;->K:Ln3/b;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean p2, p4, Ln3/b;->I:Z

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    iput-object p2, p1, Lk/t;->J:Ljava/lang/Object;

    iget-object p2, p4, Ln3/b;->J:Ljava/lang/String;

    iput-object p2, p1, Lk/t;->K:Ljava/lang/Object;

    invoke-static {}, LJ3/h;->a()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lk/t;->K:Ljava/lang/Object;

    new-instance p2, Ln3/b;

    invoke-direct {p2, p1}, Ln3/b;-><init>(Lk/t;)V

    iput-object p2, p0, LJ3/k;->y:Ln3/b;

    return-void
.end method


# virtual methods
.method public final m()I
    .locals 1

    const v0, 0xc35000

    return v0
.end method

.method public final n(Landroid/os/IBinder;)Landroid/os/IInterface;
    .locals 3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const-string v0, "com.google.android.gms.auth.api.credentials.internal.ICredentialsService"

    invoke-interface {p1, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1

    instance-of v2, v1, LJ3/l;

    if-eqz v2, :cond_1

    move-object p1, v1

    check-cast p1, LJ3/l;

    goto :goto_0

    :cond_1
    new-instance v1, LJ3/l;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v0, v2}, LJ3/a;-><init>(Landroid/os/IBinder;Ljava/lang/String;I)V

    move-object p1, v1

    :goto_0
    return-object p1
.end method

.method public final p()Landroid/os/Bundle;
    .locals 4

    iget-object v0, p0, LJ3/k;->y:Ln3/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "consumer_package"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "force_save_dialog"

    iget-boolean v3, v0, Ln3/b;->I:Z

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v2, "log_session_id"

    iget-object v0, v0, Ln3/b;->J:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public final r()Ljava/lang/String;
    .locals 1

    const-string v0, "com.google.android.gms.auth.api.credentials.internal.ICredentialsService"

    return-object v0
.end method

.method public final s()Ljava/lang/String;
    .locals 1

    const-string v0, "com.google.android.gms.auth.api.credentials.service.START"

    return-object v0
.end method
