.class public final synthetic LZ2/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lx2/C;


# direct methods
.method public synthetic constructor <init>(Lx2/C;I)V
    .locals 0

    iput p2, p0, LZ2/b;->I:I

    iput-object p1, p0, LZ2/b;->J:Lx2/C;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget v0, p0, LZ2/b;->I:I

    packed-switch v0, :pswitch_data_0

    const-string v0, "workout"

    const/4 v1, 0x0

    iget-object v2, p0, LZ2/b;->J:Lx2/C;

    const/4 v3, 0x6

    invoke-static {v2, v0, v1, v3}, Lx2/C;->m(Lx2/C;Ljava/lang/String;Lx2/F;I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    new-instance v0, LY2/d;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, LY2/d;-><init>(I)V

    const-string v1, "home"

    iget-object v2, p0, LZ2/b;->J:Lx2/C;

    invoke-virtual {v2, v1, v0}, Lx2/C;->k(Ljava/lang/String;LK4/c;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
