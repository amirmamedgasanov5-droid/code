.class public final LP4/e;
.super LP4/c;
.source "SourceFile"

# interfaces
.implements LP4/b;


# static fields
.field public static final L:LP4/e;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LP4/e;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1}, LP4/c;-><init>(III)V

    sput-object v0, LP4/e;->L:LP4/e;

    return-void
.end method


# virtual methods
.method public final b()Ljava/lang/Comparable;
    .locals 1

    iget v0, p0, LP4/c;->I:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public final c()Ljava/lang/Comparable;
    .locals 1

    iget v0, p0, LP4/c;->J:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public final e(I)Z
    .locals 1

    iget v0, p0, LP4/c;->I:I

    if-gt v0, p1, :cond_0

    iget v0, p0, LP4/c;->J:I

    if-gt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, LP4/e;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, LP4/e;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, LP4/e;

    invoke-virtual {v0}, LP4/e;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    check-cast p1, LP4/e;

    iget v0, p1, LP4/c;->I:I

    iget v1, p0, LP4/c;->I:I

    if-ne v1, v0, :cond_2

    iget p1, p1, LP4/c;->J:I

    iget v0, p0, LP4/c;->J:I

    if-ne v0, p1, :cond_2

    :cond_1
    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final hashCode()I
    .locals 2

    invoke-virtual {p0}, LP4/e;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    iget v0, p0, LP4/c;->I:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, LP4/c;->J:I

    add-int/2addr v0, v1

    :goto_0
    return v0
.end method

.method public final isEmpty()Z
    .locals 2

    iget v0, p0, LP4/c;->I:I

    iget v1, p0, LP4/c;->J:I

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, LP4/c;->I:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ".."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, LP4/c;->J:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
