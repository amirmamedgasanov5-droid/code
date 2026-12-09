.class public final LV2/Q0;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:Lv0/Y;

.field public synthetic M:Ljava/lang/Object;

.field public N:I


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LV2/Q0;->M:Ljava/lang/Object;

    iget p1, p0, LV2/Q0;->N:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LV2/Q0;->N:I

    const/4 p1, 0x0

    invoke-static {p1, p1, p1, p0}, LV2/S0;->f(Landroid/content/Context;Ljava/lang/String;Lv0/Y;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
