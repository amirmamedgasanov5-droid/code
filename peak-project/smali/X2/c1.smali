.class public final synthetic LX2/c1;
.super Lkotlin/jvm/internal/i;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LU4/w;Lv0/Y;LR/c;I)V
    .locals 6

    iput p4, p0, LX2/c1;->I:I

    packed-switch p4, :pswitch_data_0

    .line 1
    iput-object p1, p0, LX2/c1;->J:Ljava/lang/Object;

    iput-object p2, p0, LX2/c1;->K:Ljava/lang/Object;

    iput-object p3, p0, LX2/c1;->L:Ljava/lang/Object;

    const-class v2, Lkotlin/jvm/internal/j;

    const-string v3, "closeRow"

    const/4 v1, 0x0

    const-string v4, "SetRow$closeRow(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/animation/core/Animatable;)Z"

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/i;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void

    .line 2
    :pswitch_0
    iput-object p1, p0, LX2/c1;->J:Ljava/lang/Object;

    iput-object p2, p0, LX2/c1;->K:Ljava/lang/Object;

    iput-object p3, p0, LX2/c1;->L:Ljava/lang/Object;

    const-class v2, Lkotlin/jvm/internal/j;

    const-string v3, "closeRow"

    const/4 v1, 0x0

    const-string v4, "SetRow$closeRow(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/animation/core/Animatable;)Z"

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/i;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(Lc0/g;Lg1/j0;LL0/c;)V
    .locals 7

    const/4 v0, 0x2

    iput v0, p0, LX2/c1;->I:I

    .line 3
    iput-object p1, p0, LX2/c1;->J:Ljava/lang/Object;

    iput-object p2, p0, LX2/c1;->K:Ljava/lang/Object;

    iput-object p3, p0, LX2/c1;->L:Ljava/lang/Object;

    const-class v3, Lkotlin/jvm/internal/j;

    const-string v4, "localRect"

    const/4 v2, 0x0

    const-string v5, "bringIntoView$localRect(Landroidx/compose/foundation/relocation/BringIntoViewResponderNode;Landroidx/compose/ui/layout/LayoutCoordinates;Lkotlin/jvm/functions/Function0;)Landroidx/compose/ui/geometry/Rect;"

    const/4 v6, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lkotlin/jvm/internal/i;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget v0, p0, LX2/c1;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LX2/c1;->K:Ljava/lang/Object;

    check-cast v0, Lg1/j0;

    iget-object v1, p0, LX2/c1;->L:Ljava/lang/Object;

    check-cast v1, LL0/c;

    iget-object v2, p0, LX2/c1;->J:Ljava/lang/Object;

    check-cast v2, Lc0/g;

    invoke-static {v2, v0, v1}, Lc0/g;->k1(Lc0/g;Lg1/j0;LL0/c;)LN0/c;

    move-result-object v0

    return-object v0

    :pswitch_0
    iget-object v0, p0, LX2/c1;->K:Ljava/lang/Object;

    check-cast v0, Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    new-instance v0, LX2/d1;

    iget-object v1, p0, LX2/c1;->L:Ljava/lang/Object;

    check-cast v1, LR/c;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, LX2/d1;-><init>(LR/c;LB4/d;)V

    const/4 v1, 0x3

    iget-object v3, p0, LX2/c1;->J:Ljava/lang/Object;

    check-cast v3, LU4/w;

    invoke-static {v3, v2, v2, v0, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    const/4 v0, 0x1

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_1
    iget-object v0, p0, LX2/c1;->K:Ljava/lang/Object;

    check-cast v0, Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    new-instance v0, LX2/d1;

    iget-object v1, p0, LX2/c1;->L:Ljava/lang/Object;

    check-cast v1, LR/c;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, LX2/d1;-><init>(LR/c;LB4/d;)V

    const/4 v1, 0x3

    iget-object v3, p0, LX2/c1;->J:Ljava/lang/Object;

    check-cast v3, LU4/w;

    invoke-static {v3, v2, v2, v0, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    const/4 v0, 0x1

    :goto_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
