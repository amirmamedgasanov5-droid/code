.class public final Lt3/y;
.super LS3/c;
.source "SourceFile"

# interfaces
.implements Ls3/g;
.implements Ls3/h;


# static fields
.field public static final i:LJ3/b;


# instance fields
.field public final b:Landroid/content/Context;

.field public final c:LK3/d;

.field public final d:LJ3/b;

.field public final e:Ljava/util/Set;

.field public final f:LP3/j5;

.field public g:LS3/a;

.field public h:LL/e;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, LR3/b;->a:LJ3/b;

    sput-object v0, Lt3/y;->i:LJ3/b;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;LK3/d;LP3/j5;)V
    .locals 2

    const-string v0, "com.google.android.gms.signin.internal.ISignInCallbacks"

    const/4 v1, 0x1

    invoke-direct {p0, v1, v0}, LJ3/i;-><init>(ILjava/lang/String;)V

    iput-object p1, p0, Lt3/y;->b:Landroid/content/Context;

    iput-object p2, p0, Lt3/y;->c:LK3/d;

    iput-object p3, p0, Lt3/y;->f:LP3/j5;

    iget-object p1, p3, LP3/j5;->I:Ljava/lang/Object;

    check-cast p1, Ljava/util/Set;

    iput-object p1, p0, Lt3/y;->e:Ljava/util/Set;

    sget-object p1, Lt3/y;->i:LJ3/b;

    iput-object p1, p0, Lt3/y;->d:LJ3/b;

    return-void
.end method


# virtual methods
.method public final c(Lr3/a;)V
    .locals 1

    iget-object v0, p0, Lt3/y;->h:LL/e;

    invoke-virtual {v0, p1}, LL/e;->d(Lr3/a;)V

    return-void
.end method

.method public final e(I)V
    .locals 2

    iget-object v0, p0, Lt3/y;->h:LL/e;

    iget-object v1, v0, LL/e;->f:Ljava/lang/Object;

    check-cast v1, Lt3/d;

    iget-object v1, v1, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v0, v0, LL/e;->c:Ljava/lang/Object;

    check-cast v0, Lt3/a;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lt3/p;

    if-eqz v0, :cond_1

    iget-boolean v1, v0, Lt3/p;->i:Z

    if-eqz v1, :cond_0

    new-instance p1, Lr3/a;

    const/16 v1, 0x11

    invoke-direct {p1, v1}, Lr3/a;-><init>(I)V

    invoke-virtual {v0, p1}, Lt3/p;->p(Lr3/a;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lt3/p;->e(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final f()V
    .locals 9

    const/4 v0, 0x0

    iget-object v1, p0, Lt3/y;->g:LS3/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_0
    iget-object v4, v1, LS3/a;->z:LP3/j5;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "<<default account>>"

    :try_start_1
    new-instance v5, Landroid/accounts/Account;

    const-string v6, "com.google"

    invoke-direct {v5, v4, v6}, Landroid/accounts/Account;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v6, v5, Landroid/accounts/Account;->name:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, v1, Lcom/google/android/gms/common/internal/a;->c:Landroid/content/Context;

    invoke-static {v4}, Lq3/b;->a(Landroid/content/Context;)Lq3/b;

    move-result-object v4

    invoke-virtual {v4}, Lq3/b;->b()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v4

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_1

    :cond_0
    move-object v4, v3

    :goto_0
    new-instance v6, Lu3/n;

    iget-object v7, v1, LS3/a;->B:Ljava/lang/Integer;

    invoke-static {v7}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/4 v8, 0x2

    invoke-direct {v6, v8, v5, v7, v4}, Lu3/n;-><init>(ILandroid/accounts/Account;ILcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V

    invoke-virtual {v1}, Lcom/google/android/gms/common/internal/a;->q()Landroid/os/IInterface;

    move-result-object v1

    check-cast v1, LS3/d;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    iget-object v5, v1, LJ3/a;->c:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    sget v5, LK3/a;->a:I

    invoke-virtual {v4, v2}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v5, 0x4f45

    invoke-static {v4, v5}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result v5

    const/4 v7, 0x4

    invoke-static {v4, v2, v7}, LP3/T4;->i(Landroid/os/Parcel;II)V

    invoke-virtual {v4, v2}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {v4, v8, v6, v0}, LP3/T4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    invoke-static {v4, v5}, LP3/T4;->h(Landroid/os/Parcel;I)V

    invoke-static {v4, p0}, LK3/a;->c(Landroid/os/Parcel;Landroid/os/IInterface;)V

    const/16 v5, 0xc

    invoke-virtual {v1, v4, v5}, LJ3/a;->c(Landroid/os/Parcel;I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :goto_1
    const-string v4, "SignInClientImpl"

    const-string v5, "Remote service probably died when signIn is called"

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_2
    new-instance v5, LS3/f;

    new-instance v6, Lr3/a;

    const/16 v7, 0x8

    invoke-direct {v6, v7, v3}, Lr3/a;-><init>(ILandroid/app/PendingIntent;)V

    invoke-direct {v5, v2, v6, v3}, LS3/f;-><init>(ILr3/a;Lu3/o;)V

    new-instance v2, LC/g;

    const/16 v3, 0x13

    invoke-direct {v2, v3, p0, v5, v0}, LC/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;Z)V

    iget-object v0, p0, Lt3/y;->c:LK3/d;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    const-string v0, "ISignInCallbacks#onSignInComplete should be executed from the same process, unexpected RemoteException."

    invoke-static {v4, v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2
    return-void
.end method
