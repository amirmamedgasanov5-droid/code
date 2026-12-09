.class public final synthetic LX2/M0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(Lv0/Y;I)V
    .locals 0

    iput p2, p0, LX2/M0;->I:I

    iput-object p1, p0, LX2/M0;->J:Lv0/Y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    iget v0, p0, LX2/M0;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LX2/M0;->J:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le1/v;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "Required value was null."

    invoke-static {v0}, LX/a;->d(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :pswitch_0
    iget-object v0, p0, LX2/M0;->J:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le1/v;

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    const-string v0, "Required value was null."

    invoke-static {v0}, LX/a;->d(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :pswitch_1
    iget-object v0, p0, LX2/M0;->J:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le1/v;

    if-eqz v0, :cond_2

    return-object v0

    :cond_2
    const-string v0, "Required value was null."

    invoke-static {v0}, LX/a;->d(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :pswitch_2
    iget-object v0, p0, LX2/M0;->J:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    return-object v0

    :pswitch_3
    iget-object v0, p0, LX2/M0;->J:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La0/i;

    return-object v0

    :pswitch_4
    new-instance v0, La0/g;

    iget-object v1, p0, LX2/M0;->J:Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LK4/c;

    invoke-direct {v0, v1}, La0/g;-><init>(LK4/c;)V

    return-object v0

    :pswitch_5
    const/4 v0, 0x0

    iget-object v1, p0, LX2/M0;->J:Lv0/Y;

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_6
    const/4 v0, 0x1

    iget-object v1, p0, LX2/M0;->J:Lv0/Y;

    invoke-static {v1, v0}, LX2/r1;->j(Lv0/Y;Z)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_7
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, LX2/M0;->J:Lv0/Y;

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_8
    const/4 v0, 0x0

    iget-object v1, p0, LX2/M0;->J:Lv0/Y;

    invoke-static {v1, v0}, LX2/r1;->j(Lv0/Y;Z)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_9
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v1, p0, LX2/M0;->J:Lv0/Y;

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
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
