.class public final synthetic LX2/E0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/e;

.field public final synthetic K:LY2/h;


# direct methods
.method public synthetic constructor <init>(LK4/e;LY2/h;I)V
    .locals 0

    iput p3, p0, LX2/E0;->I:I

    iput-object p1, p0, LX2/E0;->J:LK4/e;

    iput-object p2, p0, LX2/E0;->K:LY2/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget-object v1, p0, LX2/E0;->J:LK4/e;

    iget-object v2, p0, LX2/E0;->K:LY2/h;

    iget v3, p0, LX2/E0;->I:I

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    packed-switch v3, :pswitch_data_0

    sget-object v3, LJ2/e;->a:LJ2/e;

    invoke-static {p1}, LJ2/e;->g(F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iget v2, v2, LY2/h;->c:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, p1, v2}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :pswitch_0
    iget v2, v2, LY2/h;->b:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    float-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, v2, p1}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
