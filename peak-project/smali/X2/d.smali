.class public final synthetic LX2/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Landroid/view/View;

.field public final synthetic K:LX2/c;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;LX2/c;I)V
    .locals 0

    iput p3, p0, LX2/d;->I:I

    iput-object p1, p0, LX2/d;->J:Landroid/view/View;

    iput-object p2, p0, LX2/d;->K:LX2/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, LX2/d;->I:I

    check-cast p1, Lv0/H;

    packed-switch v0, :pswitch_data_0

    const-string v0, "$this$DisposableEffect"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LX2/d;->J:Landroid/view/View;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setKeepScreenOn(Z)V

    new-instance v0, LX2/m;

    iget-object v1, p0, LX2/d;->K:LX2/c;

    const/4 v2, 0x2

    invoke-direct {v0, p1, v1, v2}, LX2/m;-><init>(Landroid/view/View;LX2/c;I)V

    return-object v0

    :pswitch_0
    const-string v0, "$this$DisposableEffect"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LX2/d;->J:Landroid/view/View;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setKeepScreenOn(Z)V

    new-instance v0, LX2/m;

    iget-object v1, p0, LX2/d;->K:LX2/c;

    const/4 v2, 0x1

    invoke-direct {v0, p1, v1, v2}, LX2/m;-><init>(Landroid/view/View;LX2/c;I)V

    return-object v0

    :pswitch_1
    const-string v0, "$this$DisposableEffect"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LX2/d;->J:Landroid/view/View;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setKeepScreenOn(Z)V

    new-instance v0, LX2/m;

    iget-object v1, p0, LX2/d;->K:LX2/c;

    const/4 v2, 0x0

    invoke-direct {v0, p1, v1, v2}, LX2/m;-><init>(Landroid/view/View;LX2/c;I)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
