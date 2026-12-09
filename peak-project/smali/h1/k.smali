.class public final synthetic Lh1/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;


# instance fields
.field public final synthetic I:Lh1/v;


# direct methods
.method public synthetic constructor <init>(Lh1/v;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh1/k;->I:Lh1/v;

    return-void
.end method


# virtual methods
.method public final onTouchModeChanged(Z)V
    .locals 2

    iget-object v0, p0, Lh1/k;->I:Lh1/v;

    iget-object v0, v0, Lh1/v;->X0:LX0/c;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    :goto_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, LX0/a;

    invoke-direct {v1, p1}, LX0/a;-><init>(I)V

    iget-object p1, v0, LX0/c;->a:Lv0/g0;

    invoke-virtual {p1, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method
