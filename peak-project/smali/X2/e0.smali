.class public final synthetic LX2/e0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Z

.field public final synthetic J:F

.field public final synthetic K:F

.field public final synthetic L:LU4/w;

.field public final synthetic M:LR/c;

.field public final synthetic N:Lv0/Y;

.field public final synthetic O:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(ZFFLU4/w;LR/c;Lv0/Y;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LX2/e0;->I:Z

    iput p2, p0, LX2/e0;->J:F

    iput p3, p0, LX2/e0;->K:F

    iput-object p4, p0, LX2/e0;->L:LU4/w;

    iput-object p5, p0, LX2/e0;->M:LR/c;

    iput-object p6, p0, LX2/e0;->N:Lv0/Y;

    iput-object p7, p0, LX2/e0;->O:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    check-cast p1, Ljava/lang/String;

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, LS4/p;->d(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-boolean v0, p0, LX2/e0;->I:Z

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    if-eqz v0, :cond_0

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p1, v0

    invoke-static {p1}, LM4/a;->f(F)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v0

    goto :goto_0

    :cond_0
    invoke-static {p1}, LM4/a;->f(F)I

    move-result p1

    int-to-float p1, p1

    :goto_0
    iget v0, p0, LX2/e0;->J:F

    iget v1, p0, LX2/e0;->K:F

    invoke-static {p1, v0, v1}, LO3/y3;->d(FFF)F

    move-result p1

    new-instance v0, LX2/h0;

    iget-object v1, p0, LX2/e0;->M:LR/c;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p1, v2}, LX2/h0;-><init>(LR/c;FLB4/d;)V

    const/4 v1, 0x3

    iget-object v3, p0, LX2/e0;->L:LU4/w;

    invoke-static {v3, v2, v2, v0, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    const/high16 v0, 0x3f800000    # 1.0f

    div-float v0, p1, v0

    invoke-static {v0}, LM4/a;->f(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, LX2/e0;->N:Lv0/Y;

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LX2/e0;->O:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LK4/c;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
