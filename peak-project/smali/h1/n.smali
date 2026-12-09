.class public final Lh1/n;
.super LV1/b;
.source "SourceFile"


# instance fields
.field public final synthetic d:Lh1/v;

.field public final synthetic e:Lg1/I;

.field public final synthetic f:Lh1/v;


# direct methods
.method public constructor <init>(Lh1/v;Lg1/I;Lh1/v;)V
    .locals 0

    iput-object p1, p0, Lh1/n;->d:Lh1/v;

    iput-object p2, p0, Lh1/n;->e:Lg1/I;

    iput-object p3, p0, Lh1/n;->f:Lh1/v;

    invoke-direct {p0}, LV1/b;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(Landroid/view/View;LW1/e;)V
    .locals 7

    iget-object v0, p0, LV1/b;->a:Landroid/view/View$AccessibilityDelegate;

    iget-object v1, p2, LW1/e;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v0, p1, v1}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    iget-object p1, p0, Lh1/n;->d:Lh1/v;

    iget-object v0, p1, Lh1/v;->d0:Lh1/B;

    invoke-virtual {v0}, Lh1/B;->q()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setVisibleToUser(Z)V

    :cond_0
    iget-object v2, p0, Lh1/n;->e:Lg1/I;

    invoke-virtual {v2}, Lg1/I;->u()Lg1/I;

    move-result-object v3

    :goto_0
    const/4 v4, 0x0

    if-eqz v3, :cond_2

    iget-object v5, v3, Lg1/I;->m0:Lg1/f0;

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Lg1/f0;->d(I)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Lg1/I;->u()Lg1/I;

    move-result-object v3

    goto :goto_0

    :cond_2
    move-object v3, v4

    :goto_1
    if-eqz v3, :cond_3

    iget v3, v3, Lg1/I;->J:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :cond_3
    const/4 v3, -0x1

    if-eqz v4, :cond_4

    invoke-virtual {p1}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object v5

    invoke-virtual {v5}, Lo1/q;->a()Lo1/o;

    move-result-object v5

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget v5, v5, Lo1/o;->g:I

    if-ne v6, v5, :cond_5

    :cond_4
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :cond_5
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, p0, Lh1/n;->f:Lh1/v;

    iput v4, p2, LW1/e;->b:I

    invoke-virtual {v1, v5, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setParent(Landroid/view/View;I)V

    iget p2, v2, Lg1/I;->J:I

    iget-object v2, v0, Lh1/B;->E:LO/w;

    invoke-virtual {v2, p2}, LO/w;->d(I)I

    move-result v2

    if-eq v2, v3, :cond_7

    invoke-virtual {p1}, Lh1/v;->getAndroidViewsHandler$ui_release()Lh1/b0;

    move-result-object v4

    invoke-static {v4, v2}, Lh1/J;->s(Lh1/b0;I)LG1/n;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-virtual {v1, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setTraversalBefore(Landroid/view/View;)V

    goto :goto_2

    :cond_6
    invoke-virtual {v1, v5, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setTraversalBefore(Landroid/view/View;I)V

    :goto_2
    iget-object v2, v0, Lh1/B;->G:Ljava/lang/String;

    invoke-static {p1, p2, v1, v2}, Lh1/v;->a(Lh1/v;ILandroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)V

    :cond_7
    iget-object v2, v0, Lh1/B;->F:LO/w;

    invoke-virtual {v2, p2}, LO/w;->d(I)I

    move-result v2

    if-eq v2, v3, :cond_9

    invoke-virtual {p1}, Lh1/v;->getAndroidViewsHandler$ui_release()Lh1/b0;

    move-result-object v3

    invoke-static {v3, v2}, Lh1/J;->s(Lh1/b0;I)LG1/n;

    move-result-object v3

    if-eqz v3, :cond_8

    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setTraversalAfter(Landroid/view/View;)V

    goto :goto_3

    :cond_8
    invoke-virtual {v1, v5, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setTraversalAfter(Landroid/view/View;I)V

    :goto_3
    iget-object v0, v0, Lh1/B;->H:Ljava/lang/String;

    invoke-static {p1, p2, v1, v0}, Lh1/v;->a(Lh1/v;ILandroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)V

    :cond_9
    return-void
.end method
