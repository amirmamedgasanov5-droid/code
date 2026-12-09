.class public abstract LP3/W4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lw0/L;ILjava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lw0/L;->e:[Ljava/lang/Object;

    iget v1, p0, Lw0/L;->f:I

    iget-object v2, p0, Lw0/L;->a:[Lw0/J;

    iget p0, p0, Lw0/L;->b:I

    add-int/lit8 p0, p0, -0x1

    aget-object p0, v2, p0

    iget p0, p0, Lw0/J;->b:I

    sub-int/2addr v1, p0

    add-int/2addr v1, p1

    aput-object p2, v0, v1

    return-void
.end method

.method public static final b(Lw0/L;ILjava/lang/Object;ILjava/lang/Object;)V
    .locals 3

    iget v0, p0, Lw0/L;->f:I

    iget-object v1, p0, Lw0/L;->a:[Lw0/J;

    iget v2, p0, Lw0/L;->b:I

    add-int/lit8 v2, v2, -0x1

    aget-object v1, v1, v2

    iget v1, v1, Lw0/J;->b:I

    sub-int/2addr v0, v1

    iget-object p0, p0, Lw0/L;->e:[Ljava/lang/Object;

    add-int/2addr p1, v0

    aput-object p2, p0, p1

    add-int/2addr v0, p3

    aput-object p4, p0, v0

    return-void
.end method
