.class public final Lv0/O0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LX4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lv0/n0;


# direct methods
.method public synthetic constructor <init>(Lv0/n0;I)V
    .locals 0

    iput p2, p0, Lv0/O0;->I:I

    iput-object p1, p0, Lv0/O0;->J:Lv0/n0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;
    .locals 0

    iget p2, p0, Lv0/O0;->I:I

    packed-switch p2, :pswitch_data_0

    iget-object p2, p0, Lv0/O0;->J:Lv0/n0;

    invoke-virtual {p2, p1}, Lv0/n0;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    iget-object p2, p0, Lv0/O0;->J:Lv0/n0;

    invoke-virtual {p2, p1}, Lv0/n0;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
