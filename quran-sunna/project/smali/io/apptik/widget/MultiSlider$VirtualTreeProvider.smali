.class Lio/apptik/widget/MultiSlider$VirtualTreeProvider;
.super Landroid/view/accessibility/AccessibilityNodeProvider;
.source "MultiSlider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/apptik/widget/MultiSlider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "VirtualTreeProvider"
.end annotation


# static fields
.field static final ACT_SET_PROGRESS:I = 0x102003d


# instance fields
.field final ACTION_SET_PROGRESS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

.field final synthetic this$0:Lio/apptik/widget/MultiSlider;


# direct methods
.method public constructor <init>(Lio/apptik/widget/MultiSlider;)V
    .locals 2

    .line 1830
    iput-object p1, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-direct {p0}, Landroid/view/accessibility/AccessibilityNodeProvider;-><init>()V

    .line 1831
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v0, 0x0

    const/16 v1, 0x15

    if-lt p1, v1, :cond_0

    .line 1832
    new-instance p1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    const v1, 0x102003d

    invoke-direct {p1, v1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    iput-object p1, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->ACTION_SET_PROGRESS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    goto :goto_0

    .line 1835
    :cond_0
    iput-object v0, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->ACTION_SET_PROGRESS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    :goto_0
    return-void
.end method


# virtual methods
.method public createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 9

    const/16 v0, 0x1000

    const/16 v1, 0x2000

    const/16 v2, 0x15

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, -0x1

    if-ne p1, v5, :cond_2

    .line 1847
    iget-object p1, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/View;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    .line 1848
    iget-object v5, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-virtual {v5, p1}, Lio/apptik/widget/MultiSlider;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 1850
    iget-object v5, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {v5}, Lio/apptik/widget/MultiSlider;->access$200(Lio/apptik/widget/MultiSlider;)Ljava/util/LinkedList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/LinkedList;->size()I

    move-result v5

    :goto_0
    if-ge v3, v5, :cond_0

    .line 1852
    iget-object v6, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-virtual {p1, v6, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1854
    :cond_0
    iget-object v3, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {v3}, Lio/apptik/widget/MultiSlider;->access$200(Lio/apptik/widget/MultiSlider;)Ljava/util/LinkedList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/LinkedList;->size()I

    move-result v3

    if-ne v3, v4, :cond_a

    .line 1855
    invoke-virtual {p1, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setScrollable(Z)V

    .line 1856
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v2, :cond_1

    .line 1857
    iget-object v0, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->ACTION_SET_PROGRESS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 1858
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_BACKWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 1859
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_FORWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    goto/16 :goto_2

    .line 1861
    :cond_1
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 1862
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    goto/16 :goto_2

    .line 1869
    :cond_2
    iget-object v5, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {v5}, Lio/apptik/widget/MultiSlider;->access$200(Lio/apptik/widget/MultiSlider;)Ljava/util/LinkedList;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/apptik/widget/MultiSlider$Thumb;

    if-nez v5, :cond_3

    const/4 p1, 0x0

    return-object p1

    .line 1875
    :cond_3
    iget-object v6, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {v6, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/View;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v6

    .line 1876
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 1877
    iget-object v7, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-virtual {v6, v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->setParent(Landroid/view/View;)V

    .line 1878
    iget-object v7, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-virtual {v6, v7, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSource(Landroid/view/View;I)V

    .line 1879
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Multi-Slider thumb no:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1881
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v2, :cond_5

    .line 1882
    iget-object p1, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->ACTION_SET_PROGRESS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v6, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 1883
    invoke-virtual {v5}, Lio/apptik/widget/MultiSlider$Thumb;->getPossibleMax()I

    move-result p1

    iget v0, v5, Lio/apptik/widget/MultiSlider$Thumb;->value:I

    if-le p1, v0, :cond_4

    .line 1884
    sget-object p1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_BACKWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v6, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 1886
    :cond_4
    invoke-virtual {v5}, Lio/apptik/widget/MultiSlider$Thumb;->getPossibleMax()I

    move-result p1

    iget v0, v5, Lio/apptik/widget/MultiSlider$Thumb;->value:I

    if-le p1, v0, :cond_7

    .line 1887
    sget-object p1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_FORWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v6, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    goto :goto_1

    .line 1891
    :cond_5
    invoke-virtual {v5}, Lio/apptik/widget/MultiSlider$Thumb;->getPossibleMin()I

    move-result p1

    iget v2, v5, Lio/apptik/widget/MultiSlider$Thumb;->value:I

    if-le p1, v2, :cond_6

    .line 1892
    invoke-virtual {v6, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 1894
    :cond_6
    invoke-virtual {v5}, Lio/apptik/widget/MultiSlider$Thumb;->getPossibleMax()I

    move-result p1

    iget v1, v5, Lio/apptik/widget/MultiSlider$Thumb;->value:I

    if-le p1, v1, :cond_7

    .line 1895
    invoke-virtual {v6, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 1900
    :cond_7
    :goto_1
    invoke-virtual {v5}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x2

    new-array p1, p1, [I

    .line 1902
    iget-object v0, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-virtual {v0, p1}, Lio/apptik/widget/MultiSlider;->getLocationOnScreen([I)V

    .line 1903
    invoke-virtual {v5}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->copyBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 1904
    iget v1, v0, Landroid/graphics/Rect;->top:I

    aget v2, p1, v4

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 1905
    iget v1, v0, Landroid/graphics/Rect;->left:I

    aget v2, p1, v3

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 1906
    iget v1, v0, Landroid/graphics/Rect;->right:I

    aget v2, p1, v3

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 1907
    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    aget p1, p1, v4

    add-int/2addr v1, p1

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    .line 1908
    invoke-virtual {v6, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V

    .line 1914
    :cond_8
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v5, Lio/apptik/widget/MultiSlider$Thumb;->tag:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v5, Lio/apptik/widget/MultiSlider$Thumb;->value:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setText(Ljava/lang/CharSequence;)V

    .line 1915
    invoke-virtual {v5}, Lio/apptik/widget/MultiSlider$Thumb;->isEnabled()Z

    move-result p1

    invoke-virtual {v6, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEnabled(Z)V

    .line 1916
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x18

    if-lt p1, v0, :cond_9

    .line 1917
    invoke-virtual {v6, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setImportantForAccessibility(Z)V

    .line 1919
    :cond_9
    invoke-virtual {v6, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setVisibleToUser(Z)V

    .line 1920
    invoke-virtual {v6, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setScrollable(Z)V

    move-object p1, v6

    :cond_a
    :goto_2
    return-object p1
.end method

.method public findAccessibilityNodeInfosByText(Ljava/lang/String;I)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;"
        }
    .end annotation

    .line 1928
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1929
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 1931
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-ne p2, v1, :cond_3

    .line 1937
    iget-object p2, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {p2}, Lio/apptik/widget/MultiSlider;->access$200(Lio/apptik/widget/MultiSlider;)Ljava/util/LinkedList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/LinkedList;->size()I

    move-result p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_4

    .line 1939
    iget-object v2, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {v2}, Lio/apptik/widget/MultiSlider;->access$200(Lio/apptik/widget/MultiSlider;)Ljava/util/LinkedList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/apptik/widget/MultiSlider$Thumb;

    .line 1940
    iget-object v2, v2, Lio/apptik/widget/MultiSlider$Thumb;->tag:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 1941
    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    if-nez v0, :cond_1

    .line 1943
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1945
    :cond_1
    invoke-virtual {p0, v1}, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1952
    :cond_3
    iget-object v1, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {v1}, Lio/apptik/widget/MultiSlider;->access$200(Lio/apptik/widget/MultiSlider;)Ljava/util/LinkedList;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/apptik/widget/MultiSlider$Thumb;

    if-eqz v1, :cond_4

    .line 1954
    iget-object v1, v1, Lio/apptik/widget/MultiSlider$Thumb;->tag:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 1955
    invoke-virtual {v1, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1956
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1957
    invoke-virtual {p0, p2}, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    if-nez v0, :cond_5

    .line 1962
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_5
    return-object v0
.end method

.method public findFocus(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 0

    .line 1969
    invoke-super {p0, p1}, Landroid/view/accessibility/AccessibilityNodeProvider;->findFocus(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    return-object p1
.end method

.method public performAction(IILandroid/os/Bundle;)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-ne p1, v1, :cond_0

    return v0

    .line 1978
    :cond_0
    iget-object v1, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {v1}, Lio/apptik/widget/MultiSlider;->access$200(Lio/apptik/widget/MultiSlider;)Ljava/util/LinkedList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    if-lt p1, v1, :cond_1

    return v0

    .line 1979
    :cond_1
    iget-object v1, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {v1}, Lio/apptik/widget/MultiSlider;->access$200(Lio/apptik/widget/MultiSlider;)Ljava/util/LinkedList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/apptik/widget/MultiSlider$Thumb;

    if-nez p1, :cond_2

    return v0

    :cond_2
    const/16 v1, 0x1000

    const/4 v2, 0x1

    if-eq p2, v1, :cond_5

    const/16 v1, 0x2000

    if-eq p2, v1, :cond_4

    const v1, 0x102003d

    if-eq p2, v1, :cond_3

    return v0

    :cond_3
    const-string p2, "value"

    .line 1992
    invoke-virtual {p3, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lio/apptik/widget/MultiSlider$Thumb;->setValue(I)Lio/apptik/widget/MultiSlider$Thumb;

    return v2

    .line 1988
    :cond_4
    iget p2, p1, Lio/apptik/widget/MultiSlider$Thumb;->value:I

    iget-object p3, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-virtual {p3}, Lio/apptik/widget/MultiSlider;->getStep()I

    move-result p3

    sub-int/2addr p2, p3

    invoke-virtual {p1, p2}, Lio/apptik/widget/MultiSlider$Thumb;->setValue(I)Lio/apptik/widget/MultiSlider$Thumb;

    return v2

    .line 1984
    :cond_5
    iget p2, p1, Lio/apptik/widget/MultiSlider$Thumb;->value:I

    iget-object p3, p0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-virtual {p3}, Lio/apptik/widget/MultiSlider;->getStep()I

    move-result p3

    add-int/2addr p2, p3

    invoke-virtual {p1, p2}, Lio/apptik/widget/MultiSlider$Thumb;->setValue(I)Lio/apptik/widget/MultiSlider$Thumb;

    return v2
.end method
