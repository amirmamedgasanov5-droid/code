.class public final LH1/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/G;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LH1/b;->a:I

    iput-object p2, p0, LH1/b;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lv0/H;LC/b;)V
    .locals 0

    const/4 p1, 0x2

    iput p1, p0, LH1/b;->a:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p2, p0, LH1/b;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget v0, p0, LH1/b;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LH1/b;->b:Ljava/lang/Object;

    check-cast v0, Lm0/c;

    iget-object v0, v0, Lm0/c;->c:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lm0/b;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lm0/b;->close()V

    :cond_0
    return-void

    :pswitch_0
    iget-object v0, p0, LH1/b;->b:Ljava/lang/Object;

    check-cast v0, Lk0/g;

    iget-object v1, v0, Lk0/g;->e:LF0/z;

    iget-object v2, v1, LF0/z;->h:LC/e;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, LC/e;->e()V

    :cond_1
    invoke-virtual {v1}, LF0/z;->a()V

    iget-object v1, v0, Lk0/g;->h:Landroid/view/ActionMode;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/ActionMode;->finish()V

    :cond_2
    const/4 v1, 0x0

    iput-object v1, v0, Lk0/g;->h:Landroid/view/ActionMode;

    return-void

    :pswitch_1
    iget-object v0, p0, LH1/b;->b:Ljava/lang/Object;

    check-cast v0, Lh1/p0;

    iget-object v0, v0, Lh1/p0;->J:Lh1/q0;

    invoke-virtual {v0}, Lh1/q0;->invoke()Ljava/lang/Object;

    return-void

    :pswitch_2
    iget-object v0, p0, LH1/b;->b:Ljava/lang/Object;

    check-cast v0, Lq0/Z;

    invoke-virtual {v0}, Lq0/Z;->o()V

    return-void

    :pswitch_3
    iget-object v0, p0, LH1/b;->b:Ljava/lang/Object;

    check-cast v0, Lc/l;

    invoke-virtual {v0}, Lb/v;->e()V

    return-void

    :pswitch_4
    iget-object v0, p0, LH1/b;->b:Ljava/lang/Object;

    check-cast v0, Lc/e;

    invoke-virtual {v0}, Lb/v;->e()V

    return-void

    :pswitch_5
    iget-object v0, p0, LH1/b;->b:Ljava/lang/Object;

    check-cast v0, Lc/a;

    iget-object v0, v0, Lc/a;->a:Le/e;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Le/e;->b()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_4

    return-void

    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Launcher has not been initialized"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_6
    const/4 v0, 0x1

    iget-object v1, p0, LH1/b;->b:Ljava/lang/Object;

    check-cast v1, Lb0/J;

    iput-boolean v0, v1, Lb0/J;->f:Z

    return-void

    :pswitch_7
    iget-object v0, p0, LH1/b;->b:Ljava/lang/Object;

    check-cast v0, Lb0/N;

    iget-object v1, v0, Lb0/N;->c:LD/j;

    if-eqz v1, :cond_5

    const/4 v2, 0x0

    iput-boolean v2, v1, LD/j;->b:Z

    :cond_5
    const/4 v1, 0x0

    iput-object v1, v0, Lb0/N;->c:LD/j;

    return-void

    :pswitch_8
    iget-object v0, p0, LH1/b;->b:Ljava/lang/Object;

    check-cast v0, Lb0/E;

    const/4 v1, 0x0

    iput-object v1, v0, Lb0/E;->d:LD0/g;

    return-void

    :pswitch_9
    iget-object v0, p0, LH1/b;->b:Ljava/lang/Object;

    check-cast v0, LW2/d;

    iget-object v1, v0, LW2/d;->d:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LW2/c;

    if-eqz v1, :cond_6

    iget-boolean v1, v1, LW2/c;->e:Z

    if-nez v1, :cond_6

    iget-object v0, v0, LW2/d;->b:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "lost"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_6
    return-void

    :pswitch_a
    iget-object v0, p0, LH1/b;->b:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setKeepScreenOn(Z)V

    return-void

    :pswitch_b
    iget-object v0, p0, LH1/b;->b:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_7

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    :cond_7
    return-void

    :pswitch_c
    iget-object v0, p0, LH1/b;->b:Ljava/lang/Object;

    check-cast v0, Landroid/view/Window;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/high16 v2, -0x40800000    # -1.0f

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_8
    return-void

    :pswitch_d
    :try_start_0
    iget-object v0, p0, LH1/b;->b:Ljava/lang/Object;

    check-cast v0, LC/b;

    invoke-virtual {v0}, LC/b;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LK/e;

    invoke-virtual {v0}, LK/e;->c()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-static {v0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    :goto_1
    return-void

    :pswitch_e
    iget-object v0, p0, LH1/b;->b:Ljava/lang/Object;

    check-cast v0, LH1/J;

    iget-object v1, v0, Lh1/a;->K:Lh1/f1;

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Lh1/f1;->a()V

    :cond_9
    const/4 v1, 0x0

    iput-object v1, v0, Lh1/a;->K:Lh1/f1;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    invoke-static {v0, v1}, Landroidx/lifecycle/Q;->h(Landroid/view/View;Landroidx/lifecycle/u;)V

    iget-object v1, v0, LH1/J;->V:Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    return-void

    :pswitch_f
    iget-object v0, p0, LH1/b;->b:Ljava/lang/Object;

    check-cast v0, LH1/F;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    iget-object v0, v0, LH1/F;->O:LH1/C;

    iget-object v1, v0, Lh1/a;->K:Lh1/f1;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Lh1/f1;->a()V

    :cond_a
    const/4 v1, 0x0

    iput-object v1, v0, Lh1/a;->K:Lh1/f1;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
