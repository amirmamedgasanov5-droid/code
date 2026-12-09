.class public final Lv0/d0;
.super LF0/E;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable;
.implements LF0/r;
.implements Lv0/Y;
.implements Lv0/T0;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lv0/d0;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public J:Lv0/H0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lv0/b0;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lv0/b0;-><init>(I)V

    sput-object v0, Lv0/d0;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 4

    invoke-direct {p0}, LF0/E;-><init>()V

    invoke-static {}, LF0/q;->k()LF0/h;

    move-result-object v0

    new-instance v1, Lv0/H0;

    invoke-virtual {v0}, LF0/h;->g()J

    move-result-wide v2

    invoke-direct {v1, p1, v2, v3}, Lv0/H0;-><init>(IJ)V

    instance-of v0, v0, LF0/c;

    if-nez v0, :cond_0

    new-instance v0, Lv0/H0;

    const/4 v2, 0x1

    int-to-long v2, v2

    invoke-direct {v0, p1, v2, v3}, Lv0/H0;-><init>(IJ)V

    iput-object v0, v1, LF0/F;->b:LF0/F;

    :cond_0
    iput-object v1, p0, Lv0/d0;->J:Lv0/H0;

    return-void
.end method


# virtual methods
.method public final b(LF0/F;)V
    .locals 1

    const-string v0, "null cannot be cast to non-null type androidx.compose.runtime.SnapshotMutableIntStateImpl.IntStateStateRecord"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lv0/H0;

    iput-object p1, p0, Lv0/d0;->J:Lv0/H0;

    return-void
.end method

.method public final c()LF0/F;
    .locals 1

    iget-object v0, p0, Lv0/d0;->J:Lv0/H0;

    return-object v0
.end method

.method public final d()Lv0/K0;
    .locals 1

    sget-object v0, Lv0/U;->N:Lv0/U;

    return-object v0
.end method

.method public final describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final e(LF0/F;LF0/F;LF0/F;)LF0/F;
    .locals 0

    move-object p1, p2

    check-cast p1, Lv0/H0;

    check-cast p3, Lv0/H0;

    iget p1, p1, Lv0/H0;->c:I

    iget p3, p3, Lv0/H0;->c:I

    if-ne p1, p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    return-object p2
.end method

.method public getValue()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lv0/d0;->h()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public final h()I
    .locals 1

    iget-object v0, p0, Lv0/d0;->J:Lv0/H0;

    invoke-static {v0, p0}, LF0/q;->t(LF0/F;LF0/D;)LF0/F;

    move-result-object v0

    check-cast v0, Lv0/H0;

    iget v0, v0, Lv0/H0;->c:I

    return v0
.end method

.method public final i(I)V
    .locals 4

    iget-object v0, p0, Lv0/d0;->J:Lv0/H0;

    invoke-static {v0}, LF0/q;->i(LF0/F;)LF0/F;

    move-result-object v0

    check-cast v0, Lv0/H0;

    iget v1, v0, Lv0/H0;->c:I

    if-eq v1, p1, :cond_0

    iget-object v1, p0, Lv0/d0;->J:Lv0/H0;

    sget-object v2, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    invoke-static {}, LF0/q;->k()LF0/h;

    move-result-object v3

    invoke-static {v1, p0, v3, v0}, LF0/q;->o(LF0/F;LF0/E;LF0/h;LF0/F;)LF0/F;

    move-result-object v0

    check-cast v0, Lv0/H0;

    iput p1, v0, Lv0/H0;->c:I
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

.method public setValue(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lv0/d0;->i(I)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lv0/d0;->J:Lv0/H0;

    invoke-static {v0}, LF0/q;->i(LF0/F;)LF0/F;

    move-result-object v0

    check-cast v0, Lv0/H0;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MutableIntState(value="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v0, Lv0/H0;->c:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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
    .locals 0

    invoke-virtual {p0}, Lv0/d0;->h()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
