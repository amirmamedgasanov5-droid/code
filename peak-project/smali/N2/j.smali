.class public final synthetic LN2/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/s;


# instance fields
.field public final synthetic I:Lkotlin/jvm/internal/q;

.field public final synthetic J:Landroid/hardware/SensorManager;

.field public final synthetic K:Landroid/hardware/Sensor;

.field public final synthetic L:LN2/k;

.field public final synthetic M:Landroid/hardware/Sensor;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/q;Landroid/hardware/SensorManager;Landroid/hardware/Sensor;LN2/k;Landroid/hardware/Sensor;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LN2/j;->I:Lkotlin/jvm/internal/q;

    iput-object p2, p0, LN2/j;->J:Landroid/hardware/SensorManager;

    iput-object p3, p0, LN2/j;->K:Landroid/hardware/Sensor;

    iput-object p4, p0, LN2/j;->L:LN2/k;

    iput-object p5, p0, LN2/j;->M:Landroid/hardware/Sensor;

    return-void
.end method


# virtual methods
.method public final i(Landroidx/lifecycle/u;Landroidx/lifecycle/o;)V
    .locals 4

    sget-object p1, LN2/m;->a:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    aget p1, p1, p2

    iget-object p2, p0, LN2/j;->I:Lkotlin/jvm/internal/q;

    iget-object v0, p0, LN2/j;->L:LN2/k;

    const/4 v1, 0x2

    const/4 v2, 0x1

    iget-object v3, p0, LN2/j;->J:Landroid/hardware/SensorManager;

    if-eq p1, v2, :cond_2

    if-eq p1, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean p1, p2, Lkotlin/jvm/internal/q;->I:Z

    if-eqz p1, :cond_5

    if-eqz v3, :cond_1

    invoke-virtual {v3, v0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    :cond_1
    const/4 p1, 0x0

    iput-boolean p1, p2, Lkotlin/jvm/internal/q;->I:Z

    goto :goto_0

    :cond_2
    iget-boolean p1, p2, Lkotlin/jvm/internal/q;->I:Z

    if-nez p1, :cond_5

    if-eqz v3, :cond_5

    iget-object p1, p0, LN2/j;->K:Landroid/hardware/Sensor;

    if-eqz p1, :cond_3

    invoke-virtual {v3, v0, p1, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_3
    iget-object p1, p0, LN2/j;->M:Landroid/hardware/Sensor;

    if-eqz p1, :cond_4

    const/4 v1, 0x3

    invoke-virtual {v3, v0, p1, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_4
    iput-boolean v2, p2, Lkotlin/jvm/internal/q;->I:Z

    :cond_5
    :goto_0
    return-void
.end method
