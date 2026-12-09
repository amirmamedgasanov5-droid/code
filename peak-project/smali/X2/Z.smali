.class public final synthetic LX2/Z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:F

.field public final synthetic K:F


# direct methods
.method public synthetic constructor <init>(FFI)V
    .locals 0

    iput p3, p0, LX2/Z;->I:I

    iput p1, p0, LX2/Z;->J:F

    iput p2, p0, LX2/Z;->K:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, LX2/Z;->I:I

    check-cast p1, LO0/B;

    packed-switch v0, :pswitch_data_0

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, LX2/Z;->J:F

    invoke-interface {p1, v0}, LO0/B;->f(F)V

    const v0, 0x3e0f5c29    # 0.14f

    iget v1, p0, LX2/Z;->K:F

    mul-float/2addr v1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    invoke-interface {p1, v0}, LO0/B;->s(F)V

    invoke-interface {p1, v0}, LO0/B;->h(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, LX2/Z;->J:F

    neg-float v1, v0

    iget v2, p0, LX2/Z;->K:F

    mul-float/2addr v1, v2

    invoke-interface {p1, v1}, LO0/B;->n(F)V

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3fb33333    # 1.4f

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v0, v1, v0

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, LO3/y3;->d(FFF)F

    move-result v0

    invoke-interface {p1, v0}, LO0/B;->f(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
