.class public final Lcom/kyant/backdrop/highlight/HighlightElement;
.super Lg1/b0;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lg1/b0;"
    }
.end annotation


# instance fields
.field public final a:Lr4/j;

.field public final b:LK4/a;


# direct methods
.method public constructor <init>(Lr4/j;LK4/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->a:Lr4/j;

    iput-object p2, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->b:LK4/a;

    return-void
.end method


# virtual methods
.method public final e()LH0/p;
    .locals 3

    new-instance v0, Lu4/b;

    iget-object v1, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->a:Lr4/j;

    iget-object v2, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->b:LK4/a;

    invoke-direct {v0, v1, v2}, Lu4/b;-><init>(Lr4/j;LK4/a;)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/kyant/backdrop/highlight/HighlightElement;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/kyant/backdrop/highlight/HighlightElement;

    iget-object v1, p1, Lcom/kyant/backdrop/highlight/HighlightElement;->a:Lr4/j;

    iget-object v3, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->a:Lr4/j;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->b:LK4/a;

    iget-object p1, p1, Lcom/kyant/backdrop/highlight/HighlightElement;->b:LK4/a;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final f(LH0/p;)V
    .locals 1

    check-cast p1, Lu4/b;

    const-string v0, "node"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->a:Lr4/j;

    iput-object v0, p1, Lu4/b;->W:Lr4/j;

    iget-object v0, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->b:LK4/a;

    iput-object v0, p1, Lu4/b;->X:LK4/a;

    invoke-static {p1}, Lg1/f;->m(Lg1/p;)V

    return-void
.end method

.method public final hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->a:Lr4/j;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->b:LK4/a;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method
