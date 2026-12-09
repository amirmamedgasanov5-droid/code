.class public final LJ3/d;
.super Ls3/f;
.source "SourceFile"


# static fields
.field public static final l:Lk/t;

.field public static final m:Lk/t;


# instance fields
.field public final k:Ljava/lang/String;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 4

    new-instance v0, LN3/v;

    const/16 v1, 0x13

    invoke-direct {v0, v1}, LN3/v;-><init>(I)V

    new-instance v1, LJ3/b;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, LJ3/b;-><init>(I)V

    new-instance v2, Lk/t;

    const-string v3, "Auth.Api.Identity.CredentialSaving.API"

    invoke-direct {v2, v3, v1, v0}, Lk/t;-><init>(Ljava/lang/String;LJ3/b;LN3/v;)V

    sput-object v2, LJ3/d;->l:Lk/t;

    new-instance v0, LN3/v;

    const/16 v1, 0x13

    invoke-direct {v0, v1}, LN3/v;-><init>(I)V

    new-instance v1, LJ3/b;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, LJ3/b;-><init>(I)V

    new-instance v2, Lk/t;

    const-string v3, "Auth.Api.Identity.SignIn.API"

    invoke-direct {v2, v3, v1, v0}, Lk/t;-><init>(Ljava/lang/String;LJ3/b;LN3/v;)V

    sput-object v2, LJ3/d;->m:Lk/t;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lo3/n;)V
    .locals 6

    .line 7
    sget-object v5, Ls3/e;->c:Ls3/e;

    const/4 v2, 0x0

    .line 8
    sget-object v3, LJ3/d;->m:Lk/t;

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Ls3/f;-><init>(Landroid/content/Context;Landroidx/credentials/playservices/HiddenActivity;Lk/t;Ls3/b;Ls3/e;)V

    .line 9
    invoke-static {}, LJ3/h;->a()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LJ3/d;->k:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroidx/credentials/playservices/HiddenActivity;Lo3/l;)V
    .locals 6

    .line 1
    sget-object v5, Ls3/e;->c:Ls3/e;

    .line 2
    sget-object v3, LJ3/d;->l:Lk/t;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Ls3/f;-><init>(Landroid/content/Context;Landroidx/credentials/playservices/HiddenActivity;Lk/t;Ls3/b;Ls3/e;)V

    .line 3
    invoke-static {}, LJ3/h;->a()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LJ3/d;->k:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroidx/credentials/playservices/HiddenActivity;Lo3/n;)V
    .locals 6

    .line 4
    sget-object v5, Ls3/e;->c:Ls3/e;

    .line 5
    sget-object v3, LJ3/d;->m:Lk/t;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Ls3/f;-><init>(Landroid/content/Context;Landroidx/credentials/playservices/HiddenActivity;Lk/t;Ls3/b;Ls3/e;)V

    .line 6
    invoke-static {}, LJ3/h;->a()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LJ3/d;->k:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public c(Landroid/content/Intent;)Lo3/j;
    .locals 4

    sget-object v0, Lcom/google/android/gms/common/api/Status;->O:Lcom/google/android/gms/common/api/Status;

    if-eqz p1, :cond_5

    sget-object v1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    const-string v2, "status"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getByteArrayExtra(Ljava/lang/String;)[B

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move-object v1, v3

    goto :goto_0

    :cond_0
    invoke-static {v2, v1}, LP3/U4;->a([BLandroid/os/Parcelable$Creator;)Lv3/b;

    move-result-object v1

    :goto_0
    check-cast v1, Lcom/google/android/gms/common/api/Status;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/google/android/gms/common/api/Status;->b()Z

    move-result v2

    if-eqz v2, :cond_3

    sget-object v1, Lo3/j;->CREATOR:Landroid/os/Parcelable$Creator;

    const-string v2, "sign_in_credential"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getByteArrayExtra(Ljava/lang/String;)[B

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {p1, v1}, LP3/U4;->a([BLandroid/os/Parcelable$Creator;)Lv3/b;

    move-result-object v3

    :goto_1
    check-cast v3, Lo3/j;

    if-eqz v3, :cond_2

    return-object v3

    :cond_2
    new-instance p1, Ls3/d;

    invoke-direct {p1, v0}, Ls3/d;-><init>(Lcom/google/android/gms/common/api/Status;)V

    throw p1

    :cond_3
    new-instance p1, Ls3/d;

    invoke-direct {p1, v1}, Ls3/d;-><init>(Lcom/google/android/gms/common/api/Status;)V

    throw p1

    :cond_4
    new-instance p1, Ls3/d;

    sget-object v0, Lcom/google/android/gms/common/api/Status;->Q:Lcom/google/android/gms/common/api/Status;

    invoke-direct {p1, v0}, Ls3/d;-><init>(Lcom/google/android/gms/common/api/Status;)V

    throw p1

    :cond_5
    new-instance p1, Ls3/d;

    invoke-direct {p1, v0}, Ls3/d;-><init>(Lcom/google/android/gms/common/api/Status;)V

    throw p1
.end method
