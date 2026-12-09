.class public abstract LP3/E0;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Lcom/google/android/gms/common/api/Status;Landroid/os/Parcelable;LT3/e;)V
    .locals 1

    invoke-virtual {p0}, Lcom/google/android/gms/common/api/Status;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2, p1}, LT3/e;->b(Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {p0}, Lu3/s;->j(Lcom/google/android/gms/common/api/Status;)Ls3/d;

    move-result-object p0

    invoke-virtual {p2, p0}, LT3/e;->a(Ljava/lang/Exception;)V

    return-void
.end method
