.class public final Lb/x;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lb/D;


# direct methods
.method public synthetic constructor <init>(Lb/D;I)V
    .locals 0

    iput p2, p0, Lb/x;->I:I

    iput-object p1, p0, Lb/x;->J:Lb/D;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lb/x;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lb/x;->J:Lb/D;

    invoke-virtual {v0}, Lb/D;->c()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-object v0, p0, Lb/x;->J:Lb/D;

    invoke-virtual {v0}, Lb/D;->b()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    iget-object v0, p0, Lb/x;->J:Lb/D;

    invoke-virtual {v0}, Lb/D;->c()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
