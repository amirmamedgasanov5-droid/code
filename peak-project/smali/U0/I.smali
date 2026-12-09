.class public final LU0/I;
.super LU0/G;
.source "SourceFile"


# instance fields
.field public final I:Ljava/lang/String;

.field public final J:Ljava/lang/Object;

.field public final K:I

.field public final L:LO0/q;

.field public final M:F

.field public final N:LO0/q;

.field public final O:F

.field public final P:F

.field public final Q:I

.field public final R:I

.field public final S:F

.field public final T:F

.field public final U:F

.field public final V:F


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/List;ILO0/q;FLO0/q;FFIIFFFF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LU0/I;->I:Ljava/lang/String;

    iput-object p2, p0, LU0/I;->J:Ljava/lang/Object;

    iput p3, p0, LU0/I;->K:I

    iput-object p4, p0, LU0/I;->L:LO0/q;

    iput p5, p0, LU0/I;->M:F

    iput-object p6, p0, LU0/I;->N:LO0/q;

    iput p7, p0, LU0/I;->O:F

    iput p8, p0, LU0/I;->P:F

    iput p9, p0, LU0/I;->Q:I

    iput p10, p0, LU0/I;->R:I

    iput p11, p0, LU0/I;->S:F

    iput p12, p0, LU0/I;->T:F

    iput p13, p0, LU0/I;->U:F

    iput p14, p0, LU0/I;->V:F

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

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, LU0/I;

    if-eq v3, v2, :cond_1

    goto/16 :goto_0

    :cond_1
    check-cast p1, LU0/I;

    iget-object v2, p0, LU0/I;->I:Ljava/lang/String;

    iget-object v3, p1, LU0/I;->I:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    :cond_2
    iget-object v2, p0, LU0/I;->L:LO0/q;

    iget-object v3, p1, LU0/I;->L:LO0/q;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    return v1

    :cond_3
    iget v2, p0, LU0/I;->M:F

    iget v3, p1, LU0/I;->M:F

    cmpg-float v2, v2, v3

    if-nez v2, :cond_8

    iget-object v2, p0, LU0/I;->N:LO0/q;

    iget-object v3, p1, LU0/I;->N:LO0/q;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    return v1

    :cond_4
    iget v2, p0, LU0/I;->O:F

    iget v3, p1, LU0/I;->O:F

    cmpg-float v2, v2, v3

    if-nez v2, :cond_8

    iget v2, p0, LU0/I;->P:F

    iget v3, p1, LU0/I;->P:F

    cmpg-float v2, v2, v3

    if-nez v2, :cond_8

    iget v2, p0, LU0/I;->Q:I

    iget v3, p1, LU0/I;->Q:I

    invoke-static {v2, v3}, LO0/q;->s(II)Z

    move-result v2

    if-nez v2, :cond_5

    return v1

    :cond_5
    iget v2, p0, LU0/I;->R:I

    iget v3, p1, LU0/I;->R:I

    invoke-static {v2, v3}, LO0/q;->t(II)Z

    move-result v2

    if-nez v2, :cond_6

    return v1

    :cond_6
    iget v2, p0, LU0/I;->S:F

    iget v3, p1, LU0/I;->S:F

    cmpg-float v2, v2, v3

    if-nez v2, :cond_8

    iget v2, p0, LU0/I;->T:F

    iget v3, p1, LU0/I;->T:F

    cmpg-float v2, v2, v3

    if-nez v2, :cond_8

    iget v2, p0, LU0/I;->U:F

    iget v3, p1, LU0/I;->U:F

    cmpg-float v2, v2, v3

    if-nez v2, :cond_8

    iget v2, p0, LU0/I;->V:F

    iget v3, p1, LU0/I;->V:F

    cmpg-float v2, v2, v3

    if-nez v2, :cond_8

    iget v2, p0, LU0/I;->K:I

    iget v3, p1, LU0/I;->K:I

    if-ne v2, v3, :cond_8

    iget-object v2, p0, LU0/I;->J:Ljava/lang/Object;

    iget-object p1, p1, LU0/I;->J:Ljava/lang/Object;

    invoke-static {v2, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    return v1

    :cond_7
    return v0

    :cond_8
    :goto_0
    return v1
.end method

.method public final hashCode()I
    .locals 4

    iget-object v0, p0, LU0/I;->I:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x1f

    mul-int/2addr v0, v1

    iget-object v2, p0, LU0/I;->J:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v2, v0

    mul-int/2addr v2, v1

    const/4 v0, 0x0

    iget-object v3, p0, LU0/I;->L:LO0/q;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_0

    :cond_0
    move v3, v0

    :goto_0
    add-int/2addr v2, v3

    mul-int/2addr v2, v1

    iget v3, p0, LU0/I;->M:F

    invoke-static {v3, v2, v1}, LA/f;->a(FII)I

    move-result v2

    iget-object v3, p0, LU0/I;->N:LO0/q;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :cond_1
    add-int/2addr v2, v0

    mul-int/2addr v2, v1

    iget v0, p0, LU0/I;->O:F

    invoke-static {v0, v2, v1}, LA/f;->a(FII)I

    move-result v0

    iget v2, p0, LU0/I;->P:F

    invoke-static {v2, v0, v1}, LA/f;->a(FII)I

    move-result v0

    iget v2, p0, LU0/I;->Q:I

    invoke-static {v2, v0, v1}, LA/f;->b(III)I

    move-result v0

    iget v2, p0, LU0/I;->R:I

    invoke-static {v2, v0, v1}, LA/f;->b(III)I

    move-result v0

    iget v2, p0, LU0/I;->S:F

    invoke-static {v2, v0, v1}, LA/f;->a(FII)I

    move-result v0

    iget v2, p0, LU0/I;->T:F

    invoke-static {v2, v0, v1}, LA/f;->a(FII)I

    move-result v0

    iget v2, p0, LU0/I;->U:F

    invoke-static {v2, v0, v1}, LA/f;->a(FII)I

    move-result v0

    iget v2, p0, LU0/I;->V:F

    invoke-static {v2, v0, v1}, LA/f;->a(FII)I

    move-result v0

    iget v1, p0, LU0/I;->K:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method
