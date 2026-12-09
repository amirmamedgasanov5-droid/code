.class public final Lw0/L;
.super LP3/X4;
.source "SourceFile"


# instance fields
.field public a:[Lw0/J;

.field public b:I

.field public c:[I

.field public d:I

.field public e:[Ljava/lang/Object;

.field public f:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    new-array v1, v0, [Lw0/J;

    iput-object v1, p0, Lw0/L;->a:[Lw0/J;

    new-array v1, v0, [I

    iput-object v1, p0, Lw0/L;->c:[I

    new-array v0, v0, [Ljava/lang/Object;

    iput-object v0, p0, Lw0/L;->e:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    const/4 v0, 0x0

    iput v0, p0, Lw0/L;->b:I

    iput v0, p0, Lw0/L;->d:I

    iget-object v1, p0, Lw0/L;->e:[Ljava/lang/Object;

    iget v2, p0, Lw0/L;->f:I

    invoke-static {v1, v0, v2}, Ly4/k;->l([Ljava/lang/Object;II)V

    iput v0, p0, Lw0/L;->f:I

    return-void
.end method

.method public final b(Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 9

    invoke-virtual {p0}, Lw0/L;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Lq0/t;

    invoke-direct {v0, p0}, Lq0/t;-><init>(Lw0/L;)V

    :goto_0
    iget-object v1, v0, Lq0/t;->e:Ljava/lang/Object;

    move-object v7, v1

    check-cast v7, Lw0/L;

    iget-object v1, v7, Lw0/L;->a:[Lw0/J;

    iget v2, v0, Lq0/t;->b:I

    aget-object v1, v1, v2

    invoke-virtual {v1, v0}, Lw0/J;->b(Lq0/t;)Lv0/a;

    move-result-object v8

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    :try_start_0
    invoke-virtual/range {v1 .. v6}, Lw0/J;->a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget v1, v0, Lq0/t;->b:I

    iget v2, v7, Lw0/L;->b:I

    if-lt v1, v2, :cond_0

    goto :goto_2

    :cond_0
    iget-object v3, v7, Lw0/L;->a:[Lw0/J;

    aget-object v3, v3, v1

    iget v4, v0, Lq0/t;->c:I

    iget v5, v3, Lw0/J;->a:I

    add-int/2addr v4, v5

    iput v4, v0, Lq0/t;->c:I

    iget v4, v0, Lq0/t;->d:I

    iget v3, v3, Lw0/J;->b:I

    add-int/2addr v4, v3

    iput v4, v0, Lq0/t;->d:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lq0/t;->b:I

    if-ge v1, v2, :cond_2

    goto :goto_0

    :catchall_0
    move-exception p1

    if-nez p4, :cond_1

    goto :goto_1

    :cond_1
    new-instance p3, LL2/o;

    const/16 v0, 0xc

    invoke-direct {p3, v8, p2, p4, v0}, LL2/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {p1, p3}, LO3/K;->a(Ljava/lang/Throwable;LK4/a;)Z

    :goto_1
    throw p1

    :cond_2
    :goto_2
    invoke-virtual {p0}, Lw0/L;->a()V

    return-void
.end method

.method public final c()Z
    .locals 1

    iget v0, p0, Lw0/L;->b:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final d()Z
    .locals 1

    iget v0, p0, Lw0/L;->b:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final e(Lw0/J;)V
    .locals 6

    iget v0, p0, Lw0/L;->b:I

    iget-object v1, p0, Lw0/L;->a:[Lw0/J;

    array-length v2, v1

    const/16 v3, 0x400

    const/4 v4, 0x0

    if-ne v0, v2, :cond_1

    if-le v0, v3, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    add-int/2addr v2, v0

    new-array v2, v2, [Lw0/J;

    invoke-static {v1, v4, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v2, p0, Lw0/L;->a:[Lw0/J;

    :cond_1
    iget v0, p0, Lw0/L;->d:I

    iget v1, p1, Lw0/J;->a:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lw0/L;->c:[I

    array-length v2, v1

    if-le v0, v2, :cond_4

    if-le v2, v3, :cond_2

    move v5, v3

    goto :goto_1

    :cond_2
    move v5, v2

    :goto_1
    add-int/2addr v5, v2

    if-ge v5, v0, :cond_3

    goto :goto_2

    :cond_3
    move v0, v5

    :goto_2
    new-array v0, v0, [I

    invoke-static {v4, v4, v2, v1, v0}, Ly4/k;->e(III[I[I)V

    iput-object v0, p0, Lw0/L;->c:[I

    :cond_4
    iget v0, p0, Lw0/L;->f:I

    iget v1, p1, Lw0/J;->b:I

    add-int/2addr v0, v1

    iget-object v2, p0, Lw0/L;->e:[Ljava/lang/Object;

    array-length v5, v2

    if-le v0, v5, :cond_7

    if-le v5, v3, :cond_5

    goto :goto_3

    :cond_5
    move v3, v5

    :goto_3
    add-int/2addr v3, v5

    if-ge v3, v0, :cond_6

    goto :goto_4

    :cond_6
    move v0, v3

    :goto_4
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v2, v4, v0, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v0, p0, Lw0/L;->e:[Ljava/lang/Object;

    :cond_7
    iget-object v0, p0, Lw0/L;->a:[Lw0/J;

    iget v2, p0, Lw0/L;->b:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lw0/L;->b:I

    aput-object p1, v0, v2

    iget v0, p0, Lw0/L;->d:I

    iget p1, p1, Lw0/J;->a:I

    add-int/2addr v0, p1

    iput v0, p0, Lw0/L;->d:I

    iget p1, p0, Lw0/L;->f:I

    add-int/2addr p1, v1

    iput p1, p0, Lw0/L;->f:I

    return-void
.end method
