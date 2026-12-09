.class final Landroidx/compose/ui/input/nestedscroll/NestedScrollElement;
.super Lg1/b0;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lg1/b0;"
    }
.end annotation


# instance fields
.field public final a:LZ0/d;


# direct methods
.method public constructor <init>(LZ0/d;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/input/nestedscroll/NestedScrollElement;->a:LZ0/d;

    return-void
.end method


# virtual methods
.method public final e()LH0/p;
    .locals 3

    new-instance v0, LZ0/g;

    sget-object v1, LG1/o;->a:LN3/v;

    iget-object v2, p0, Landroidx/compose/ui/input/nestedscroll/NestedScrollElement;->a:LZ0/d;

    invoke-direct {v0, v1, v2}, LZ0/g;-><init>(LZ0/a;LZ0/d;)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, Landroidx/compose/ui/input/nestedscroll/NestedScrollElement;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    check-cast p1, Landroidx/compose/ui/input/nestedscroll/NestedScrollElement;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, LG1/o;->a:LN3/v;

    invoke-virtual {v0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    iget-object p1, p1, Landroidx/compose/ui/input/nestedscroll/NestedScrollElement;->a:LZ0/d;

    iget-object v0, p0, Landroidx/compose/ui/input/nestedscroll/NestedScrollElement;->a:LZ0/d;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    return v1

    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method public final f(LH0/p;)V
    .locals 3

    check-cast p1, LZ0/g;

    sget-object v0, LG1/o;->a:LN3/v;

    iput-object v0, p1, LZ0/g;->W:LZ0/a;

    iget-object v0, p1, LZ0/g;->X:LZ0/d;

    iget-object v1, v0, LZ0/d;->a:LZ0/g;

    const/4 v2, 0x0

    if-ne v1, p1, :cond_0

    iput-object v2, v0, LZ0/d;->a:LZ0/g;

    :cond_0
    iget-object v1, p0, Landroidx/compose/ui/input/nestedscroll/NestedScrollElement;->a:LZ0/d;

    if-nez v1, :cond_1

    new-instance v0, LZ0/d;

    invoke-direct {v0}, LZ0/d;-><init>()V

    iput-object v0, p1, LZ0/g;->X:LZ0/d;

    goto :goto_0

    :cond_1
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iput-object v1, p1, LZ0/g;->X:LZ0/d;

    :cond_2
    :goto_0
    iget-boolean v0, p1, LH0/p;->V:Z

    if-eqz v0, :cond_3

    iget-object v0, p1, LZ0/g;->X:LZ0/d;

    iput-object p1, v0, LZ0/d;->a:LZ0/g;

    iput-object v2, v0, LZ0/d;->b:LZ0/g;

    iput-object v2, p1, LZ0/g;->Y:LZ0/g;

    new-instance v1, LH1/G;

    const/4 v2, 0x5

    invoke-direct {v1, v2, p1}, LH1/G;-><init>(ILjava/lang/Object;)V

    iput-object v1, v0, LZ0/d;->c:Lkotlin/jvm/internal/l;

    invoke-virtual {p1}, LH0/p;->Y0()LU4/w;

    move-result-object p1

    iput-object p1, v0, LZ0/d;->d:LU4/w;

    :cond_3
    return-void
.end method

.method public final hashCode()I
    .locals 2

    sget-object v0, LG1/o;->a:LN3/v;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Landroidx/compose/ui/input/nestedscroll/NestedScrollElement;->a:LZ0/d;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    add-int/2addr v0, v1

    return v0
.end method
