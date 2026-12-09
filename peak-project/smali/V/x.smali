.class public final LV/x;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:La1/F;

.field public M:Lkotlin/jvm/internal/t;

.field public synthetic N:Ljava/lang/Object;

.field public O:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, LV/x;->N:Ljava/lang/Object;

    iget p1, p0, LV/x;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LV/x;->O:I

    const/4 p1, 0x0

    const-wide/16 v0, 0x0

    invoke-static {p1, v0, v1, p0}, LV/K;->a(La1/F;JLD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
