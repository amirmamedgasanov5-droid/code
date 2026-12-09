.class public final synthetic LX2/Q0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:LR/c;

.field public final synthetic J:F

.field public final synthetic K:F

.field public final synthetic L:LU4/w;


# direct methods
.method public synthetic constructor <init>(LR/c;FFLU4/w;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/Q0;->I:LR/c;

    iput p2, p0, LX2/Q0;->J:F

    iput p3, p0, LX2/Q0;->K:F

    iput-object p4, p0, LX2/Q0;->L:LU4/w;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, LX2/Q0;->I:LR/c;

    invoke-virtual {v0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    add-float/2addr v1, p1

    iget p1, p0, LX2/Q0;->J:F

    neg-float p1, p1

    const v2, 0x3faccccd    # 1.35f

    mul-float/2addr p1, v2

    iget v2, p0, LX2/Q0;->K:F

    invoke-static {v1, p1, v2}, LO3/y3;->d(FFF)F

    move-result p1

    sget-object v1, LU4/x;->L:LU4/x;

    new-instance v2, LX2/e1;

    const/4 v3, 0x0

    invoke-direct {v2, v0, p1, v3}, LX2/e1;-><init>(LR/c;FLB4/d;)V

    const/4 p1, 0x1

    iget-object v0, p0, LX2/Q0;->L:LU4/w;

    invoke-static {v0, v3, v1, v2, p1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
