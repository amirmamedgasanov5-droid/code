.class public final LJ3/c;
.super LJ3/i;
.source "SourceFile"


# instance fields
.field public final synthetic b:I

.field public final c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LT3/e;I)V
    .locals 0

    iput p2, p0, LJ3/c;->b:I

    packed-switch p2, :pswitch_data_0

    .line 1
    iput-object p1, p0, LJ3/c;->c:Ljava/lang/Object;

    .line 2
    const-string p1, "com.google.android.gms.auth.api.identity.internal.ISavePasswordCallback"

    const/4 p2, 0x0

    invoke-direct {p0, p2, p1}, LJ3/i;-><init>(ILjava/lang/String;)V

    return-void

    .line 3
    :pswitch_0
    iput-object p1, p0, LJ3/c;->c:Ljava/lang/Object;

    .line 4
    const-string p1, "com.google.android.gms.auth.api.identity.internal.IGetSignInIntentCallback"

    const/4 p2, 0x0

    invoke-direct {p0, p2, p1}, LJ3/i;-><init>(ILjava/lang/String;)V

    return-void

    .line 5
    :pswitch_1
    iput-object p1, p0, LJ3/c;->c:Ljava/lang/Object;

    .line 6
    const-string p1, "com.google.android.gms.auth.api.identity.internal.IBeginSignInCallback"

    const/4 p2, 0x0

    invoke-direct {p0, p2, p1}, LJ3/i;-><init>(ILjava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(Lcom/google/android/gms/auth/api/signin/RevocationBoundService;)V
    .locals 2

    const/4 v0, 0x3

    iput v0, p0, LJ3/c;->b:I

    .line 7
    const-string v0, "com.google.android.gms.auth.api.signin.internal.IRevocationService"

    const/4 v1, 0x0

    invoke-direct {p0, v1, v0}, LJ3/i;-><init>(ILjava/lang/String;)V

    .line 8
    iput-object p1, p0, LJ3/c;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final i(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .locals 10

    const/16 p3, 0x14

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, LJ3/c;->c:Ljava/lang/Object;

    iget v3, p0, LJ3/c;->b:I

    packed-switch v3, :pswitch_data_0

    move-object p2, v2

    check-cast p2, Lcom/google/android/gms/auth/api/signin/RevocationBoundService;

    if-eq p1, v0, :cond_1

    const/4 p3, 0x2

    if-eq p1, p3, :cond_0

    move v0, v1

    goto/16 :goto_3

    :cond_0
    invoke-virtual {p0}, LJ3/c;->k()V

    invoke-static {p2}, Lq3/i;->D(Landroid/content/Context;)Lq3/i;

    move-result-object p1

    invoke-virtual {p1}, Lq3/i;->E()V

    goto/16 :goto_3

    :cond_1
    invoke-virtual {p0}, LJ3/c;->k()V

    invoke-static {p2}, Lq3/b;->a(Landroid/content/Context;)Lq3/b;

    move-result-object p1

    invoke-virtual {p1}, Lq3/b;->b()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object p2

    sget-object v3, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;->S:Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    if-eqz p2, :cond_2

    invoke-virtual {p1}, Lq3/b;->c()Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    move-result-object v3

    :cond_2
    move-object v8, v3

    new-instance p1, Lp3/a;

    invoke-static {v8}, Lu3/s;->f(Ljava/lang/Object;)V

    new-instance v3, Lg4/a;

    const/16 v4, 0x13

    invoke-direct {v3, v4}, Lg4/a;-><init>(I)V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    new-instance v9, Ls3/e;

    invoke-direct {v9, v3, v4}, Ls3/e;-><init>(Lg4/a;Landroid/os/Looper;)V

    const/4 v6, 0x0

    move-object v5, v2

    check-cast v5, Lcom/google/android/gms/auth/api/signin/RevocationBoundService;

    sget-object v7, Ln3/a;->a:Lk/t;

    move-object v4, p1

    invoke-direct/range {v4 .. v9}, Ls3/f;-><init>(Landroid/content/Context;Landroidx/credentials/playservices/HiddenActivity;Lk/t;Ls3/b;Ls3/e;)V

    const/4 v2, 0x3

    iget-object v3, p1, Ls3/f;->h:Lt3/r;

    iget-object v4, p1, Ls3/f;->a:Landroid/content/Context;

    if-eqz p2, :cond_7

    invoke-virtual {p1}, Lp3/a;->c()I

    move-result p1

    if-ne p1, v2, :cond_3

    move v1, v0

    :cond_3
    sget-object p1, Lq3/h;->a:LF0/A;

    iget p2, p1, LF0/A;->I:I

    if-gt p2, v2, :cond_4

    iget-object p2, p1, LF0/A;->K:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    const-string v2, "Revoking access"

    invoke-virtual {p2, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget-object p1, p1, LF0/A;->J:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    invoke-static {v4}, Lq3/b;->a(Landroid/content/Context;)Lq3/b;

    move-result-object p1

    const-string p2, "refreshToken"

    invoke-virtual {p1, p2}, Lq3/b;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v4}, Lq3/h;->a(Landroid/content/Context;)V

    if-eqz v1, :cond_6

    if-nez p1, :cond_5

    sget-object p1, Lq3/c;->K:LF0/A;

    new-instance p1, Lcom/google/android/gms/common/api/Status;

    const/4 p2, 0x4

    const/4 v1, 0x0

    invoke-direct {p1, p2, v1, v1, v1}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lr3/a;)V

    invoke-virtual {p1}, Lcom/google/android/gms/common/api/Status;->b()Z

    move-result p2

    xor-int/2addr p2, v0

    const-string v1, "Status code must not be SUCCESS"

    invoke-static {v1, p2}, Lu3/s;->a(Ljava/lang/String;Z)V

    new-instance p2, Ls3/n;

    invoke-direct {p2, p1}, Ls3/n;-><init>(Lcom/google/android/gms/common/api/Status;)V

    invoke-virtual {p2, p1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->e(Ls3/l;)V

    goto :goto_0

    :cond_5
    new-instance p2, Lq3/c;

    invoke-direct {p2, p1}, Lq3/c;-><init>(Ljava/lang/String;)V

    new-instance p1, Ljava/lang/Thread;

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    iget-object p2, p2, Lq3/c;->J:Lt3/k;

    goto :goto_0

    :cond_6
    new-instance p2, Lq3/g;

    invoke-direct {p2, v3, v0}, Lq3/g;-><init>(Lt3/r;I)V

    invoke-virtual {v3, p2}, Lt3/r;->a(Lq3/g;)Lq3/g;

    :goto_0
    new-instance p1, Lg4/a;

    invoke-direct {p1, p3}, Lg4/a;-><init>(I)V

    new-instance p3, LT3/e;

    invoke-direct {p3}, LT3/e;-><init>()V

    new-instance v1, Lt3/m;

    invoke-direct {v1, p2, p3, p1}, Lt3/m;-><init>(Lcom/google/android/gms/common/api/internal/BasePendingResult;LT3/e;Lg4/a;)V

    invoke-virtual {p2, v1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->a(Lt3/m;)V

    goto :goto_3

    :cond_7
    invoke-virtual {p1}, Lp3/a;->c()I

    move-result p1

    if-ne p1, v2, :cond_8

    move p1, v0

    goto :goto_1

    :cond_8
    move p1, v1

    :goto_1
    sget-object p2, Lq3/h;->a:LF0/A;

    iget v5, p2, LF0/A;->I:I

    if-gt v5, v2, :cond_9

    iget-object v2, p2, LF0/A;->K:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    const-string v5, "Signing out"

    invoke-virtual {v2, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object p2, p2, LF0/A;->J:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    invoke-static {p2, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    invoke-static {v4}, Lq3/h;->a(Landroid/content/Context;)V

    if-eqz p1, :cond_a

    sget-object p1, Lcom/google/android/gms/common/api/Status;->M:Lcom/google/android/gms/common/api/Status;

    new-instance p2, Lt3/k;

    invoke-direct {p2, v3}, Lcom/google/android/gms/common/api/internal/BasePendingResult;-><init>(Lt3/r;)V

    invoke-virtual {p2, p1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->e(Ls3/l;)V

    goto :goto_2

    :cond_a
    new-instance p2, Lq3/g;

    invoke-direct {p2, v3, v1}, Lq3/g;-><init>(Lt3/r;I)V

    invoke-virtual {v3, p2}, Lt3/r;->a(Lq3/g;)Lq3/g;

    :goto_2
    new-instance p1, Lg4/a;

    invoke-direct {p1, p3}, Lg4/a;-><init>(I)V

    new-instance p3, LT3/e;

    invoke-direct {p3}, LT3/e;-><init>()V

    new-instance v1, Lt3/m;

    invoke-direct {v1, p2, p3, p1}, Lt3/m;-><init>(Lcom/google/android/gms/common/api/internal/BasePendingResult;LT3/e;Lg4/a;)V

    invoke-virtual {p2, v1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->a(Lt3/m;)V

    :goto_3
    return v0

    :pswitch_0
    if-ne p1, v0, :cond_b

    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, LJ3/j;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/common/api/Status;

    sget-object p3, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p3}, LJ3/j;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p3

    check-cast p3, Landroid/app/PendingIntent;

    invoke-static {p2}, LJ3/j;->b(Landroid/os/Parcel;)V

    check-cast v2, LT3/e;

    invoke-static {p1, p3, v2}, LP3/E0;->a(Lcom/google/android/gms/common/api/Status;Landroid/os/Parcelable;LT3/e;)V

    goto :goto_4

    :cond_b
    move v0, v1

    :goto_4
    return v0

    :pswitch_1
    if-ne p1, v0, :cond_c

    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, LJ3/j;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/common/api/Status;

    sget-object p3, Lo3/f;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p3}, LJ3/j;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p3

    check-cast p3, Lo3/f;

    invoke-static {p2}, LJ3/j;->b(Landroid/os/Parcel;)V

    check-cast v2, LT3/e;

    invoke-static {p1, p3, v2}, LP3/E0;->a(Lcom/google/android/gms/common/api/Status;Landroid/os/Parcelable;LT3/e;)V

    goto :goto_5

    :cond_c
    move v0, v1

    :goto_5
    return v0

    :pswitch_2
    if-ne p1, v0, :cond_d

    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, LJ3/j;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/common/api/Status;

    sget-object p3, Lo3/i;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p3}, LJ3/j;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p3

    check-cast p3, Lo3/i;

    invoke-static {p2}, LJ3/j;->b(Landroid/os/Parcel;)V

    check-cast v2, LT3/e;

    invoke-static {p1, p3, v2}, LP3/E0;->a(Lcom/google/android/gms/common/api/Status;Landroid/os/Parcelable;LT3/e;)V

    goto :goto_6

    :cond_d
    move v0, v1

    :goto_6
    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public k()V
    .locals 6

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const-string v1, "com.google.android.gms"

    iget-object v2, p0, LJ3/c;->c:Ljava/lang/Object;

    check-cast v2, Lcom/google/android/gms/auth/api/signin/RevocationBoundService;

    invoke-static {v2}, LC3/c;->a(Landroid/content/Context;)LC3/b;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    iget-object v3, v3, LC3/b;->a:Landroid/content/Context;

    const-string v4, "appops"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/AppOpsManager;

    if-eqz v3, :cond_5

    invoke-virtual {v3, v0, v1}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/16 v3, 0x40

    :try_start_1
    invoke-virtual {v0, v1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    invoke-static {v2}, Lr3/g;->b(Landroid/content/Context;)Lr3/g;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v0, :cond_6

    const/4 v4, 0x0

    invoke-static {v0, v4}, Lr3/g;->e(Landroid/content/pm/PackageInfo;Z)Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_4

    :cond_0
    const/4 v5, 0x1

    invoke-static {v0, v5}, Lr3/g;->e(Landroid/content/pm/PackageInfo;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, v2, Lr3/g;->a:Landroid/content/Context;

    sget-boolean v2, Lr3/f;->c:Z

    if-nez v2, :cond_2

    :try_start_2
    invoke-static {v0}, LC3/c;->a(Landroid/content/Context;)LC3/b;

    move-result-object v2

    iget-object v2, v2, LC3/b;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    invoke-static {v0}, Lr3/g;->b(Landroid/content/Context;)Lr3/g;

    if-eqz v1, :cond_1

    invoke-static {v1, v4}, Lr3/g;->e(Landroid/content/pm/PackageInfo;Z)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {v1, v5}, Lr3/g;->e(Landroid/content/pm/PackageInfo;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    sput-boolean v5, Lr3/f;->b:Z

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_1

    :cond_1
    sput-boolean v4, Lr3/f;->b:Z
    :try_end_2
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    sput-boolean v5, Lr3/f;->c:Z

    goto :goto_3

    :goto_1
    :try_start_3
    const-string v1, "GooglePlayServicesUtil"

    const-string v2, "Cannot find Google Play services package name."

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    sput-boolean v5, Lr3/f;->c:Z

    goto :goto_3

    :goto_2
    sput-boolean v5, Lr3/f;->c:Z

    throw v0

    :cond_2
    :goto_3
    sget-boolean v0, Lr3/f;->b:Z

    if-nez v0, :cond_4

    const-string v0, "user"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_4

    :cond_3
    const-string v0, "GoogleSignatureVerifier"

    const-string v1, "Test-keys aren\'t accepted on this build."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    :cond_4
    :goto_4
    return-void

    :catch_1
    const/4 v0, 0x3

    const-string v1, "UidVerifier"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "Package manager can\'t find google play services package, defaulting to false"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    :cond_5
    :try_start_4
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "context.getSystemService(Context.APP_OPS_SERVICE) is null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_2

    :catch_2
    :cond_6
    :goto_5
    new-instance v0, Ljava/lang/SecurityException;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const-string v2, "Calling UID "

    const-string v3, " is not Google Play services."

    invoke-static {v2, v1, v3}, Lq/q;->b(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
