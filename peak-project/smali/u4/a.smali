.class public final Lu4/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final e:Lu4/a;


# instance fields
.field public final a:F

.field public final b:F

.field public final c:F

.field public final d:Lu4/g;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lu4/a;

    const/16 v1, 0xf

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lu4/a;-><init>(Lu4/g;I)V

    sput-object v0, Lu4/a;->e:Lu4/a;

    new-instance v0, Lu4/a;

    sget-object v1, Lu4/g;->a:Lu4/d;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lu4/d;->c:Lu4/c;

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lu4/a;-><init>(Lu4/g;I)V

    new-instance v0, Lu4/a;

    sget-object v1, Lu4/d;->d:Lu4/f;

    invoke-direct {v0, v1, v2}, Lu4/a;-><init>(Lu4/g;I)V

    return-void
.end method

.method public constructor <init>(Lu4/g;I)V
    .locals 0

    and-int/lit8 p2, p2, 0x8

    if-eqz p2, :cond_0

    sget-object p1, Lu4/g;->a:Lu4/d;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lu4/d;->b:Lu4/e;

    :cond_0
    const-string p2, "style"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 p2, 0x3f000000    # 0.5f

    iput p2, p0, Lu4/a;->a:F

    const/high16 p2, 0x3e800000    # 0.25f

    iput p2, p0, Lu4/a;->b:F

    const/high16 p2, 0x3f800000    # 1.0f

    iput p2, p0, Lu4/a;->c:F

    iput-object p1, p0, Lu4/a;->d:Lu4/g;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lu4/a;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lu4/a;

    iget v1, p1, Lu4/a;->a:F

    iget v3, p0, Lu4/a;->a:F

    invoke-static {v3, v1}, LD1/f;->a(FF)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lu4/a;->b:F

    iget v3, p1, Lu4/a;->b:F

    invoke-static {v1, v3}, LD1/f;->a(FF)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lu4/a;->c:F

    iget v3, p1, Lu4/a;->c:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lu4/a;->d:Lu4/g;

    iget-object p1, p1, Lu4/a;->d:Lu4/g;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final hashCode()I
    .locals 3

    iget v0, p0, Lu4/a;->a:F

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    const/16 v1, 0x1f

    mul-int/2addr v0, v1

    iget v2, p0, Lu4/a;->b:F

    invoke-static {v2, v0, v1}, LA/f;->a(FII)I

    move-result v0

    iget v2, p0, Lu4/a;->c:F

    invoke-static {v2, v0, v1}, LA/f;->a(FII)I

    move-result v0

    iget-object v1, p0, Lu4/a;->d:Lu4/g;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lu4/a;->a:F

    invoke-static {v0}, LD1/f;->b(F)Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lu4/a;->b:F

    invoke-static {v1}, LD1/f;->b(F)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Highlight(width="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", blurRadius="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", alpha="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lu4/a;->c:F

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", style="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lu4/a;->d:Lu4/g;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
