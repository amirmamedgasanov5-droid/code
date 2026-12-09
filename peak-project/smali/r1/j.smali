.class public final Lr1/j;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lr1/I;


# direct methods
.method public constructor <init>(Lr1/I;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr1/j;->a:Lr1/I;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lr1/j;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    iget-object v1, p0, Lr1/j;->a:Lr1/I;

    check-cast p1, Lr1/j;

    iget-object v3, p1, Lr1/j;->a:Lr1/I;

    iget-object v4, v1, Lr1/I;->a:Lr1/g;

    iget-object v3, v3, Lr1/I;->a:Lr1/g;

    invoke-static {v4, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object p1, p1, Lr1/j;->a:Lr1/I;

    iget-object v3, v1, Lr1/I;->b:Lr1/N;

    iget-object v4, p1, Lr1/I;->b:Lr1/N;

    invoke-virtual {v3, v4}, Lr1/N;->c(Lr1/N;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, v1, Lr1/I;->c:Ljava/util/List;

    iget-object v4, p1, Lr1/I;->c:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget v3, v1, Lr1/I;->d:I

    iget v4, p1, Lr1/I;->d:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget-boolean v3, v1, Lr1/I;->e:Z

    iget-boolean v4, p1, Lr1/I;->e:Z

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget v3, v1, Lr1/I;->f:I

    iget v4, p1, Lr1/I;->f:I

    invoke-static {v3, v4}, LO3/u;->a(II)Z

    move-result v3

    if-nez v3, :cond_7

    return v2

    :cond_7
    iget-object v3, v1, Lr1/I;->g:LD1/c;

    iget-object v4, p1, Lr1/I;->g:LD1/c;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    return v2

    :cond_8
    iget-object v3, v1, Lr1/I;->h:LD1/m;

    iget-object v4, p1, Lr1/I;->h:LD1/m;

    if-eq v3, v4, :cond_9

    return v2

    :cond_9
    iget-object v3, v1, Lr1/I;->i:Lv1/m;

    iget-object v4, p1, Lr1/I;->i:Lv1/m;

    if-eq v3, v4, :cond_a

    return v2

    :cond_a
    iget-wide v3, v1, Lr1/I;->j:J

    iget-wide v5, p1, Lr1/I;->j:J

    invoke-static {v3, v4, v5, v6}, LD1/a;->b(JJ)Z

    move-result p1

    if-nez p1, :cond_b

    return v2

    :cond_b
    return v0
.end method

.method public final hashCode()I
    .locals 9

    iget-object v0, p0, Lr1/j;->a:Lr1/I;

    iget-object v1, v0, Lr1/I;->a:Lr1/g;

    invoke-virtual {v1}, Lr1/g;->hashCode()I

    move-result v1

    const/16 v2, 0x1f

    mul-int/2addr v1, v2

    iget-object v3, v0, Lr1/I;->b:Lr1/N;

    iget-object v4, v3, Lr1/N;->a:Lr1/E;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, LD1/o;->b:[LD1/p;

    iget-wide v5, v4, Lr1/E;->b:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    mul-int/2addr v5, v2

    const/4 v6, 0x0

    iget-object v7, v4, Lr1/E;->c:Lv1/y;

    if-eqz v7, :cond_0

    iget v7, v7, Lv1/y;->I:I

    goto :goto_0

    :cond_0
    move v7, v6

    :goto_0
    add-int/2addr v5, v7

    mul-int/2addr v5, v2

    iget-object v7, v4, Lr1/E;->d:Lv1/u;

    if-eqz v7, :cond_1

    iget v7, v7, Lv1/u;->a:I

    invoke-static {v7}, Ljava/lang/Integer;->hashCode(I)I

    move-result v7

    goto :goto_1

    :cond_1
    move v7, v6

    :goto_1
    add-int/2addr v5, v7

    mul-int/2addr v5, v2

    iget-object v7, v4, Lr1/E;->e:Lv1/v;

    if-eqz v7, :cond_2

    iget v7, v7, Lv1/v;->a:I

    invoke-static {v7}, Ljava/lang/Integer;->hashCode(I)I

    move-result v7

    goto :goto_2

    :cond_2
    move v7, v6

    :goto_2
    add-int/2addr v5, v7

    mul-int/2addr v5, v2

    iget-object v7, v4, Lr1/E;->f:Lv1/n;

    if-eqz v7, :cond_3

    invoke-virtual {v7}, Ljava/lang/Object;->hashCode()I

    move-result v7

    goto :goto_3

    :cond_3
    move v7, v6

    :goto_3
    add-int/2addr v5, v7

    mul-int/2addr v5, v2

    iget-object v7, v4, Lr1/E;->g:Ljava/lang/String;

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v7

    goto :goto_4

    :cond_4
    move v7, v6

    :goto_4
    add-int/2addr v5, v7

    mul-int/2addr v5, v2

    iget-wide v7, v4, Lr1/E;->h:J

    invoke-static {v5, v2, v7, v8}, LA/f;->c(IIJ)I

    move-result v5

    iget-object v7, v4, Lr1/E;->i:LC1/a;

    if-eqz v7, :cond_5

    iget v7, v7, LC1/a;->a:F

    invoke-static {v7}, Ljava/lang/Float;->hashCode(F)I

    move-result v7

    goto :goto_5

    :cond_5
    move v7, v6

    :goto_5
    add-int/2addr v5, v7

    mul-int/2addr v5, v2

    iget-object v7, v4, Lr1/E;->j:LC1/p;

    if-eqz v7, :cond_6

    invoke-virtual {v7}, LC1/p;->hashCode()I

    move-result v7

    goto :goto_6

    :cond_6
    move v7, v6

    :goto_6
    add-int/2addr v5, v7

    mul-int/2addr v5, v2

    iget-object v7, v4, Lr1/E;->k:Ly1/b;

    if-eqz v7, :cond_7

    iget-object v7, v7, Ly1/b;->I:Ljava/util/List;

    invoke-virtual {v7}, Ljava/lang/Object;->hashCode()I

    move-result v7

    goto :goto_7

    :cond_7
    move v7, v6

    :goto_7
    add-int/2addr v5, v7

    mul-int/2addr v5, v2

    sget v7, LO0/u;->h:I

    iget-wide v7, v4, Lr1/E;->l:J

    const/16 v4, 0x3c1

    invoke-static {v5, v4, v7, v8}, LA/f;->c(IIJ)I

    move-result v4

    iget-object v5, v3, Lr1/N;->b:Lr1/t;

    invoke-virtual {v5}, Lr1/t;->hashCode()I

    move-result v5

    add-int/2addr v5, v4

    mul-int/2addr v5, v2

    iget-object v3, v3, Lr1/N;->c:Lr1/w;

    if-eqz v3, :cond_8

    invoke-virtual {v3}, Lr1/w;->hashCode()I

    move-result v6

    :cond_8
    add-int/2addr v5, v6

    add-int/2addr v5, v1

    mul-int/2addr v5, v2

    iget-object v1, v0, Lr1/I;->c:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v5

    mul-int/2addr v1, v2

    iget v3, v0, Lr1/I;->d:I

    add-int/2addr v1, v3

    mul-int/2addr v1, v2

    iget-boolean v3, v0, Lr1/I;->e:Z

    invoke-static {v1, v2, v3}, LA/f;->d(IIZ)I

    move-result v1

    iget v3, v0, Lr1/I;->f:I

    invoke-static {v3, v1, v2}, LA/f;->b(III)I

    move-result v1

    iget-object v3, v0, Lr1/I;->g:LD1/c;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    add-int/2addr v3, v1

    mul-int/2addr v3, v2

    iget-object v1, v0, Lr1/I;->h:LD1/m;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v3

    mul-int/2addr v1, v2

    iget-object v3, v0, Lr1/I;->i:Lv1/m;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    add-int/2addr v3, v1

    mul-int/2addr v3, v2

    iget-wide v0, v0, Lr1/I;->j:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    add-int/2addr v0, v3

    return v0
.end method
