.class public abstract LV1/L;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LV1/V;

.field public b:[LN1/b;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    new-instance v0, LV1/V;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LV1/V;-><init>(LV1/V;)V

    invoke-direct {p0, v0}, LV1/L;-><init>(LV1/V;)V

    return-void
.end method

.method public constructor <init>(LV1/V;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, LV1/L;->a:LV1/V;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    iget-object v0, p0, LV1/L;->b:[LN1/b;

    if-eqz v0, :cond_4

    const/4 v1, 0x0

    aget-object v1, v0, v1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    iget-object v3, p0, LV1/L;->a:LV1/V;

    if-nez v0, :cond_0

    iget-object v0, v3, LV1/V;->a:LV1/S;

    const/4 v4, 0x2

    invoke-virtual {v0, v4}, LV1/S;->g(I)LN1/b;

    move-result-object v0

    :cond_0
    if-nez v1, :cond_1

    iget-object v1, v3, LV1/V;->a:LV1/S;

    invoke-virtual {v1, v2}, LV1/S;->g(I)LN1/b;

    move-result-object v1

    :cond_1
    invoke-static {v1, v0}, LN1/b;->a(LN1/b;LN1/b;)LN1/b;

    move-result-object v0

    invoke-virtual {p0, v0}, LV1/L;->g(LN1/b;)V

    iget-object v0, p0, LV1/L;->b:[LN1/b;

    const/16 v1, 0x10

    invoke-static {v1}, LO3/a4;->a(I)I

    move-result v1

    aget-object v0, v0, v1

    if-eqz v0, :cond_2

    invoke-virtual {p0, v0}, LV1/L;->f(LN1/b;)V

    :cond_2
    iget-object v0, p0, LV1/L;->b:[LN1/b;

    const/16 v1, 0x20

    invoke-static {v1}, LO3/a4;->a(I)I

    move-result v1

    aget-object v0, v0, v1

    if-eqz v0, :cond_3

    invoke-virtual {p0, v0}, LV1/L;->d(LN1/b;)V

    :cond_3
    iget-object v0, p0, LV1/L;->b:[LN1/b;

    const/16 v1, 0x40

    invoke-static {v1}, LO3/a4;->a(I)I

    move-result v1

    aget-object v0, v0, v1

    if-eqz v0, :cond_4

    invoke-virtual {p0, v0}, LV1/L;->h(LN1/b;)V

    :cond_4
    return-void
.end method

.method public abstract b()LV1/V;
.end method

.method public c(ILN1/b;)V
    .locals 3

    iget-object v0, p0, LV1/L;->b:[LN1/b;

    if-nez v0, :cond_0

    const/16 v0, 0x9

    new-array v0, v0, [LN1/b;

    iput-object v0, p0, LV1/L;->b:[LN1/b;

    :cond_0
    const/4 v0, 0x1

    :goto_0
    const/16 v1, 0x100

    if-gt v0, v1, :cond_2

    and-int v1, p1, v0

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    iget-object v1, p0, LV1/L;->b:[LN1/b;

    invoke-static {v0}, LO3/a4;->a(I)I

    move-result v2

    aput-object p2, v1, v2

    :goto_1
    shl-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public d(LN1/b;)V
    .locals 0

    return-void
.end method

.method public abstract e(LN1/b;)V
.end method

.method public f(LN1/b;)V
    .locals 0

    return-void
.end method

.method public abstract g(LN1/b;)V
.end method

.method public h(LN1/b;)V
    .locals 0

    return-void
.end method
