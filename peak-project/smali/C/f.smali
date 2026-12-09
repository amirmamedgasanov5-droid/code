.class public LC/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LC/c;
.implements Lt3/j;
.implements LR/s;
.implements LT3/d;
.implements LH1/M;
.implements LT3/c;
.implements Lk3/b;
.implements Lj3/f;
.implements Lj/n;
.implements Lk/B;
.implements Le/b;


# instance fields
.field public final synthetic I:I

.field public J:Ljava/lang/Object;


# direct methods
.method public constructor <init>(FF)V
    .locals 2

    const/16 v0, 0x9

    iput v0, p0, LC/f;->I:I

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, LR/C;

    const v1, 0x3c23d70a    # 0.01f

    .line 22
    invoke-direct {v0, p1, p2, v1}, LR/C;-><init>(FFF)V

    .line 23
    iput-object v0, p0, LC/f;->J:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    iput p1, p0, LC/f;->I:I

    packed-switch p1, :pswitch_data_0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance p1, Lx0/b;

    const/16 v0, 0x10

    new-array v0, v0, [LV/f;

    invoke-direct {p1, v0}, Lx0/b;-><init>([Ljava/lang/Object;)V

    .line 8
    iput-object p1, p0, LC/f;->J:Ljava/lang/Object;

    return-void

    .line 9
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    new-instance p1, Lg1/C0;

    sget-object v0, Lg1/f;->b:Lg1/p0;

    .line 11
    invoke-direct {p1, v0}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    .line 12
    iput-object p1, p0, LC/f;->J:Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x14
        :pswitch_0
    .end packed-switch
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LC/f;->I:I

    iput-object p2, p0, LC/f;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(IZ)V
    .locals 0

    .line 2
    iput p1, p0, LC/f;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(LK4/a;LK4/e;)V
    .locals 0

    const/16 p2, 0xc

    iput p2, p0, LC/f;->I:I

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, LC/f;->J:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    const/16 v0, 0x10

    iput v0, p0, LC/f;->I:I

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    iput-object v0, p0, LC/f;->J:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 17
    invoke-static {p1, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    .line 18
    array-length v2, p1

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Parcel;->unmarshall([BII)V

    .line 19
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method

.method public constructor <init>(Lq/p;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LC/f;->I:I

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    const-class v0, LE/d;

    invoke-virtual {p1, v0}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object p1

    check-cast p1, LE/d;

    iput-object p1, p0, LC/f;->J:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ls3/f;Lv3/a;I)V
    .locals 0

    .line 3
    iput p3, p0, LC/f;->I:I

    iput-object p2, p0, LC/f;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static v(LC/f;I)Lb0/M;
    .locals 8

    iget-object p0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast p0, La0/s;

    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, LF0/h;->e()LK4/c;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    invoke-static {v0}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v3

    :try_start_0
    iget-object v4, p0, La0/s;->f:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/n;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v0, v3, v2}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    iget-wide v2, v4, La0/n;->j:J

    iget-boolean v0, p0, La0/s;->d:Z

    new-instance v5, LZ2/d;

    invoke-direct {v5, v1, p1, v4}, LZ2/d;-><init>(LK4/c;ILa0/n;)V

    iget-object p0, p0, La0/s;->p:Lb0/N;

    iget-object v1, p0, Lb0/N;->c:LD/j;

    if-eqz v1, :cond_4

    new-instance v4, Lb0/Y;

    iget-object v6, v1, LD/j;->e:Ljava/lang/Object;

    check-cast v6, Lb0/Z;

    instance-of v7, v6, Lb0/b;

    iget-object p0, p0, Lb0/N;->b:LB/d;

    invoke-direct {v4, v1, p1, p0, v5}, Lb0/Y;-><init>(LD/j;ILB/d;LZ2/d;)V

    new-instance p0, LD1/a;

    invoke-direct {p0, v2, v3}, LD1/a;-><init>(J)V

    iput-object p0, v4, Lb0/Y;->d:LD1/a;

    if-eqz v7, :cond_2

    const/4 p0, 0x1

    if-eqz v0, :cond_1

    check-cast v6, Lb0/b;

    iget-object v0, v6, Lb0/b;->J:Ljava/util/PriorityQueue;

    new-instance v1, Lb0/c0;

    invoke-direct {v1, p0, v4}, Lb0/c0;-><init>(ILb0/Y;)V

    invoke-virtual {v0, v1}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    iget-boolean v0, v6, Lb0/b;->K:Z

    if-nez v0, :cond_3

    iput-boolean p0, v6, Lb0/b;->K:Z

    iget-object p0, v6, Lb0/b;->I:Landroid/view/View;

    invoke-virtual {p0, v6}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    :cond_1
    check-cast v6, Lb0/b;

    iget-object v0, v6, Lb0/b;->J:Ljava/util/PriorityQueue;

    new-instance v1, Lb0/c0;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v4}, Lb0/c0;-><init>(ILb0/Y;)V

    invoke-virtual {v0, v1}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    iget-boolean v0, v6, Lb0/b;->K:Z

    if-nez v0, :cond_3

    iput-boolean p0, v6, Lb0/b;->K:Z

    iget-object p0, v6, Lb0/b;->I:Landroid/view/View;

    invoke-virtual {p0, v6}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    :cond_2
    invoke-interface {v6, v4}, Lb0/Z;->a(Lb0/Y;)V

    :cond_3
    :goto_1
    const-string p0, "compose:lazy:schedule_prefetch:index"

    int-to-long v0, p1

    invoke-static {p0, v0, v1}, LO3/G;->a(Ljava/lang/String;J)V

    goto :goto_2

    :cond_4
    sget-object v4, Lb0/h;->a:Lb0/h;

    :goto_2
    return-object v4

    :catchall_0
    move-exception p0

    invoke-static {v0, v3, v2}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw p0
.end method


# virtual methods
.method public a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    check-cast p1, Landroid/database/Cursor;

    sget-object v0, Lj3/h;->M:La3/b;

    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget-object v3, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v3, Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    if-nez v2, :cond_0

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v3, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    new-instance v0, Lj3/g;

    const/4 v1, 0x1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Lj3/g;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public b(Lj/h;Z)V
    .locals 2

    instance-of v0, p1, Lj/s;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lj/s;

    iget-object v0, v0, Lj/s;->v:Lj/h;

    invoke-virtual {v0}, Lj/h;->j()Lj/h;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lj/h;->c(Z)V

    :cond_0
    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Lk/i;

    iget-object v0, v0, Lk/i;->M:Lj/n;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p2}, Lj/n;->b(Lj/h;Z)V

    :cond_1
    return-void
.end method

.method public c(Lj/h;)Z
    .locals 3

    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Lk/i;

    iget-object v1, v0, Lk/i;->K:Lj/h;

    const/4 v2, 0x0

    if-ne p1, v1, :cond_0

    return v2

    :cond_0
    move-object v1, p1

    check-cast v1, Lj/s;

    iget-object v1, v1, Lj/s;->w:Lj/i;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Lk/i;->M:Lj/n;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lj/n;->c(Lj/h;)Z

    move-result v2

    :cond_1
    return v2
.end method

.method public d(I)V
    .locals 0

    return-void
.end method

.method public e(I)V
    .locals 0

    return-void
.end method

.method public f(LD1/k;JLD1/m;J)J
    .locals 8

    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/j;

    iget-wide v0, v0, LD1/j;->a:J

    iget v2, p1, LD1/k;->a:I

    const/16 v3, 0x20

    shr-long v4, v0, v3

    long-to-int v4, v4

    add-int/2addr v2, v4

    shr-long v4, p5, v3

    long-to-int v4, v4

    shr-long v5, p2, v3

    long-to-int v5, v5

    sget-object v6, LD1/m;->I:LD1/m;

    const/4 v7, 0x1

    if-ne p4, v6, :cond_0

    move p4, v7

    goto :goto_0

    :cond_0
    const/4 p4, 0x0

    :goto_0
    invoke-static {v2, v4, v5, p4}, LO3/Q3;->a(IIIZ)I

    move-result p4

    const-wide v4, 0xffffffffL

    and-long/2addr v0, v4

    long-to-int v0, v0

    iget p1, p1, LD1/k;->b:I

    add-int/2addr p1, v0

    and-long/2addr p5, v4

    long-to-int p5, p5

    and-long/2addr p2, v4

    long-to-int p2, p2

    invoke-static {p1, p5, p2, v7}, LO3/Q3;->a(IIIZ)I

    move-result p1

    int-to-long p2, p4

    shl-long/2addr p2, v3

    int-to-long p4, p1

    and-long/2addr p4, v4

    or-long p1, p2, p4

    return-wide p1
.end method

.method public g(Ljava/lang/Object;)V
    .locals 4

    check-cast p1, Le/a;

    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Ln2/z;

    iget-object v1, v0, Ln2/z;->C:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ln2/w;

    const-string v2, "FragmentManager"

    if-nez v1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "No IntentSenders were started for "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    iget-object v3, v1, Ln2/w;->I:Ljava/lang/String;

    iget-object v0, v0, Ln2/z;->c:LI0/a;

    invoke-virtual {v0, v3}, LI0/a;->j(Ljava/lang/String;)Ln2/n;

    move-result-object v0

    if-nez v0, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Intent Sender result delivered for unknown Fragment "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    iget v2, p1, Le/a;->I:I

    iget v1, v1, Ln2/w;->J:I

    iget-object p1, p1, Le/a;->J:Landroid/content/Intent;

    invoke-virtual {v0, v1, v2, p1}, Ln2/n;->v(IILandroid/content/Intent;)V

    :goto_0
    return-void
.end method

.method public get(I)LR/A;
    .locals 0

    iget-object p1, p0, LC/f;->J:Ljava/lang/Object;

    check-cast p1, LR/C;

    return-object p1
.end method

.method public h()Ljava/lang/Object;
    .locals 5

    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Lj3/c;

    check-cast v0, Lj3/h;

    iget-object v1, v0, Lj3/h;->J:Ll3/a;

    invoke-interface {v1}, Ll3/a;->d()J

    move-result-wide v1

    iget-object v3, v0, Lj3/h;->L:Lj3/a;

    iget-wide v3, v3, Lj3/a;->d:J

    sub-long/2addr v1, v3

    invoke-virtual {v0}, Lj3/h;->c()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "events"

    const-string v3, "timestamp_ms < ?"

    invoke-virtual {v0, v2, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw v1
.end method

.method public i(Lg1/I;)V
    .locals 1

    invoke-virtual {p1}, Lg1/I;->H()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "DepthSortedSet.add called on an unattached node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Lg1/C0;

    invoke-virtual {v0, p1}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public j(Ljava/util/concurrent/CancellationException;)V
    .locals 6

    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    iget v1, v0, Lx0/b;->K:I

    new-array v2, v1, [LU4/f;

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_0

    iget-object v5, v0, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v5, v5, v4

    check-cast v5, LV/f;

    iget-object v5, v5, LV/f;->b:LU4/g;

    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge v3, v1, :cond_1

    aget-object v4, v2, v3

    invoke-interface {v4, p1}, LU4/f;->H(Ljava/lang/Throwable;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    iget p1, v0, Lx0/b;->K:I

    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    const-string p1, "uncancelled requests present"

    invoke-static {p1}, LX/a;->c(Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method public k(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x2

    iget v2, p0, LC/f;->I:I

    packed-switch v2, :pswitch_data_0

    check-cast p1, LJ3/f;

    check-cast p2, LT3/e;

    new-instance v0, LJ3/c;

    invoke-direct {v0, p2, v1}, LJ3/c;-><init>(LT3/e;I)V

    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/a;->q()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, LJ3/o;

    iget-object p2, p0, LC/f;->J:Ljava/lang/Object;

    check-cast p2, Lo3/g;

    invoke-virtual {p1}, LJ3/a;->e()Landroid/os/Parcel;

    move-result-object v1

    sget v2, LJ3/j;->a:I

    invoke-virtual {v1, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    invoke-static {v1, p2}, LJ3/j;->c(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    const/4 p2, 0x3

    invoke-virtual {p1, v1, p2}, LJ3/a;->f(Landroid/os/Parcel;I)V

    return-void

    :pswitch_0
    check-cast p1, LJ3/m;

    check-cast p2, LT3/e;

    new-instance v2, LJ3/c;

    invoke-direct {v2, p2, v0}, LJ3/c;-><init>(LT3/e;I)V

    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/a;->q()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, LJ3/n;

    iget-object p2, p0, LC/f;->J:Ljava/lang/Object;

    check-cast p2, Lo3/h;

    invoke-virtual {p1}, LJ3/a;->e()Landroid/os/Parcel;

    move-result-object v0

    sget v3, LJ3/j;->a:I

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    invoke-static {v0, p2}, LJ3/j;->c(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    invoke-virtual {p1, v0, v1}, LJ3/a;->f(Landroid/os/Parcel;I)V

    return-void

    :pswitch_1
    check-cast p1, LM3/t0;

    check-cast p2, LT3/e;

    new-instance v1, LH3/b;

    invoke-direct {v1, p2}, LH3/b;-><init>(LT3/e;)V

    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/a;->q()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, LM3/u0;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object p2

    iget-object v2, p1, LM3/u0;->b:Ljava/lang/String;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    sget v2, LM3/k;->a:I

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    iget-object v1, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v1, LI3/w;

    const/4 v2, 0x1

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v1, p2, v0}, LI3/w;->writeToParcel(Landroid/os/Parcel;I)V

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_0
    iget-object p1, p1, LM3/u0;->a:Landroid/os/IBinder;

    invoke-interface {p1, v2, p2, v1, v0}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public l(FFFFI)V
    .locals 7

    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, LB/d;

    invoke-virtual {v0}, LB/d;->j()LO0/s;

    move-result-object v1

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-interface/range {v1 .. v6}, LO0/s;->p(FFFFI)V

    return-void
.end method

.method public m()J
    .locals 6

    sget v0, LO0/u;->h:I

    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Landroid/os/Parcel;

    invoke-virtual {v0}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    const-wide/16 v2, 0x3f

    and-long/2addr v2, v0

    const-wide/16 v4, 0x10

    cmp-long v4, v2, v4

    if-gez v4, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v4, -0x40

    and-long/2addr v0, v4

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    or-long/2addr v0, v2

    :goto_0
    return-wide v0
.end method

.method public n(Ljava/lang/Throwable;)V
    .locals 1

    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, LI1/i;

    invoke-virtual {v0, p1}, LI1/i;->b(Ljava/lang/Throwable;)Z

    return-void
.end method

.method public o()J
    .locals 5

    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Landroid/os/Parcel;

    invoke-virtual {v0}, Landroid/os/Parcel;->readByte()B

    move-result v1

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    if-ne v1, v2, :cond_0

    const-wide v1, 0x100000000L

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    const-wide v1, 0x200000000L

    goto :goto_0

    :cond_1
    move-wide v1, v3

    :goto_0
    invoke-static {v1, v2, v3, v4}, LD1/p;->a(JJ)Z

    move-result v3

    if-eqz v3, :cond_2

    sget-wide v0, LD1/o;->c:J

    return-wide v0

    :cond_2
    invoke-virtual {v0}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    invoke-static {v1, v2, v0}, LO3/D;->c(JF)J

    move-result-wide v0

    return-wide v0
.end method

.method public onFailure(Ljava/lang/Exception;)V
    .locals 1

    iget-object p1, p0, LC/f;->J:Ljava/lang/Object;

    check-cast p1, LU4/g;

    invoke-virtual {p1}, LU4/g;->u()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, LU4/g;->y(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onSuccess(Ljava/lang/Object;)V
    .locals 1

    iget v0, p0, LC/f;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Ljava/lang/Void;

    iget-object p1, p0, LC/f;->J:Ljava/lang/Object;

    check-cast p1, Lq3/i;

    iget-object p1, p1, Lq3/i;->J:Ljava/lang/Object;

    check-cast p1, LT3/e;

    iget-object p1, p1, LT3/e;->a:LT3/j;

    invoke-virtual {p1}, LT3/j;->h()V

    return-void

    :pswitch_0
    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, LI1/i;

    :try_start_0
    invoke-virtual {v0, p1}, LI1/i;->a(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-virtual {v0, p1}, LI1/i;->b(Ljava/lang/Throwable;)Z

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public p(FFFF)V
    .locals 9

    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, LB/d;

    invoke-virtual {v0}, LB/d;->j()LO0/s;

    move-result-object v1

    invoke-virtual {v0}, LB/d;->s()J

    move-result-wide v2

    const/16 v4, 0x20

    shr-long/2addr v2, v4

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    add-float/2addr p3, p1

    sub-float/2addr v2, p3

    invoke-virtual {v0}, LB/d;->s()J

    move-result-wide v5

    const-wide v7, 0xffffffffL

    and-long/2addr v5, v7

    long-to-int p3, v5

    invoke-static {p3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p3

    add-float/2addr p4, p2

    sub-float/2addr p3, p4

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p4

    int-to-long v2, p4

    invoke-static {p3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p3

    int-to-long p3, p3

    shl-long/2addr v2, v4

    and-long/2addr p3, v7

    or-long/2addr p3, v2

    shr-long v2, p3, v4

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_0

    and-long v4, p3, v7

    long-to-int v2, v4

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_1

    const-string v2, "Width and height must be greater than or equal to zero"

    invoke-static {v2}, LO0/E;->a(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {v0, p3, p4}, LB/d;->G(J)V

    invoke-interface {v1, p1, p2}, LO0/s;->q(FF)V

    return-void
.end method

.method public q()V
    .locals 4

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iget-object v1, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v1, Lapp/repeatit/MainActivity;

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x7f030144

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    const v2, 0x7f030142

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    iget v2, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources$Theme;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    :cond_0
    const v2, 0x7f0300fb

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    invoke-virtual {p0, v1, v0}, LC/f;->w(Landroid/content/res/Resources$Theme;Landroid/util/TypedValue;)V

    return-void
.end method

.method public r()V
    .locals 1

    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Ln2/p;

    iget-object v0, v0, Ln2/p;->L:Ln2/z;

    invoke-virtual {v0}, Ln2/z;->L()V

    return-void
.end method

.method public s(Lg1/I;)Z
    .locals 1

    invoke-virtual {p1}, Lg1/I;->H()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "DepthSortedSet.remove called on an unattached node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Lg1/C0;

    invoke-virtual {v0, p1}, Ljava/util/AbstractCollection;->remove(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public t()V
    .locals 5

    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    iget v1, v0, Lx0/b;->K:I

    const/4 v2, 0x0

    invoke-static {v2, v1}, LO3/y3;->j(II)LP4/e;

    move-result-object v1

    iget v2, v1, LP4/c;->I:I

    iget v1, v1, LP4/c;->J:I

    if-gt v2, v1, :cond_0

    :goto_0
    iget-object v3, v0, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v3, v3, v2

    check-cast v3, LV/f;

    iget-object v3, v3, LV/f;->b:LU4/g;

    sget-object v4, Lx4/n;->a:Lx4/n;

    invoke-virtual {v3, v4}, LU4/g;->y(Ljava/lang/Object;)V

    if-eq v2, v1, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lx0/b;->h()V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget v0, p0, LC/f;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_0
    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Lg1/C0;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x14
        :pswitch_0
    .end packed-switch
.end method

.method public u(FFJ)V
    .locals 5

    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, LB/d;

    invoke-virtual {v0}, LB/d;->j()LO0/s;

    move-result-object v0

    const/16 v1, 0x20

    shr-long v1, p3, v1

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const-wide v3, 0xffffffffL

    and-long/2addr p3, v3

    long-to-int p3, p3

    invoke-static {p3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p4

    invoke-interface {v0, v2, p4}, LO0/s;->q(FF)V

    invoke-interface {v0, p1, p2}, LO0/s;->e(FF)V

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    neg-float p1, p1

    invoke-static {p3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    neg-float p2, p2

    invoke-interface {v0, p1, p2}, LO0/s;->q(FF)V

    return-void
.end method

.method public w(Landroid/content/res/Resources$Theme;Landroid/util/TypedValue;)V
    .locals 2

    const v0, 0x7f0300dd

    const/4 v1, 0x1

    invoke-virtual {p1, v0, p2, v1}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    iget p1, p2, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_0

    iget-object p2, p0, LC/f;->J:Ljava/lang/Object;

    check-cast p2, Lapp/repeatit/MainActivity;

    invoke-virtual {p2, p1}, Landroid/app/Activity;->setTheme(I)V

    :cond_0
    return-void
.end method

.method public x(FF)V
    .locals 1

    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, LB/d;

    invoke-virtual {v0}, LB/d;->j()LO0/s;

    move-result-object v0

    invoke-interface {v0, p1, p2}, LO0/s;->q(FF)V

    return-void
.end method
