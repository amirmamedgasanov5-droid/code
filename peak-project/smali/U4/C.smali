.class public final LU4/C;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public synthetic L:Ljava/lang/Object;

.field public M:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LU4/C;->L:Ljava/lang/Object;

    iget p1, p0, LU4/C;->M:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LU4/C;->M:I

    invoke-static {p0}, LU4/y;->b(LD4/c;)V

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method
