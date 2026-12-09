.class public final Lw1/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lw1/g;


# instance fields
.field public final a:I

.field public final b:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lw1/t;->a:I

    iput p2, p0, Lw1/t;->b:I

    return-void
.end method


# virtual methods
.method public final a(Lw1/h;)V
    .locals 4

    iget-object v0, p1, Lw1/h;->a:Lt1/e;

    invoke-virtual {v0}, Lt1/e;->b()I

    move-result v0

    iget v1, p0, Lw1/t;->a:I

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, LO3/y3;->e(III)I

    move-result v0

    iget-object v1, p1, Lw1/h;->a:Lt1/e;

    invoke-virtual {v1}, Lt1/e;->b()I

    move-result v1

    iget v3, p0, Lw1/t;->b:I

    invoke-static {v3, v2, v1}, LO3/y3;->e(III)I

    move-result v1

    if-ge v0, v1, :cond_0

    invoke-virtual {p1, v0, v1}, Lw1/h;->f(II)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v1, v0}, Lw1/h;->f(II)V

    :goto_0
    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lw1/t;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lw1/t;

    iget v1, p1, Lw1/t;->a:I

    iget v3, p0, Lw1/t;->a:I

    if-eq v3, v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lw1/t;->b:I

    iget p1, p1, Lw1/t;->b:I

    if-eq v1, p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final hashCode()I
    .locals 2

    iget v0, p0, Lw1/t;->a:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lw1/t;->b:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SetSelectionCommand(start="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lw1/t;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", end="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lw1/t;->b:I

    const/16 v2, 0x29

    invoke-static {v0, v1, v2}, LA/f;->n(Ljava/lang/StringBuilder;IC)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
