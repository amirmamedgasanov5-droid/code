.class public final LV/w1;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:La1/F;

.field public M:La1/k;

.field public synthetic N:Ljava/lang/Object;

.field public O:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LV/w1;->N:Ljava/lang/Object;

    iget p1, p0, LV/w1;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LV/w1;->O:I

    const/4 p1, 0x0

    invoke-static {p1, p1, p0}, LV/x1;->h(La1/F;La1/k;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
