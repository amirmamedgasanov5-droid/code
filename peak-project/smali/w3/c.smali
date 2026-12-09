.class public final Lw3/c;
.super Lcom/google/android/gms/common/internal/a;
.source "SourceFile"


# instance fields
.field public final y:Lu3/k;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;LP3/j5;Lu3/k;Lt3/p;Lt3/p;)V
    .locals 7

    const/16 v3, 0x10e

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/google/android/gms/common/internal/a;-><init>(Landroid/content/Context;Landroid/os/Looper;ILP3/j5;Ls3/g;Ls3/h;)V

    iput-object p4, p0, Lw3/c;->y:Lu3/k;

    return-void
.end method


# virtual methods
.method public final m()I
    .locals 1

    const v0, 0xc1fa340

    return v0
.end method

.method public final n(Landroid/os/IBinder;)Landroid/os/IInterface;
    .locals 3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const-string v0, "com.google.android.gms.common.internal.service.IClientTelemetryService"

    invoke-interface {p1, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1

    instance-of v2, v1, Lw3/a;

    if-eqz v2, :cond_1

    move-object p1, v1

    check-cast p1, Lw3/a;

    goto :goto_0

    :cond_1
    new-instance v1, Lw3/a;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v0, v2}, LJ3/a;-><init>(Landroid/os/IBinder;Ljava/lang/String;I)V

    move-object p1, v1

    :goto_0
    return-object p1
.end method

.method public final o()[Lr3/c;
    .locals 1

    sget-object v0, LK3/b;->b:[Lr3/c;

    return-object v0
.end method

.method public final p()Landroid/os/Bundle;
    .locals 3

    iget-object v0, p0, Lw3/c;->y:Lu3/k;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object v0, v0, Lu3/k;->I:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v2, "api"

    invoke-virtual {v1, v2, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-object v1
.end method

.method public final r()Ljava/lang/String;
    .locals 1

    const-string v0, "com.google.android.gms.common.internal.service.IClientTelemetryService"

    return-object v0
.end method

.method public final s()Ljava/lang/String;
    .locals 1

    const-string v0, "com.google.android.gms.common.telemetry.service.START"

    return-object v0
.end method

.method public final t()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
