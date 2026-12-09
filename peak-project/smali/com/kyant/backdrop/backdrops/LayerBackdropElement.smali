.class final Lcom/kyant/backdrop/backdrops/LayerBackdropElement;
.super Lg1/b0;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lg1/b0;"
    }
.end annotation


# instance fields
.field public final a:Ls4/b;


# direct methods
.method public constructor <init>(Ls4/b;)V
    .locals 1

    const-string v0, "backdrop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->a:Ls4/b;

    return-void
.end method


# virtual methods
.method public final e()LH0/p;
    .locals 3

    new-instance v0, Ls4/d;

    const-string v1, "backdrop"

    iget-object v2, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->a:Ls4/b;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0}, LH0/p;-><init>()V

    iput-object v2, v0, Ls4/d;->W:Ls4/b;

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;

    iget-object p1, p1, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->a:Ls4/b;

    iget-object v1, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->a:Ls4/b;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final f(LH0/p;)V
    .locals 2

    check-cast p1, Ls4/d;

    const-string v0, "node"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "<set-?>"

    iget-object v1, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->a:Ls4/b;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, p1, Ls4/d;->W:Ls4/b;

    invoke-static {p1}, Lg1/f;->m(Lg1/p;)V

    return-void
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->a:Ls4/b;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method
