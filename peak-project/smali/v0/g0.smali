.class public final Lv0/g0;
.super LF0/E;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable;
.implements LF0/r;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lv0/g0;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final J:Lv0/K0;

.field public K:Lv0/J0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lv0/f0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lv0/g0;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Lv0/K0;)V
    .locals 3

    invoke-direct {p0}, LF0/E;-><init>()V

    iput-object p2, p0, Lv0/g0;->J:Lv0/K0;

    invoke-static {}, LF0/q;->k()LF0/h;

    move-result-object p2

    new-instance v0, Lv0/J0;

    invoke-virtual {p2}, LF0/h;->g()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, p1}, Lv0/J0;-><init>(JLjava/lang/Object;)V

    instance-of p2, p2, LF0/c;

    if-nez p2, :cond_0

    new-instance p2, Lv0/J0;

    const/4 v1, 0x1

    int-to-long v1, v1

    invoke-direct {p2, v1, v2, p1}, Lv0/J0;-><init>(JLjava/lang/Object;)V

    iput-object p2, v0, LF0/F;->b:LF0/F;

    :cond_0
    iput-object v0, p0, Lv0/g0;->K:Lv0/J0;

    return-void
.end method


# virtual methods
.method public final b(LF0/F;)V
    .locals 1

    const-string v0, "null cannot be cast to non-null type androidx.compose.runtime.SnapshotMutableStateImpl.StateStateRecord<T of androidx.compose.runtime.SnapshotMutableStateImpl>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lv0/J0;

    iput-object p1, p0, Lv0/g0;->K:Lv0/J0;

    return-void
.end method

.method public final c()LF0/F;
    .locals 1

    iget-object v0, p0, Lv0/g0;->K:Lv0/J0;

    return-object v0
.end method

.method public final d()Lv0/K0;
    .locals 1

    iget-object v0, p0, Lv0/g0;->J:Lv0/K0;

    return-object v0
.end method

.method public final describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final e(LF0/F;LF0/F;LF0/F;)LF0/F;
    .locals 1

    check-cast p1, Lv0/J0;

    move-object p1, p2

    check-cast p1, Lv0/J0;

    check-cast p3, Lv0/J0;

    iget-object p1, p1, Lv0/J0;->c:Ljava/lang/Object;

    iget-object p3, p3, Lv0/J0;->c:Ljava/lang/Object;

    iget-object v0, p0, Lv0/g0;->J:Lv0/K0;

    invoke-interface {v0, p1, p3}, Lv0/K0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    return-object p2
.end method

.method public final getValue()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lv0/g0;->K:Lv0/J0;

    invoke-static {v0, p0}, LF0/q;->t(LF0/F;LF0/D;)LF0/F;

    move-result-object v0

    check-cast v0, Lv0/J0;

    iget-object v0, v0, Lv0/J0;->c:Ljava/lang/Object;

    return-object v0
.end method

.method public final setValue(Ljava/lang/Object;)V
    .locals 4

    iget-object v0, p0, Lv0/g0;->K:Lv0/J0;

    invoke-static {v0}, LF0/q;->i(LF0/F;)LF0/F;

    move-result-object v0

    check-cast v0, Lv0/J0;

    iget-object v1, p0, Lv0/g0;->J:Lv0/K0;

    iget-object v2, v0, Lv0/J0;->c:Ljava/lang/Object;

    invoke-interface {v1, v2, p1}, Lv0/K0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lv0/g0;->K:Lv0/J0;

    sget-object v2, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    invoke-static {}, LF0/q;->k()LF0/h;

    move-result-object v3

    invoke-static {v1, p0, v3, v0}, LF0/q;->o(LF0/F;LF0/E;LF0/h;LF0/F;)LF0/F;

    move-result-object v0

    check-cast v0, Lv0/J0;

    iput-object p1, v0, Lv0/J0;->c:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    invoke-static {v3, p0}, LF0/q;->n(LF0/h;LF0/D;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v2

    throw p1

    :cond_0
    :goto_0
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lv0/g0;->K:Lv0/J0;

    invoke-static {v0}, LF0/q;->i(LF0/F;)LF0/F;

    move-result-object v0

    check-cast v0, Lv0/J0;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MutableState(value="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lv0/J0;->c:Ljava/lang/Object;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")@"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    invoke-virtual {p0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    sget-object p2, Lv0/U;->K:Lv0/U;

    iget-object v0, p0, Lv0/g0;->J:Lv0/K0;

    invoke-static {v0, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    sget-object p2, Lv0/U;->N:Lv0/U;

    invoke-static {v0, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    sget-object p2, Lv0/U;->L:Lv0/U;

    invoke-static {v0, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    const/4 p2, 0x2

    :goto_0
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Only known types of MutableState\'s SnapshotMutationPolicy are supported"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
