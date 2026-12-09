.class public final Lh1/F0;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public synthetic L:Ljava/lang/Object;

.field public M:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lh1/F0;->L:Ljava/lang/Object;

    iget p1, p0, Lh1/F0;->M:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lh1/F0;->M:I

    const/4 p1, 0x0

    invoke-static {p1, p1, p0}, Lh1/G0;->b(Lg1/s0;Lo0/d;LD4/c;)V

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method
