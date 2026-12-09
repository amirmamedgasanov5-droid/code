.class public final LX2/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/G;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/view/View;

.field public final synthetic c:LX2/c;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;LX2/c;I)V
    .locals 0

    iput p3, p0, LX2/m;->a:I

    iput-object p1, p0, LX2/m;->b:Landroid/view/View;

    iput-object p2, p0, LX2/m;->c:LX2/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget v0, p0, LX2/m;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LX2/m;->b:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setKeepScreenOn(Z)V

    iget-object v0, p0, LX2/m;->c:LX2/c;

    invoke-virtual {v0}, LX2/c;->b()V

    return-void

    :pswitch_0
    iget-object v0, p0, LX2/m;->b:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setKeepScreenOn(Z)V

    iget-object v0, p0, LX2/m;->c:LX2/c;

    invoke-virtual {v0}, LX2/c;->b()V

    return-void

    :pswitch_1
    iget-object v0, p0, LX2/m;->b:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setKeepScreenOn(Z)V

    iget-object v0, p0, LX2/m;->c:LX2/c;

    invoke-virtual {v0}, LX2/c;->b()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
