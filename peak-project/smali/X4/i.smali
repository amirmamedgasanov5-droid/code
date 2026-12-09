.class public final LX4/i;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:Ljava/lang/Throwable;

.field public synthetic M:Ljava/lang/Object;

.field public N:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LX4/i;->M:Ljava/lang/Object;

    iget p1, p0, LX4/i;->N:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LX4/i;->N:I

    const/4 p1, 0x0

    invoke-static {p1, p1, p1, p0}, LX4/F;->c(LX4/S;Lc/j;Ljava/lang/Throwable;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
