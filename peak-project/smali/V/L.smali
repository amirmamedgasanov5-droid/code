.class public final synthetic LV/L;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LV/T;


# direct methods
.method public synthetic constructor <init>(LV/T;I)V
    .locals 0

    iput p2, p0, LV/L;->I:I

    iput-object p1, p0, LV/L;->J:LV/T;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    iget v0, p0, LV/L;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LV/L;->J:LV/T;

    invoke-virtual {v0}, LV/T;->u1()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_0
    iget-object v0, p0, LV/L;->J:LV/T;

    iget-object v0, v0, LV/T;->c0:LW4/c;

    if-eqz v0, :cond_0

    sget-object v1, LV/s;->a:LV/s;

    invoke-interface {v0, v1}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
