.class public final LV/Y0;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:La1/F;

.field public M:La1/k;

.field public N:Z

.field public synthetic O:Ljava/lang/Object;

.field public P:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LV/Y0;->O:Ljava/lang/Object;

    iget p1, p0, LV/Y0;->P:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LV/Y0;->P:I

    const/4 p1, 0x0

    const/4 v0, 0x0

    invoke-static {p1, v0, p1, p0}, LV/x1;->b(La1/F;ZLa1/k;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
