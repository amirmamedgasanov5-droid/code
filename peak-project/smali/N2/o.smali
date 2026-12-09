.class public final synthetic LN2/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;I)V
    .locals 0

    iput p2, p0, LN2/o;->I:I

    iput-object p1, p0, LN2/o;->J:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 6

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget-object v1, p0, LN2/o;->J:Landroid/content/Context;

    iget v2, p0, LN2/o;->I:I

    packed-switch v2, :pswitch_data_0

    new-instance v2, Landroid/content/Intent;

    const-string v3, "peak"

    invoke-static {v3}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "mailto:amirmamedgasanov5@gmail.com?subject="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const-string v4, "android.intent.action.SENDTO"

    invoke-direct {v2, v4, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v3, 0x10000000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-object v0

    :pswitch_0
    sget-object v2, LJ2/e;->a:LJ2/e;

    const/4 v2, 0x1

    invoke-static {v1, v2}, LJ2/e;->e(Landroid/content/Context;Z)V

    return-object v0

    :pswitch_1
    sget-object v2, LJ2/e;->a:LJ2/e;

    const/4 v2, 0x0

    invoke-static {v1, v2}, LJ2/e;->e(Landroid/content/Context;Z)V

    return-object v0

    :pswitch_2
    sget-object v2, LK2/c;->a:Lv0/g0;

    const-string v2, "az"

    invoke-static {v1, v2}, LK2/c;->b(Landroid/content/Context;Ljava/lang/String;)V

    return-object v0

    :pswitch_3
    sget-object v2, LK2/c;->a:Lv0/g0;

    const-string v2, "ru"

    invoke-static {v1, v2}, LK2/c;->b(Landroid/content/Context;Ljava/lang/String;)V

    return-object v0

    :pswitch_4
    sget-object v2, LK2/c;->a:Lv0/g0;

    const-string v2, "en"

    invoke-static {v1, v2}, LK2/c;->b(Landroid/content/Context;Ljava/lang/String;)V

    return-object v0

    :pswitch_5
    sget-object v2, LN2/n;->a:Lv0/c0;

    invoke-static {v1}, LN2/n;->g(Landroid/content/Context;)V

    return-object v0

    :pswitch_6
    sget-object v2, LN2/n;->a:Lv0/c0;

    const-string v2, "context"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, LN2/n;->a:Lv0/c0;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v2, v3}, Lv0/c0;->i(F)V

    sget-object v2, LN2/n;->b:Lv0/c0;

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-virtual {v2, v3}, Lv0/c0;->i(F)V

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v3, LN2/n;->c:Lv0/g0;

    invoke-virtual {v3, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object v3, LN2/n;->d:Lv0/g0;

    invoke-virtual {v3, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object v3, LN2/n;->e:Lv0/c0;

    const v4, 0x3d23d70a    # 0.04f

    invoke-virtual {v3, v4}, Lv0/c0;->i(F)V

    sget-object v3, LN2/n;->f:Lv0/c0;

    const v4, 0x3ec28f5c    # 0.38f

    invoke-virtual {v3, v4}, Lv0/c0;->i(F)V

    sget-object v3, LN2/n;->g:Lv0/c0;

    const/high16 v4, 0x41100000    # 9.0f

    invoke-virtual {v3, v4}, Lv0/c0;->i(F)V

    sget-object v3, LN2/n;->h:Lv0/c0;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v3, v4}, Lv0/c0;->i(F)V

    sget-object v3, LN2/n;->i:Lv0/c0;

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-virtual {v3, v4}, Lv0/c0;->i(F)V

    sget-object v3, LN2/n;->j:Lv0/c0;

    const v4, 0x3e4ccccd    # 0.2f

    invoke-virtual {v3, v4}, Lv0/c0;->i(F)V

    sget-object v3, LN2/n;->k:Lv0/g0;

    invoke-virtual {v3, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-static {v1}, LN2/n;->g(Landroid/content/Context;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
