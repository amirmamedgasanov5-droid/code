.class public final synthetic LP3/W7;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LT3/c;
.implements Lj3/f;


# instance fields
.field public I:J

.field public final J:Ljava/lang/Object;


# direct methods
.method public constructor <init>(JLd3/b;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, LP3/W7;->I:J

    iput-object p3, p0, LP3/W7;->J:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(JLjava/lang/Object;)V
    .locals 0

    .line 2
    iput-object p3, p0, LP3/W7;->J:Ljava/lang/Object;

    iput-wide p1, p0, LP3/W7;->I:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lq/s;)V
    .locals 2

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP3/W7;->J:Ljava/lang/Object;

    const-wide/16 v0, -0x1

    .line 4
    iput-wide v0, p0, LP3/W7;->I:J

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    check-cast p1, Landroid/database/sqlite/SQLiteDatabase;

    sget-object v0, Lj3/h;->M:La3/b;

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    iget-wide v1, p0, LP3/W7;->I:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "next_request_ms"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    iget-object v1, p0, LP3/W7;->J:Ljava/lang/Object;

    check-cast v1, Ld3/b;

    iget-object v2, v1, Ld3/b;->a:Ljava/lang/String;

    iget-object v3, v1, Ld3/b;->c:La3/c;

    invoke-static {v3}, Lm3/a;->a(La3/c;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v2, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v4, "backend_name = ? and priority = ?"

    const-string v5, "transport_contexts"

    invoke-virtual {p1, v5, v0, v4, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    const/4 v4, 0x1

    const/4 v6, 0x0

    if-ge v2, v4, :cond_0

    const-string v2, "backend_name"

    iget-object v1, v1, Ld3/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v3}, Lm3/a;->a(La3/c;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "priority"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {p1, v5, v6, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    :cond_0
    return-object v6
.end method

.method public b(La1/r;F)J
    .locals 6

    iget-wide v0, p1, La1/r;->g:J

    iget-wide v2, p1, La1/r;->c:J

    invoke-static {v2, v3, v0, v1}, LN0/b;->g(JJ)J

    move-result-wide v0

    iget-wide v2, p0, LP3/W7;->I:J

    invoke-static {v2, v3, v0, v1}, LN0/b;->h(JJ)J

    move-result-wide v0

    iput-wide v0, p0, LP3/W7;->I:J

    iget-object p1, p0, LP3/W7;->J:Ljava/lang/Object;

    check-cast p1, LV/v0;

    if-nez p1, :cond_0

    invoke-static {v0, v1}, LN0/b;->d(J)F

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0, v1}, LP3/W7;->d(J)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    :goto_0
    cmpl-float v0, v0, p2

    if-ltz v0, :cond_4

    if-nez p1, :cond_1

    iget-wide v0, p0, LP3/W7;->I:J

    invoke-static {v0, v1}, LN0/b;->d(J)F

    move-result p1

    invoke-static {v0, v1, p1}, LN0/b;->b(JF)J

    move-result-wide v0

    invoke-static {v0, v1, p2}, LN0/b;->i(JF)J

    move-result-wide p1

    iget-wide v0, p0, LP3/W7;->I:J

    invoke-static {v0, v1, p1, p2}, LN0/b;->g(JJ)J

    move-result-wide p1

    goto :goto_4

    :cond_1
    iget-wide v0, p0, LP3/W7;->I:J

    invoke-virtual {p0, v0, v1}, LP3/W7;->d(J)F

    move-result v0

    iget-wide v1, p0, LP3/W7;->I:J

    invoke-virtual {p0, v1, v2}, LP3/W7;->d(J)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->signum(F)F

    move-result v1

    mul-float/2addr v1, p2

    sub-float/2addr v0, v1

    iget-wide v1, p0, LP3/W7;->I:J

    sget-object p2, LV/v0;->J:LV/v0;

    const/16 v3, 0x20

    const-wide v4, 0xffffffffL

    if-ne p1, p2, :cond_2

    and-long/2addr v1, v4

    :goto_1
    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    goto :goto_2

    :cond_2
    shr-long/2addr v1, v3

    goto :goto_1

    :goto_2
    if-ne p1, p2, :cond_3

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long p1, p1

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    :goto_3
    int-to-long v0, v0

    shl-long/2addr p1, v3

    and-long/2addr v0, v4

    or-long/2addr p1, v0

    goto :goto_4

    :cond_3
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long p1, p1

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    goto :goto_3

    :cond_4
    const-wide p1, 0x7fc000007fc00000L    # 2.247117487993712E307

    :goto_4
    return-wide p1
.end method

.method public c()I
    .locals 6

    iget-object v0, p0, LP3/W7;->J:Ljava/lang/Object;

    check-cast v0, Lq/s;

    invoke-virtual {v0}, Lq/s;->c()Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x2bc

    return v0

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, LP3/W7;->I:J

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    iput-wide v0, p0, LP3/W7;->I:J

    :cond_1
    iget-wide v2, p0, LP3/W7;->I:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x1d4c0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_2

    const/16 v0, 0x3e8

    return v0

    :cond_2
    const-wide/32 v2, 0x493e0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_3

    const/16 v0, 0x7d0

    return v0

    :cond_3
    const/16 v0, 0xfa0

    return v0
.end method

.method public d(J)F
    .locals 2

    sget-object v0, LV/v0;->J:LV/v0;

    iget-object v1, p0, LP3/W7;->J:Ljava/lang/Object;

    check-cast v1, LV/v0;

    if-ne v1, v0, :cond_0

    const/16 v0, 0x20

    shr-long/2addr p1, v0

    :goto_0
    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    goto :goto_1

    :cond_0
    const-wide v0, 0xffffffffL

    and-long/2addr p1, v0

    goto :goto_0

    :goto_1
    return p1
.end method

.method public onFailure(Ljava/lang/Exception;)V
    .locals 2

    iget-object p1, p0, LP3/W7;->J:Ljava/lang/Object;

    check-cast p1, Lo0/p;

    iget-object p1, p1, Lo0/p;->K:Ljava/lang/Object;

    check-cast p1, Ljava/util/concurrent/atomic/AtomicLong;

    iget-wide v0, p0, LP3/W7;->I:J

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    return-void
.end method
