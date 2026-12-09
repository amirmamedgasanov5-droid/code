.class public final Lq0/C;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:La1/F;

.field public M:Lf0/d0;

.field public N:La1/r;

.field public synthetic O:Ljava/lang/Object;

.field public P:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lq0/C;->O:Ljava/lang/Object;

    iget p1, p0, Lq0/C;->P:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lq0/C;->P:I

    const/4 p1, 0x0

    invoke-static {p1, p1, p1, p0}, LP3/m0;->c(La1/F;Lf0/d0;La1/j;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
