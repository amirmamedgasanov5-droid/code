.class public final synthetic LR2/o;
.super Lkotlin/jvm/internal/i;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LM0/j;

.field public final synthetic K:Z

.field public final synthetic L:LK4/a;

.field public final synthetic M:Lv0/Y;

.field public final synthetic N:Lv0/d0;


# direct methods
.method public constructor <init>(LM0/j;ZLK4/a;Lv0/Y;Lv0/d0;I)V
    .locals 6

    iput p6, p0, LR2/o;->I:I

    packed-switch p6, :pswitch_data_0

    iput-object p1, p0, LR2/o;->J:LM0/j;

    iput-boolean p2, p0, LR2/o;->K:Z

    iput-object p3, p0, LR2/o;->L:LK4/a;

    iput-object p4, p0, LR2/o;->M:Lv0/Y;

    iput-object p5, p0, LR2/o;->N:Lv0/d0;

    const-class p3, Lkotlin/jvm/internal/j;

    const-string p4, "submit"

    const/4 p2, 0x0

    const-string p5, "ProfileStep$lambda$0$submit(Landroidx/compose/ui/focus/FocusManager;ZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;)V"

    const/4 p6, 0x0

    move-object p1, p0

    invoke-direct/range {p1 .. p6}, Lkotlin/jvm/internal/i;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void

    :pswitch_0
    iput-object p1, p0, LR2/o;->J:LM0/j;

    iput-boolean p2, p0, LR2/o;->K:Z

    iput-object p3, p0, LR2/o;->L:LK4/a;

    iput-object p4, p0, LR2/o;->M:Lv0/Y;

    iput-object p5, p0, LR2/o;->N:Lv0/d0;

    const-class v2, Lkotlin/jvm/internal/j;

    const-string v3, "submit"

    const/4 v1, 0x0

    const-string v4, "ProfileStep$lambda$0$submit(Landroidx/compose/ui/focus/FocusManager;ZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;)V"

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


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 5

    iget v0, p0, LR2/o;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LR2/o;->M:Lv0/Y;

    iget-object v1, p0, LR2/o;->J:LM0/j;

    check-cast v1, LM0/m;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x8

    invoke-virtual {v1, v4, v2, v3}, LM0/m;->b(IZZ)Z

    iget-boolean v1, p0, LR2/o;->K:Z

    if-eqz v1, :cond_0

    iget-object v0, p0, LR2/o;->L:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    goto :goto_0

    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LR2/o;->N:Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v1

    add-int/2addr v1, v3

    invoke-virtual {v0, v1}, Lv0/d0;->i(I)V

    :goto_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-object v0, p0, LR2/o;->M:Lv0/Y;

    iget-object v1, p0, LR2/o;->J:LM0/j;

    check-cast v1, LM0/m;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x8

    invoke-virtual {v1, v4, v2, v3}, LM0/m;->b(IZZ)Z

    iget-boolean v1, p0, LR2/o;->K:Z

    if-eqz v1, :cond_1

    iget-object v0, p0, LR2/o;->L:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    goto :goto_1

    :cond_1
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LR2/o;->N:Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v1

    add-int/2addr v1, v3

    invoke-virtual {v0, v1}, Lv0/d0;->i(I)V

    :goto_1
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
