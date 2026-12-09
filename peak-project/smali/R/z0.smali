.class public final synthetic LR/z0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LR/x0;


# direct methods
.method public synthetic constructor <init>(LR/x0;I)V
    .locals 0

    iput p2, p0, LR/z0;->I:I

    iput-object p1, p0, LR/z0;->J:LR/x0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LR/z0;->I:I

    check-cast p1, Lv0/H;

    packed-switch v0, :pswitch_data_0

    new-instance p1, LR/B0;

    iget-object v0, p0, LR/z0;->J:LR/x0;

    const/4 v1, 0x1

    invoke-direct {p1, v0, v1}, LR/B0;-><init>(LR/x0;I)V

    return-object p1

    :pswitch_0
    new-instance p1, LR/B0;

    iget-object v0, p0, LR/z0;->J:LR/x0;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, LR/B0;-><init>(LR/x0;I)V

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
