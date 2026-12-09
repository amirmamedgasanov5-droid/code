.class public final synthetic LS2/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/a;

.field public final synthetic K:Lv0/d0;


# direct methods
.method public synthetic constructor <init>(LK4/a;Lv0/d0;I)V
    .locals 0

    iput p3, p0, LS2/c;->I:I

    iput-object p1, p0, LS2/c;->J:LK4/a;

    iput-object p2, p0, LS2/c;->K:Lv0/d0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget v0, p0, LS2/c;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LS2/c;->K:Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lv0/d0;->i(I)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, LS2/c;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    :goto_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-object v0, p0, LS2/c;->K:Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lv0/d0;->i(I)V

    goto :goto_1

    :cond_1
    iget-object v0, p0, LS2/c;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    :goto_1
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
