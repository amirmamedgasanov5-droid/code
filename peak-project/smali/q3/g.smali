.class public final Lq3/g;
.super Lcom/google/android/gms/common/api/internal/BasePendingResult;
.source "SourceFile"


# instance fields
.field public final synthetic k:I


# direct methods
.method public constructor <init>(Lt3/r;I)V
    .locals 0

    iput p2, p0, Lq3/g;->k:I

    const-string p2, "GoogleApiClient must not be null"

    invoke-static {p1, p2}, Lu3/s;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;-><init>(Lt3/r;)V

    const-string p1, "Api must not be null"

    sget-object p2, Ln3/a;->a:Lk/t;

    invoke-static {p2, p1}, Lu3/s;->g(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic b(Lcom/google/android/gms/common/api/Status;)Ls3/l;
    .locals 1

    iget v0, p0, Lq3/g;->k:I

    return-object p1
.end method

.method public final f(Ls3/c;)V
    .locals 4

    iget v0, p0, Lq3/g;->k:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lq3/e;

    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/a;->q()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lq3/k;

    new-instance v1, Lq3/f;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lq3/f;-><init>(Lq3/g;I)V

    invoke-virtual {v0}, LJ3/a;->e()Landroid/os/Parcel;

    move-result-object v2

    sget v3, LJ3/j;->a:I

    invoke-virtual {v2, v1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    iget-object p1, p1, Lq3/e;->y:Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    invoke-static {v2, p1}, LJ3/j;->c(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    const/16 p1, 0x67

    invoke-virtual {v0, v2, p1}, LJ3/a;->f(Landroid/os/Parcel;I)V

    return-void

    :pswitch_0
    check-cast p1, Lq3/e;

    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/a;->q()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lq3/k;

    new-instance v1, Lq3/f;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lq3/f;-><init>(Lq3/g;I)V

    invoke-virtual {v0}, LJ3/a;->e()Landroid/os/Parcel;

    move-result-object v2

    sget v3, LJ3/j;->a:I

    invoke-virtual {v2, v1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    iget-object p1, p1, Lq3/e;->y:Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    invoke-static {v2, p1}, LJ3/j;->c(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    const/16 p1, 0x66

    invoke-virtual {v0, v2, p1}, LJ3/a;->f(Landroid/os/Parcel;I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final g(Lcom/google/android/gms/common/api/Status;)V
    .locals 2

    invoke-virtual {p1}, Lcom/google/android/gms/common/api/Status;->b()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "Failed result must not be success"

    invoke-static {v1, v0}, Lu3/s;->a(Ljava/lang/String;Z)V

    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->b(Lcom/google/android/gms/common/api/Status;)Ls3/l;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->e(Ls3/l;)V

    return-void
.end method
