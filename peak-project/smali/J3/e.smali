.class public final LJ3/e;
.super LJ3/i;
.source "SourceFile"

# interfaces
.implements Lt3/e;


# instance fields
.field public final synthetic b:LT3/e;


# direct methods
.method public constructor <init>(LT3/e;)V
    .locals 1

    iput-object p1, p0, LJ3/e;->b:LT3/e;

    const-string p1, "com.google.android.gms.common.api.internal.IStatusCallback"

    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, LJ3/i;-><init>(ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/gms/common/api/Status;)V
    .locals 2

    iget-object v0, p0, LJ3/e;->b:LT3/e;

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, LP3/E0;->a(Lcom/google/android/gms/common/api/Status;Landroid/os/Parcelable;LT3/e;)V

    return-void
.end method

.method public final h(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .locals 0

    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, LK3/a;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/common/api/Status;

    invoke-static {p2}, LK3/a;->b(Landroid/os/Parcel;)V

    invoke-interface {p0, p1}, Lt3/e;->a(Lcom/google/android/gms/common/api/Status;)V

    return p3

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
