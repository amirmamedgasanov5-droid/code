.class public final LU0/E;
.super LU0/G;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Iterable;
.implements LL4/a;


# instance fields
.field public final I:Ljava/lang/String;

.field public final J:F

.field public final K:F

.field public final L:F

.field public final M:F

.field public final N:F

.field public final O:F

.field public final P:F

.field public final Q:Ljava/util/List;

.field public final R:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/lang/String;FFFFFFFLjava/util/List;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LU0/E;->I:Ljava/lang/String;

    iput p2, p0, LU0/E;->J:F

    iput p3, p0, LU0/E;->K:F

    iput p4, p0, LU0/E;->L:F

    iput p5, p0, LU0/E;->M:F

    iput p6, p0, LU0/E;->N:F

    iput p7, p0, LU0/E;->O:F

    iput p8, p0, LU0/E;->P:F

    iput-object p9, p0, LU0/E;->Q:Ljava/util/List;

    iput-object p10, p0, LU0/E;->R:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_5

    instance-of v2, p1, LU0/E;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    check-cast p1, LU0/E;

    iget-object v2, p1, LU0/E;->I:Ljava/lang/String;

    iget-object v3, p0, LU0/E;->I:Ljava/lang/String;

    invoke-static {v3, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    :cond_2
    iget v2, p0, LU0/E;->J:F

    iget v3, p1, LU0/E;->J:F

    cmpg-float v2, v2, v3

    if-nez v2, :cond_5

    iget v2, p0, LU0/E;->K:F

    iget v3, p1, LU0/E;->K:F

    cmpg-float v2, v2, v3

    if-nez v2, :cond_5

    iget v2, p0, LU0/E;->L:F

    iget v3, p1, LU0/E;->L:F

    cmpg-float v2, v2, v3

    if-nez v2, :cond_5

    iget v2, p0, LU0/E;->M:F

    iget v3, p1, LU0/E;->M:F

    cmpg-float v2, v2, v3

    if-nez v2, :cond_5

    iget v2, p0, LU0/E;->N:F

    iget v3, p1, LU0/E;->N:F

    cmpg-float v2, v2, v3

    if-nez v2, :cond_5

    iget v2, p0, LU0/E;->O:F

    iget v3, p1, LU0/E;->O:F

    cmpg-float v2, v2, v3

    if-nez v2, :cond_5

    iget v2, p0, LU0/E;->P:F

    iget v3, p1, LU0/E;->P:F

    cmpg-float v2, v2, v3

    if-nez v2, :cond_5

    iget-object v2, p0, LU0/E;->Q:Ljava/util/List;

    iget-object v3, p1, LU0/E;->Q:Ljava/util/List;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    return v1

    :cond_3
    iget-object v2, p0, LU0/E;->R:Ljava/util/List;

    iget-object p1, p1, LU0/E;->R:Ljava/util/List;

    invoke-static {v2, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    return v1

    :cond_4
    return v0

    :cond_5
    :goto_0
    return v1
.end method

.method public final hashCode()I
    .locals 3

    iget-object v0, p0, LU0/E;->I:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x1f

    mul-int/2addr v0, v1

    iget v2, p0, LU0/E;->J:F

    invoke-static {v2, v0, v1}, LA/f;->a(FII)I

    move-result v0

    iget v2, p0, LU0/E;->K:F

    invoke-static {v2, v0, v1}, LA/f;->a(FII)I

    move-result v0

    iget v2, p0, LU0/E;->L:F

    invoke-static {v2, v0, v1}, LA/f;->a(FII)I

    move-result v0

    iget v2, p0, LU0/E;->M:F

    invoke-static {v2, v0, v1}, LA/f;->a(FII)I

    move-result v0

    iget v2, p0, LU0/E;->N:F

    invoke-static {v2, v0, v1}, LA/f;->a(FII)I

    move-result v0

    iget v2, p0, LU0/E;->O:F

    invoke-static {v2, v0, v1}, LA/f;->a(FII)I

    move-result v0

    iget v2, p0, LU0/E;->P:F

    invoke-static {v2, v0, v1}, LA/f;->a(FII)I

    move-result v0

    iget-object v2, p0, LU0/E;->Q:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v2, v0

    mul-int/2addr v2, v1

    iget-object v0, p0, LU0/E;->R:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v2

    return v0
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 1

    new-instance v0, LA0/g;

    invoke-direct {v0, p0}, LA0/g;-><init>(LU0/E;)V

    return-object v0
.end method
