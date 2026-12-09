.class final Lcom/kyant/backdrop/DrawBackdropElement;
.super Lg1/b0;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lg1/b0;"
    }
.end annotation


# instance fields
.field public final a:Lr4/a;

.field public final b:Lr4/j;

.field public final c:LK4/c;

.field public final d:LK4/c;

.field public final e:Ls4/b;

.field public final f:LK4/c;

.field public final g:LK4/e;

.field public final h:LK4/c;

.field public final i:LK4/c;


# direct methods
.method public constructor <init>(Lr4/a;Lr4/j;LK4/c;LK4/c;Ls4/b;LK4/c;LK4/e;LK4/c;LK4/c;)V
    .locals 1

    const-string v0, "backdrop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "effects"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->a:Lr4/a;

    iput-object p2, p0, Lcom/kyant/backdrop/DrawBackdropElement;->b:Lr4/j;

    iput-object p3, p0, Lcom/kyant/backdrop/DrawBackdropElement;->c:LK4/c;

    iput-object p4, p0, Lcom/kyant/backdrop/DrawBackdropElement;->d:LK4/c;

    iput-object p5, p0, Lcom/kyant/backdrop/DrawBackdropElement;->e:Ls4/b;

    iput-object p6, p0, Lcom/kyant/backdrop/DrawBackdropElement;->f:LK4/c;

    iput-object p7, p0, Lcom/kyant/backdrop/DrawBackdropElement;->g:LK4/e;

    iput-object p8, p0, Lcom/kyant/backdrop/DrawBackdropElement;->h:LK4/c;

    iput-object p9, p0, Lcom/kyant/backdrop/DrawBackdropElement;->i:LK4/c;

    return-void
.end method


# virtual methods
.method public final e()LH0/p;
    .locals 11

    new-instance v10, Lr4/f;

    iget-object v7, p0, Lcom/kyant/backdrop/DrawBackdropElement;->g:LK4/e;

    iget-object v2, p0, Lcom/kyant/backdrop/DrawBackdropElement;->b:Lr4/j;

    iget-object v8, p0, Lcom/kyant/backdrop/DrawBackdropElement;->h:LK4/c;

    iget-object v9, p0, Lcom/kyant/backdrop/DrawBackdropElement;->i:LK4/c;

    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->a:Lr4/a;

    iget-object v3, p0, Lcom/kyant/backdrop/DrawBackdropElement;->c:LK4/c;

    iget-object v4, p0, Lcom/kyant/backdrop/DrawBackdropElement;->d:LK4/c;

    iget-object v5, p0, Lcom/kyant/backdrop/DrawBackdropElement;->e:Ls4/b;

    iget-object v6, p0, Lcom/kyant/backdrop/DrawBackdropElement;->f:LK4/c;

    move-object v0, v10

    invoke-direct/range {v0 .. v9}, Lr4/f;-><init>(Lr4/a;Lr4/j;LK4/c;LK4/c;Ls4/b;LK4/c;LK4/e;LK4/c;LK4/c;)V

    return-object v10
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/kyant/backdrop/DrawBackdropElement;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/kyant/backdrop/DrawBackdropElement;

    iget-object v1, p1, Lcom/kyant/backdrop/DrawBackdropElement;->a:Lr4/a;

    iget-object v3, p0, Lcom/kyant/backdrop/DrawBackdropElement;->a:Lr4/a;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->b:Lr4/j;

    iget-object v3, p1, Lcom/kyant/backdrop/DrawBackdropElement;->b:Lr4/j;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->c:LK4/c;

    iget-object v3, p1, Lcom/kyant/backdrop/DrawBackdropElement;->c:LK4/c;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->d:LK4/c;

    iget-object v3, p1, Lcom/kyant/backdrop/DrawBackdropElement;->d:LK4/c;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->e:Ls4/b;

    iget-object v3, p1, Lcom/kyant/backdrop/DrawBackdropElement;->e:Ls4/b;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->f:LK4/c;

    iget-object v3, p1, Lcom/kyant/backdrop/DrawBackdropElement;->f:LK4/c;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->g:LK4/e;

    iget-object v3, p1, Lcom/kyant/backdrop/DrawBackdropElement;->g:LK4/e;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->h:LK4/c;

    iget-object v3, p1, Lcom/kyant/backdrop/DrawBackdropElement;->h:LK4/c;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    return v2

    :cond_9
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->i:LK4/c;

    iget-object p1, p1, Lcom/kyant/backdrop/DrawBackdropElement;->i:LK4/c;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    return v2

    :cond_a
    return v0
.end method

.method public final f(LH0/p;)V
    .locals 2

    check-cast p1, Lr4/f;

    const-string v0, "node"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->a:Lr4/a;

    const-string v1, "<set-?>"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p1, Lr4/f;->W:Lr4/a;

    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->b:Lr4/j;

    iput-object v0, p1, Lr4/f;->X:Lr4/j;

    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->c:LK4/c;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p1, Lr4/f;->Y:LK4/c;

    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->d:LK4/c;

    iput-object v0, p1, Lr4/f;->Z:LK4/c;

    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->e:Ls4/b;

    iput-object v0, p1, Lr4/f;->a0:Ls4/b;

    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->f:LK4/c;

    iput-object v0, p1, Lr4/f;->b0:LK4/c;

    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->g:LK4/e;

    iput-object v0, p1, Lr4/f;->c0:LK4/e;

    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->h:LK4/c;

    iput-object v0, p1, Lr4/f;->d0:LK4/c;

    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->i:LK4/c;

    iput-object v0, p1, Lr4/f;->e0:LK4/c;

    new-instance v0, Lr4/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1}, Lr4/d;-><init>(ILjava/lang/Object;)V

    invoke-static {p1, v0}, Lg1/f;->t(LH0/p;LK4/a;)V

    return-void
.end method

.method public final hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->a:Lr4/a;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->b:Lr4/j;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->c:LK4/c;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/kyant/backdrop/DrawBackdropElement;->d:LK4/c;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/kyant/backdrop/DrawBackdropElement;->e:Ls4/b;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/kyant/backdrop/DrawBackdropElement;->f:LK4/c;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_2

    :cond_2
    move v2, v1

    :goto_2
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/kyant/backdrop/DrawBackdropElement;->g:LK4/e;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v2, v0

    mul-int/lit8 v2, v2, 0x1f

    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->h:LK4/c;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_3

    :cond_3
    move v0, v1

    :goto_3
    add-int/2addr v2, v0

    mul-int/lit8 v2, v2, 0x1f

    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->i:LK4/c;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :cond_4
    add-int/2addr v2, v1

    return v2
.end method
