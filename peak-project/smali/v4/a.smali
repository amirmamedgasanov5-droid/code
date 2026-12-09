.class public final Lv4/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final f:Lv4/a;


# instance fields
.field public final a:F

.field public final b:J

.field public final c:J

.field public final d:F

.field public final e:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lv4/a;

    invoke-direct {v0}, Lv4/a;-><init>()V

    sput-object v0, Lv4/a;->f:Lv4/a;

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x20

    shl-long/2addr v0, v4

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    sget-wide v2, LO0/u;->b:J

    const v4, 0x3dcccccd    # 0.1f

    invoke-static {v2, v3, v4}, LO0/u;->b(JF)J

    move-result-wide v2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v4, 0x41c00000    # 24.0f

    iput v4, p0, Lv4/a;->a:F

    iput-wide v0, p0, Lv4/a;->b:J

    iput-wide v2, p0, Lv4/a;->c:J

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lv4/a;->d:F

    const/4 v0, 0x3

    iput v0, p0, Lv4/a;->e:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lv4/a;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lv4/a;

    iget v1, p1, Lv4/a;->a:F

    iget v3, p0, Lv4/a;->a:F

    invoke-static {v3, v1}, LD1/f;->a(FF)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lv4/a;->b:J

    iget-wide v5, p1, Lv4/a;->b:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_6

    iget-wide v3, p0, Lv4/a;->c:J

    iget-wide v5, p1, Lv4/a;->c:J

    invoke-static {v3, v4, v5, v6}, LO0/u;->c(JJ)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lv4/a;->d:F

    iget v3, p1, Lv4/a;->d:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lv4/a;->e:I

    iget p1, p1, Lv4/a;->e:I

    invoke-static {v1, p1}, LO0/q;->p(II)Z

    move-result p1

    if-nez p1, :cond_5

    return v2

    :cond_5
    return v0

    :cond_6
    return v2
.end method

.method public final hashCode()I
    .locals 4

    iget v0, p0, Lv4/a;->a:F

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    const/16 v1, 0x1f

    mul-int/2addr v0, v1

    iget-wide v2, p0, Lv4/a;->b:J

    invoke-static {v0, v1, v2, v3}, LA/f;->c(IIJ)I

    move-result v0

    sget v2, LO0/u;->h:I

    iget-wide v2, p0, Lv4/a;->c:J

    invoke-static {v0, v1, v2, v3}, LA/f;->c(IIJ)I

    move-result v0

    iget v2, p0, Lv4/a;->d:F

    invoke-static {v2, v0, v1}, LA/f;->a(FII)I

    move-result v0

    iget v1, p0, Lv4/a;->e:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lv4/a;->a:F

    invoke-static {v0}, LD1/f;->b(F)Ljava/lang/String;

    move-result-object v0

    iget-wide v1, p0, Lv4/a;->b:J

    invoke-static {v1, v2}, LD1/g;->a(J)Ljava/lang/String;

    move-result-object v1

    iget-wide v2, p0, Lv4/a;->c:J

    invoke-static {v2, v3}, LO0/u;->i(J)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lv4/a;->e:I

    invoke-static {v3}, LO0/q;->O(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Shadow(radius="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", offset="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", color="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", alpha="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lv4/a;->d:F

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", blendMode="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
