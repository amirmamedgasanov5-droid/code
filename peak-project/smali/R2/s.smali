.class public final synthetic LR2/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lv0/Y;

.field public final synthetic K:Landroid/content/Context;

.field public final synthetic L:LJ2/g;

.field public final synthetic M:Lv0/Y;

.field public final synthetic N:Lv0/Y;

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:Ljava/lang/Object;

.field public final synthetic Q:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LJ2/g;LU4/w;Landroid/content/Context;Ljava/lang/String;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LR2/s;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, LR2/s;->P:Ljava/lang/Object;

    iput-object p5, p0, LR2/s;->J:Lv0/Y;

    iput-object p3, p0, LR2/s;->K:Landroid/content/Context;

    iput-object p4, p0, LR2/s;->Q:Ljava/lang/Object;

    iput-object p1, p0, LR2/s;->L:LJ2/g;

    iput-object p6, p0, LR2/s;->M:Lv0/Y;

    iput-object p7, p0, LR2/s;->N:Lv0/Y;

    iput-object p8, p0, LR2/s;->O:Lv0/Y;

    return-void
.end method

.method public synthetic constructor <init>(LJ2/g;Landroid/content/Context;LK4/a;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, LR2/s;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR2/s;->L:LJ2/g;

    iput-object p2, p0, LR2/s;->K:Landroid/content/Context;

    iput-object p3, p0, LR2/s;->P:Ljava/lang/Object;

    iput-object p4, p0, LR2/s;->J:Lv0/Y;

    iput-object p5, p0, LR2/s;->M:Lv0/Y;

    iput-object p6, p0, LR2/s;->N:Lv0/Y;

    iput-object p7, p0, LR2/s;->O:Lv0/Y;

    iput-object p8, p0, LR2/s;->Q:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 13

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget-object v1, p0, LR2/s;->P:Ljava/lang/Object;

    iget-object v2, p0, LR2/s;->Q:Ljava/lang/Object;

    iget v3, p0, LR2/s;->I:I

    packed-switch v3, :pswitch_data_0

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v9, p0, LR2/s;->J:Lv0/Y;

    invoke-interface {v9, v3}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    new-instance v3, LV2/P0;

    move-object v6, v2

    check-cast v6, Ljava/lang/String;

    iget-object v10, p0, LR2/s;->N:Lv0/Y;

    iget-object v11, p0, LR2/s;->O:Lv0/Y;

    iget-object v5, p0, LR2/s;->K:Landroid/content/Context;

    iget-object v7, p0, LR2/s;->L:LJ2/g;

    iget-object v8, p0, LR2/s;->M:Lv0/Y;

    const/4 v12, 0x0

    move-object v4, v3

    invoke-direct/range {v4 .. v12}, LV2/P0;-><init>(Landroid/content/Context;Ljava/lang/String;LJ2/g;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    const/4 v2, 0x3

    check-cast v1, LU4/w;

    const/4 v4, 0x0

    invoke-static {v1, v4, v4, v3, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    return-object v0

    :pswitch_0
    iget-object v3, p0, LR2/s;->J:Lv0/Y;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, LR2/s;->M:Lv0/Y;

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, LR2/s;->N:Lv0/Y;

    invoke-interface {v5}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iget-object v6, p0, LR2/s;->O:Lv0/Y;

    invoke-interface {v6}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    check-cast v2, Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iget-object v7, p0, LR2/s;->L:LJ2/g;

    iget-object v7, v7, LJ2/g;->b:Landroid/content/SharedPreferences;

    const-string v8, "prefs"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    const-string v8, "profileDirty"

    invoke-interface {v7, v8}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v8, "registered"

    const/4 v9, 0x1

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v8, "email"

    invoke-interface {v7, v8, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "name"

    invoke-interface {v7, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "username"

    invoke-interface {v7, v3, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "age"

    invoke-interface {v7, v3, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v3, "workoutsPerWeek"

    invoke-interface {v7, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object v2, LJ2/a;->a:LJ2/a;

    iget-object v2, p0, LR2/s;->K:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getApplicationContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, LJ2/a;->j(Landroid/content/Context;)V

    check-cast v1, LK4/a;

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
