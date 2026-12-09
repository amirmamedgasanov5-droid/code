.class public final La1/w;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:La1/x;


# direct methods
.method public synthetic constructor <init>(La1/x;I)V
    .locals 0

    iput p2, p0, La1/w;->I:I

    iput-object p1, p0, La1/w;->J:La1/x;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, La1/w;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Landroid/view/MotionEvent;

    iget-object v0, p0, La1/w;->J:La1/x;

    iget-object v0, v0, La1/x;->a:LG1/g;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, LG1/g;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :cond_0
    const-string p1, "onTouchEvent"

    invoke-static {p1}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1

    :pswitch_0
    check-cast p1, Landroid/view/MotionEvent;

    iget-object v0, p0, La1/w;->J:La1/x;

    iget-object v0, v0, La1/x;->a:LG1/g;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, LG1/g;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :cond_1
    const-string p1, "onTouchEvent"

    invoke-static {p1}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
