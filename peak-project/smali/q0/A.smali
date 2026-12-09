.class public final Lq0/A;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:La1/F;

.field public M:LT3/h;

.field public N:Lkotlin/jvm/internal/q;

.field public synthetic O:Ljava/lang/Object;

.field public P:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lq0/A;->O:Ljava/lang/Object;

    iget p1, p0, Lq0/A;->P:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lq0/A;->P:I

    const/4 p1, 0x0

    invoke-static {p1, p1, p1, p1, p0}, LP3/m0;->b(La1/F;LT3/h;LF0/A;La1/j;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
