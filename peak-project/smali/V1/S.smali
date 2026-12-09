.class public LV1/S;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final b:LV1/V;


# instance fields
.field public final a:LV1/V;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    new-instance v0, LV1/K;

    invoke-direct {v0}, LV1/K;-><init>()V

    goto :goto_0

    :cond_0
    const/16 v1, 0x1d

    if-lt v0, v1, :cond_1

    new-instance v0, LV1/J;

    invoke-direct {v0}, LV1/J;-><init>()V

    goto :goto_0

    :cond_1
    new-instance v0, LV1/I;

    invoke-direct {v0}, LV1/I;-><init>()V

    :goto_0
    invoke-virtual {v0}, LV1/L;->b()LV1/V;

    move-result-object v0

    iget-object v0, v0, LV1/V;->a:LV1/S;

    invoke-virtual {v0}, LV1/S;->a()LV1/V;

    move-result-object v0

    iget-object v0, v0, LV1/V;->a:LV1/S;

    invoke-virtual {v0}, LV1/S;->b()LV1/V;

    move-result-object v0

    iget-object v0, v0, LV1/V;->a:LV1/S;

    invoke-virtual {v0}, LV1/S;->c()LV1/V;

    move-result-object v0

    sput-object v0, LV1/S;->b:LV1/V;

    return-void
.end method

.method public constructor <init>(LV1/V;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV1/S;->a:LV1/V;

    return-void
.end method


# virtual methods
.method public a()LV1/V;
    .locals 1

    iget-object v0, p0, LV1/S;->a:LV1/V;

    return-object v0
.end method

.method public b()LV1/V;
    .locals 1

    iget-object v0, p0, LV1/S;->a:LV1/V;

    return-object v0
.end method

.method public c()LV1/V;
    .locals 1

    iget-object v0, p0, LV1/S;->a:LV1/V;

    return-object v0
.end method

.method public d(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public e(LV1/V;)V
    .locals 0

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, LV1/S;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, LV1/S;

    invoke-virtual {p0}, LV1/S;->p()Z

    move-result v1

    invoke-virtual {p1}, LV1/S;->p()Z

    move-result v3

    if-ne v1, v3, :cond_2

    invoke-virtual {p0}, LV1/S;->o()Z

    move-result v1

    invoke-virtual {p1}, LV1/S;->o()Z

    move-result v3

    if-ne v1, v3, :cond_2

    invoke-virtual {p0}, LV1/S;->l()LN1/b;

    move-result-object v1

    invoke-virtual {p1}, LV1/S;->l()LN1/b;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, LV1/S;->j()LN1/b;

    move-result-object v1

    invoke-virtual {p1}, LV1/S;->j()LN1/b;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, LV1/S;->f()LV1/d;

    move-result-object v1

    invoke-virtual {p1}, LV1/S;->f()LV1/d;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    return v0
.end method

.method public f()LV1/d;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public g(I)LN1/b;
    .locals 0

    sget-object p1, LN1/b;->e:LN1/b;

    return-object p1
.end method

.method public h(I)LN1/b;
    .locals 1

    and-int/lit8 p1, p1, 0x8

    if-nez p1, :cond_0

    sget-object p1, LN1/b;->e:LN1/b;

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unable to query the maximum insets for IME"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public hashCode()I
    .locals 5

    invoke-virtual {p0}, LV1/S;->p()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0}, LV1/S;->o()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0}, LV1/S;->l()LN1/b;

    move-result-object v2

    invoke-virtual {p0}, LV1/S;->j()LN1/b;

    move-result-object v3

    invoke-virtual {p0}, LV1/S;->f()LV1/d;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public i()LN1/b;
    .locals 1

    invoke-virtual {p0}, LV1/S;->l()LN1/b;

    move-result-object v0

    return-object v0
.end method

.method public j()LN1/b;
    .locals 1

    sget-object v0, LN1/b;->e:LN1/b;

    return-object v0
.end method

.method public k()LN1/b;
    .locals 1

    invoke-virtual {p0}, LV1/S;->l()LN1/b;

    move-result-object v0

    return-object v0
.end method

.method public l()LN1/b;
    .locals 1

    sget-object v0, LN1/b;->e:LN1/b;

    return-object v0
.end method

.method public m()LN1/b;
    .locals 1

    invoke-virtual {p0}, LV1/S;->l()LN1/b;

    move-result-object v0

    return-object v0
.end method

.method public n(IIII)LV1/V;
    .locals 0

    sget-object p1, LV1/S;->b:LV1/V;

    return-object p1
.end method

.method public o()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public p()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public q(I)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public r([LN1/b;)V
    .locals 0

    return-void
.end method

.method public s(LN1/b;)V
    .locals 0

    return-void
.end method

.method public t(LV1/V;)V
    .locals 0

    return-void
.end method

.method public u(LN1/b;)V
    .locals 0

    return-void
.end method
