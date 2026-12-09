.class public final LX4/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LX4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, LX4/r;->I:I

    iput-object p2, p0, LX4/r;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;
    .locals 1

    iget p2, p0, LX4/r;->I:I

    packed-switch p2, :pswitch_data_0

    check-cast p1, Lx4/n;

    iget-object p1, p0, LX4/r;->J:Ljava/lang/Object;

    check-cast p1, Lo0/p;

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x22

    if-lt p2, v0, :cond_0

    invoke-virtual {p1}, Lo0/p;->o()Landroid/view/inputmethod/InputMethodManager;

    move-result-object p2

    iget-object p1, p1, Lo0/p;->J:Ljava/lang/Object;

    check-cast p1, Landroid/view/View;

    invoke-static {p2, p1}, LL2/i;->m(Landroid/view/inputmethod/InputMethodManager;Landroid/view/View;)V

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    iget-object p2, p0, LX4/r;->J:Ljava/lang/Object;

    check-cast p2, Lh1/A0;

    iget-object p2, p2, Lh1/A0;->I:Lv0/c0;

    invoke-virtual {p2, p1}, Lv0/c0;->i(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    iget-object p2, p0, LX4/r;->J:Ljava/lang/Object;

    check-cast p2, Lkotlin/jvm/internal/u;

    iput-object p1, p2, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    new-instance p1, LY4/a;

    invoke-direct {p1, p0}, LY4/a;-><init>(LX4/f;)V

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
