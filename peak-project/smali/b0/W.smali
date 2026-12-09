.class public final Lb0/W;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LE0/k;
.implements LE0/d;


# instance fields
.field public final I:LE0/l;

.field public final J:LE0/i;

.field public final K:LO/M;


# direct methods
.method public constructor <init>(LE0/k;Ljava/util/Map;LE0/i;)V
    .locals 2

    new-instance v0, LE0/e;

    const/16 v1, 0x1c

    invoke-direct {v0, v1, p1}, LE0/e;-><init>(ILjava/lang/Object;)V

    sget-object p1, LE0/m;->a:Lv0/U0;

    new-instance p1, LE0/l;

    invoke-direct {p1, p2, v0}, LE0/l;-><init>(Ljava/util/Map;LK4/c;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb0/W;->I:LE0/l;

    iput-object p3, p0, Lb0/W;->J:LE0/i;

    sget-object p1, LO/U;->a:LO/M;

    new-instance p1, LO/M;

    invoke-direct {p1}, LO/M;-><init>()V

    iput-object p1, p0, Lb0/W;->K:LO/M;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;LD0/g;Lv0/r;I)V
    .locals 7

    const v0, -0x33289084    # -1.1295024E8f

    invoke-virtual {p3, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p4, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p3, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p4

    goto :goto_1

    :cond_1
    move v0, p4

    :goto_1
    and-int/lit8 v1, p4, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p3, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, p4, 0x180

    if-nez v1, :cond_5

    invoke-virtual {p3, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v0, 0x93

    const/16 v2, 0x92

    if-eq v1, v2, :cond_6

    const/4 v1, 0x1

    goto :goto_4

    :cond_6
    const/4 v1, 0x0

    :goto_4
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {p3, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_9

    and-int/lit8 v0, v0, 0x7e

    iget-object v1, p0, Lb0/W;->J:LE0/i;

    invoke-virtual {v1, p1, p2, p3, v0}, LE0/i;->a(Ljava/lang/Object;LD0/g;Lv0/r;I)V

    invoke-virtual {p3, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p3, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_7

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne v1, v0, :cond_8

    :cond_7
    new-instance v1, LZ2/d;

    const/4 v0, 0x2

    invoke-direct {v1, p0, v0, p1}, LZ2/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p3, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    check-cast v1, LK4/c;

    invoke-static {p1, v1, p3}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    goto :goto_5

    :cond_9
    invoke-virtual {p3}, Lv0/r;->U()V

    :goto_5
    invoke-virtual {p3}, Lv0/r;->t()Lv0/p0;

    move-result-object p3

    if-eqz p3, :cond_a

    new-instance v6, LD0/d;

    const/16 v5, 0xa

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p4

    invoke-direct/range {v0 .. v5}, LD0/d;-><init>(LE0/d;Ljava/lang/Object;LD0/g;II)V

    iput-object v6, p3, Lv0/p0;->d:LK4/e;

    :cond_a
    return-void
.end method

.method public final b(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lb0/W;->J:LE0/i;

    invoke-virtual {v0, p1}, LE0/i;->b(Ljava/lang/Object;)V

    return-void
.end method

.method public final e(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Lb0/W;->I:LE0/l;

    invoke-virtual {v0, p1}, LE0/l;->e(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final f(Ljava/lang/String;LK4/a;)LE0/j;
    .locals 1

    iget-object v0, p0, Lb0/W;->I:LE0/l;

    invoke-virtual {v0, p1, p2}, LE0/l;->f(Ljava/lang/String;LK4/a;)LE0/j;

    move-result-object p1

    return-object p1
.end method

.method public final g()Ljava/util/Map;
    .locals 14

    iget-object v0, p0, Lb0/W;->K:LO/M;

    iget-object v1, v0, LO/M;->b:[Ljava/lang/Object;

    iget-object v0, v0, LO/M;->a:[J

    array-length v2, v0

    add-int/lit8 v2, v2, -0x2

    if-ltz v2, :cond_3

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    aget-wide v5, v0, v4

    not-long v7, v5

    const/4 v9, 0x7

    shl-long/2addr v7, v9

    and-long/2addr v7, v5

    const-wide v9, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v7, v9

    cmp-long v7, v7, v9

    if-eqz v7, :cond_2

    sub-int v7, v4, v2

    not-int v7, v7

    ushr-int/lit8 v7, v7, 0x1f

    const/16 v8, 0x8

    rsub-int/lit8 v7, v7, 0x8

    move v9, v3

    :goto_1
    if-ge v9, v7, :cond_1

    const-wide/16 v10, 0xff

    and-long/2addr v10, v5

    const-wide/16 v12, 0x80

    cmp-long v10, v10, v12

    if-gez v10, :cond_0

    shl-int/lit8 v10, v4, 0x3

    add-int/2addr v10, v9

    aget-object v10, v1, v10

    iget-object v11, p0, Lb0/W;->J:LE0/i;

    invoke-virtual {v11, v10}, LE0/i;->b(Ljava/lang/Object;)V

    :cond_0
    shr-long/2addr v5, v8

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_1
    if-ne v7, v8, :cond_3

    :cond_2
    if-eq v4, v2, :cond_3

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lb0/W;->I:LE0/l;

    invoke-virtual {v0}, LE0/l;->g()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public final h(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lb0/W;->I:LE0/l;

    invoke-virtual {v0, p1}, LE0/l;->h(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
