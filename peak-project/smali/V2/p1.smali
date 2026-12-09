.class public final synthetic LV2/p1;
.super Lkotlin/jvm/internal/i;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:LU4/w;

.field public final synthetic J:Lv0/Y;

.field public final synthetic K:Lv0/Y;

.field public final synthetic L:Lv0/Y;

.field public final synthetic M:Lv0/Y;

.field public final synthetic N:Landroid/content/Context;

.field public final synthetic O:LL2/j;

.field public final synthetic P:Lv0/Y;

.field public final synthetic Q:Lv0/Y;

.field public final synthetic R:Lv0/Y;


# direct methods
.method public constructor <init>(LU4/w;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Landroid/content/Context;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 0

    iput-object p1, p0, LV2/p1;->I:LU4/w;

    iput-object p2, p0, LV2/p1;->J:Lv0/Y;

    iput-object p3, p0, LV2/p1;->K:Lv0/Y;

    iput-object p4, p0, LV2/p1;->L:Lv0/Y;

    iput-object p5, p0, LV2/p1;->M:Lv0/Y;

    iput-object p6, p0, LV2/p1;->N:Landroid/content/Context;

    iput-object p7, p0, LV2/p1;->O:LL2/j;

    iput-object p8, p0, LV2/p1;->P:Lv0/Y;

    iput-object p9, p0, LV2/p1;->Q:Lv0/Y;

    iput-object p10, p0, LV2/p1;->R:Lv0/Y;

    const-class p3, Lkotlin/jvm/internal/j;

    const-string p4, "shoot"

    const/4 p2, 0x0

    const-string p5, "WeighInScreen$shoot(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroid/content/Context;Lapp/repeatit/core/ui/Haptics;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V"

    const/4 p6, 0x0

    move-object p1, p0

    invoke-direct/range {p1 .. p6}, Lkotlin/jvm/internal/i;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 12

    iget-object v0, p0, LV2/p1;->J:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lx/y;

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, LV2/P;->J:LV2/P;

    iget-object v8, p0, LV2/p1;->K:Lv0/Y;

    invoke-interface {v8, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LV2/p1;->L:Lv0/Y;

    const/4 v11, 0x0

    invoke-interface {v0, v11}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v5, p0, LV2/p1;->M:Lv0/Y;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v5, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    new-instance v0, LV2/r1;

    iget-object v6, p0, LV2/p1;->P:Lv0/Y;

    const/4 v10, 0x0

    iget-object v2, p0, LV2/p1;->N:Landroid/content/Context;

    iget-object v4, p0, LV2/p1;->O:LL2/j;

    iget-object v7, p0, LV2/p1;->Q:Lv0/Y;

    iget-object v9, p0, LV2/p1;->R:Lv0/Y;

    move-object v1, v0

    invoke-direct/range {v1 .. v10}, LV2/r1;-><init>(Landroid/content/Context;Lx/y;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    iget-object v1, p0, LV2/p1;->I:LU4/w;

    const/4 v2, 0x3

    invoke-static {v1, v11, v11, v0, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :goto_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
