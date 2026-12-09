.class public final Lh1/A;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lh1/B;


# direct methods
.method public synthetic constructor <init>(Lh1/B;I)V
    .locals 0

    iput p2, p0, Lh1/A;->I:I

    iput-object p1, p0, Lh1/A;->J:Lh1/B;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget v0, p0, Lh1/A;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lh1/H0;

    iget-object v0, p0, Lh1/A;->J:Lh1/B;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p1, Lh1/H0;->J:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lh1/B;->d:Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object v1

    new-instance v2, LL0/c;

    const/4 v3, 0x7

    invoke-direct {v2, p1, v3, v0}, LL0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v0, v0, Lh1/B;->P:Lh1/A;

    invoke-virtual {v1, p1, v0, v2}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    :goto_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Landroid/view/accessibility/AccessibilityEvent;

    iget-object v0, p0, Lh1/A;->J:Lh1/B;

    iget-object v1, v0, Lh1/B;->d:Lh1/v;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    iget-object v0, v0, Lh1/B;->d:Lh1/v;

    invoke-interface {v1, v0, p1}, Landroid/view/ViewParent;->requestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
