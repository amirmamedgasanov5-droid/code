.class public final LU4/v0;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LK4/e;

.field public M:Lkotlin/jvm/internal/u;

.field public synthetic N:Ljava/lang/Object;

.field public O:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, LU4/v0;->N:Ljava/lang/Object;

    iget p1, p0, LU4/v0;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LU4/v0;->O:I

    const-wide/16 v0, 0x0

    const/4 p1, 0x0

    invoke-static {v0, v1, p1, p0}, LU4/y;->z(JLK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
