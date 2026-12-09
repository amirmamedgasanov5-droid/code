.class public final synthetic LE0/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;

.field public final synthetic N:Ljava/lang/Object;

.field public final synthetic O:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LU4/w;Lv0/Y;LV2/T0;Landroid/content/Context;Ljava/lang/String;Lv0/Y;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LE0/b;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LE0/b;->K:Ljava/lang/Object;

    iput-object p2, p0, LE0/b;->L:Ljava/lang/Object;

    iput-object p3, p0, LE0/b;->M:Ljava/lang/Object;

    iput-object p4, p0, LE0/b;->N:Ljava/lang/Object;

    iput-object p5, p0, LE0/b;->J:Ljava/lang/Object;

    iput-object p6, p0, LE0/b;->O:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 2
    iput p7, p0, LE0/b;->I:I

    iput-object p1, p0, LE0/b;->K:Ljava/lang/Object;

    iput-object p2, p0, LE0/b;->L:Ljava/lang/Object;

    iput-object p3, p0, LE0/b;->M:Ljava/lang/Object;

    iput-object p4, p0, LE0/b;->J:Ljava/lang/Object;

    iput-object p5, p0, LE0/b;->N:Ljava/lang/Object;

    iput-object p6, p0, LE0/b;->O:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 8

    iget v0, p0, LE0/b;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LE0/b;->M:Ljava/lang/Object;

    check-cast v0, Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, LE0/b;->K:Ljava/lang/Object;

    check-cast v0, LX2/Q;

    invoke-virtual {v0}, LX2/Q;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, LX2/Q;->a()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, LE0/b;->J:Ljava/lang/Object;

    check-cast v0, Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LE0/b;->L:Ljava/lang/Object;

    check-cast v0, LY2/l;

    iget-object v0, v0, LY2/l;->b:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "tutorial_done"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    :cond_2
    iget-object v0, p0, LE0/b;->N:Ljava/lang/Object;

    check-cast v0, Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    iget-object v1, p0, LE0/b;->O:Ljava/lang/Object;

    check-cast v1, Lv0/Y;

    invoke-static {v1, v0}, LX2/r1;->j(Lv0/Y;Z)V

    :goto_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-object v0, p0, LE0/b;->L:Ljava/lang/Object;

    check-cast v0, Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget-object v1, p0, LE0/b;->M:Ljava/lang/Object;

    check-cast v1, LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    iget-object v0, p0, LE0/b;->K:Ljava/lang/Object;

    check-cast v0, LL2/j;

    invoke-virtual {v0}, LL2/j;->f()V

    new-instance v0, LV2/q1;

    iget-object v1, p0, LE0/b;->N:Ljava/lang/Object;

    check-cast v1, LR/c;

    iget-object v2, p0, LE0/b;->O:Ljava/lang/Object;

    check-cast v2, LK4/a;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, LV2/q1;-><init>(LR/c;LK4/a;LB4/d;)V

    iget-object v1, p0, LE0/b;->J:Ljava/lang/Object;

    check-cast v1, LU4/w;

    const/4 v2, 0x3

    invoke-static {v1, v3, v3, v0, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    new-instance v0, LV2/I0;

    iget-object v1, p0, LE0/b;->M:Ljava/lang/Object;

    move-object v3, v1

    check-cast v3, LV2/T0;

    iget-object v1, p0, LE0/b;->J:Ljava/lang/Object;

    move-object v5, v1

    check-cast v5, Ljava/lang/String;

    iget-object v1, p0, LE0/b;->O:Ljava/lang/Object;

    move-object v6, v1

    check-cast v6, Lv0/Y;

    iget-object v1, p0, LE0/b;->L:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Lv0/Y;

    iget-object v1, p0, LE0/b;->N:Ljava/lang/Object;

    move-object v4, v1

    check-cast v4, Landroid/content/Context;

    const/4 v7, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, LV2/I0;-><init>(Lv0/Y;LV2/T0;Landroid/content/Context;Ljava/lang/String;Lv0/Y;LB4/d;)V

    const/4 v1, 0x3

    iget-object v2, p0, LE0/b;->K:Ljava/lang/Object;

    check-cast v2, LU4/w;

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v0, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_2
    iget-object v0, p0, LE0/b;->K:Ljava/lang/Object;

    check-cast v0, LE0/c;

    iget-object v1, v0, LE0/c;->J:LE0/k;

    iget-object v2, p0, LE0/b;->M:Ljava/lang/Object;

    check-cast v2, LE0/k;

    const/4 v3, 0x1

    if-eq v1, v2, :cond_5

    iput-object v2, v0, LE0/c;->J:LE0/k;

    move v1, v3

    goto :goto_1

    :cond_5
    const/4 v1, 0x0

    :goto_1
    iget-object v2, v0, LE0/c;->K:Ljava/lang/String;

    iget-object v4, p0, LE0/b;->J:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    iput-object v4, v0, LE0/c;->K:Ljava/lang/String;

    goto :goto_2

    :cond_6
    move v3, v1

    :goto_2
    iget-object v1, p0, LE0/b;->L:Ljava/lang/Object;

    check-cast v1, LE0/o;

    iput-object v1, v0, LE0/c;->I:LE0/o;

    iget-object v1, p0, LE0/b;->N:Ljava/lang/Object;

    iput-object v1, v0, LE0/c;->L:Ljava/lang/Object;

    iget-object v1, p0, LE0/b;->O:Ljava/lang/Object;

    check-cast v1, [Ljava/lang/Object;

    iput-object v1, v0, LE0/c;->M:[Ljava/lang/Object;

    iget-object v1, v0, LE0/c;->N:LE0/j;

    if-eqz v1, :cond_7

    if-eqz v3, :cond_7

    check-cast v1, LB/d;

    invoke-virtual {v1}, LB/d;->H()V

    const/4 v1, 0x0

    iput-object v1, v0, LE0/c;->N:LE0/j;

    invoke-virtual {v0}, LE0/c;->c()V

    :cond_7
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
