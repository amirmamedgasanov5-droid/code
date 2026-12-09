.class public final Lh1/V0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# instance fields
.field public final synthetic I:Landroid/view/View;

.field public final synthetic J:Lv0/v0;


# direct methods
.method public constructor <init>(Landroid/view/View;Lv0/v0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh1/V0;->I:Landroid/view/View;

    iput-object p2, p0, Lh1/V0;->J:Lv0/v0;

    return-void
.end method


# virtual methods
.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, Lh1/V0;->I:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object p1, p0, Lh1/V0;->J:Lv0/v0;

    invoke-virtual {p1}, Lv0/v0;->v()V

    return-void
.end method
