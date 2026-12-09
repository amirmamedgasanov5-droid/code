.class public final Lh1/t;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lh1/v;


# direct methods
.method public synthetic constructor <init>(Lh1/v;I)V
    .locals 0

    iput p2, p0, Lh1/t;->I:I

    iput-object p1, p0, Lh1/t;->J:Lh1/v;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lh1/t;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lh1/t;->J:Lh1/v;

    invoke-static {v0}, Lh1/v;->d(Lh1/v;)Lh1/m;

    move-result-object v0

    return-object v0

    :pswitch_0
    iget-object v0, p0, Lh1/t;->J:Lh1/v;

    iget-object v1, v0, Lh1/v;->a1:Landroid/view/MotionEvent;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x7

    if-eq v1, v2, :cond_0

    const/16 v2, 0x9

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lh1/v;->b1:J

    iget-object v1, v0, Lh1/v;->g1:LB/c;

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
