.class public final LV/a1;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:La1/F;

.field public synthetic M:Ljava/lang/Object;

.field public N:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LV/a1;->M:Ljava/lang/Object;

    iget p1, p0, LV/a1;->N:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LV/a1;->N:I

    const/4 p1, 0x0

    invoke-static {p1, p0}, LV/x1;->a(La1/F;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
