.class public final LX4/t;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:Lkotlin/jvm/internal/u;

.field public M:LX4/r;

.field public synthetic N:Ljava/lang/Object;

.field public O:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LX4/t;->N:Ljava/lang/Object;

    iget p1, p0, LX4/t;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LX4/t;->O:I

    const/4 p1, 0x0

    invoke-static {p1, p0}, LX4/F;->h(LX4/l;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
