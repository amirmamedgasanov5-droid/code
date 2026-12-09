.class public final LN2/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/G;


# instance fields
.field public final synthetic a:Landroidx/lifecycle/u;

.field public final synthetic b:LN2/j;

.field public final synthetic c:Lkotlin/jvm/internal/q;

.field public final synthetic d:Landroid/hardware/SensorManager;

.field public final synthetic e:LN2/k;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/u;LN2/j;Lkotlin/jvm/internal/q;Landroid/hardware/SensorManager;LN2/k;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LN2/l;->a:Landroidx/lifecycle/u;

    iput-object p2, p0, LN2/l;->b:LN2/j;

    iput-object p3, p0, LN2/l;->c:Lkotlin/jvm/internal/q;

    iput-object p4, p0, LN2/l;->d:Landroid/hardware/SensorManager;

    iput-object p5, p0, LN2/l;->e:LN2/k;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget-object v0, p0, LN2/l;->a:Landroidx/lifecycle/u;

    invoke-interface {v0}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v0

    iget-object v1, p0, LN2/l;->b:LN2/j;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/w;->f(Landroidx/lifecycle/t;)V

    iget-object v0, p0, LN2/l;->c:Lkotlin/jvm/internal/q;

    iget-object v1, p0, LN2/l;->e:LN2/k;

    iget-boolean v2, v0, Lkotlin/jvm/internal/q;->I:Z

    if-eqz v2, :cond_1

    iget-object v2, p0, LN2/l;->d:Landroid/hardware/SensorManager;

    if-eqz v2, :cond_0

    invoke-virtual {v2, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, v0, Lkotlin/jvm/internal/q;->I:Z

    :cond_1
    return-void
.end method
