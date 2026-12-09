.class public Ling/galgaev/quran/view/layout/FlowLayout;
.super Landroid/view/ViewGroup;
.source "FlowLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;
    }
.end annotation


# static fields
.field public static final HORIZONTAL:I = 0x0

.field public static final VERTICAL:I = 0x1


# instance fields
.field private horizontalSpacing:I

.field private orientation:I

.field private rtl:Z

.field private verticalSpacing:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 21
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 15
    iput v0, p0, Ling/galgaev/quran/view/layout/FlowLayout;->horizontalSpacing:I

    .line 16
    iput v0, p0, Ling/galgaev/quran/view/layout/FlowLayout;->verticalSpacing:I

    .line 17
    iput v0, p0, Ling/galgaev/quran/view/layout/FlowLayout;->orientation:I

    const/4 v0, 0x1

    .line 18
    iput-boolean v0, p0, Ling/galgaev/quran/view/layout/FlowLayout;->rtl:Z

    const/4 v0, 0x0

    .line 23
    invoke-direct {p0, p1, v0}, Ling/galgaev/quran/view/layout/FlowLayout;->readStyleParameters(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 27
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 15
    iput v0, p0, Ling/galgaev/quran/view/layout/FlowLayout;->horizontalSpacing:I

    .line 16
    iput v0, p0, Ling/galgaev/quran/view/layout/FlowLayout;->verticalSpacing:I

    .line 17
    iput v0, p0, Ling/galgaev/quran/view/layout/FlowLayout;->orientation:I

    const/4 v0, 0x1

    .line 18
    iput-boolean v0, p0, Ling/galgaev/quran/view/layout/FlowLayout;->rtl:Z

    .line 29
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/view/layout/FlowLayout;->readStyleParameters(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 15
    iput p3, p0, Ling/galgaev/quran/view/layout/FlowLayout;->horizontalSpacing:I

    .line 16
    iput p3, p0, Ling/galgaev/quran/view/layout/FlowLayout;->verticalSpacing:I

    .line 17
    iput p3, p0, Ling/galgaev/quran/view/layout/FlowLayout;->orientation:I

    const/4 p3, 0x1

    .line 18
    iput-boolean p3, p0, Ling/galgaev/quran/view/layout/FlowLayout;->rtl:Z

    .line 35
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/view/layout/FlowLayout;->readStyleParameters(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private getHorizontalSpacing(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;)I
    .locals 1

    .line 186
    invoke-virtual {p1}, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->horizontalSpacingSpecified()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 187
    invoke-static {p1}, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->access$300(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;)I

    move-result p1

    goto :goto_0

    .line 189
    :cond_0
    iget p1, p0, Ling/galgaev/quran/view/layout/FlowLayout;->horizontalSpacing:I

    :goto_0
    return p1
.end method

.method private getVerticalSpacing(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;)I
    .locals 1

    .line 176
    invoke-virtual {p1}, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->verticalSpacingSpecified()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 177
    invoke-static {p1}, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->access$200(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;)I

    move-result p1

    goto :goto_0

    .line 179
    :cond_0
    iget p1, p0, Ling/galgaev/quran/view/layout/FlowLayout;->verticalSpacing:I

    :goto_0
    return p1
.end method

.method private readStyleParameters(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 225
    sget-object v0, Ling/galgaev/quran/R$styleable;->FlowLayout:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/16 p2, 0x9

    const/4 v0, 0x0

    .line 227
    :try_start_0
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/view/layout/FlowLayout;->horizontalSpacing:I

    const/16 p2, 0xe

    .line 228
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/view/layout/FlowLayout;->verticalSpacing:I

    const/16 p2, 0xc

    .line 229
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/view/layout/FlowLayout;->orientation:I

    const/16 p2, 0xd

    const/4 v0, 0x1

    .line 230
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Ling/galgaev/quran/view/layout/FlowLayout;->rtl:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 232
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :catchall_0
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 233
    throw p2
.end method

.method private realignBottom(III)V
    .locals 3

    :goto_0
    if-ge p1, p2, :cond_1

    .line 40
    invoke-virtual {p0, p1}, Ling/galgaev/quran/view/layout/FlowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 41
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_0

    goto :goto_1

    .line 45
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;

    .line 46
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    .line 47
    invoke-static {v1}, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->access$000(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;)I

    move-result v2

    sub-int v0, p3, v0

    add-int/2addr v2, v0

    invoke-static {v1, v2}, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->access$002(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;I)I

    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .locals 0

    .line 206
    instance-of p1, p1, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;

    return p1
.end method

.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 11
    invoke-virtual {p0}, Ling/galgaev/quran/view/layout/FlowLayout;->generateDefaultLayoutParams()Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method protected generateDefaultLayoutParams()Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;
    .locals 2

    .line 211
    new-instance v0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 0

    .line 11
    invoke-virtual {p0, p1}, Ling/galgaev/quran/view/layout/FlowLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .locals 0

    .line 11
    invoke-virtual {p0, p1}, Ling/galgaev/quran/view/layout/FlowLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;
    .locals 2

    .line 216
    new-instance v0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;

    invoke-virtual {p0}, Ling/galgaev/quran/view/layout/FlowLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;
    .locals 1

    .line 221
    new-instance v0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;

    invoke-direct {v0, p1}, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method protected onLayout(ZIIII)V
    .locals 3

    .line 196
    invoke-virtual {p0}, Ling/galgaev/quran/view/layout/FlowLayout;->getChildCount()I

    move-result p1

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_0

    .line 198
    invoke-virtual {p0, p2}, Ling/galgaev/quran/view/layout/FlowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    .line 199
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p4

    check-cast p4, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;

    .line 200
    invoke-static {p4}, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->access$400(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;)I

    move-result p5

    invoke-static {p4}, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->access$000(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;)I

    move-result v0

    invoke-static {p4}, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->access$400(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;)I

    move-result v1

    invoke-virtual {p3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    add-int/2addr v1, v2

    invoke-static {p4}, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->access$000(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;)I

    move-result p4

    invoke-virtual {p3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    add-int/2addr p4, v2

    invoke-virtual {p3, p5, v0, v1, p4}, Landroid/view/View;->layout(IIII)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 25

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    .line 54
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/view/layout/FlowLayout;->getPaddingRight()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/view/layout/FlowLayout;->getPaddingLeft()I

    move-result v4

    sub-int/2addr v3, v4

    .line 56
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/view/layout/FlowLayout;->getPaddingRight()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/view/layout/FlowLayout;->getPaddingLeft()I

    move-result v5

    sub-int/2addr v4, v5

    .line 58
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v5

    .line 59
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v6

    .line 64
    iget v7, v0, Ling/galgaev/quran/view/layout/FlowLayout;->orientation:I

    if-nez v7, :cond_0

    move v8, v3

    move v7, v5

    goto :goto_0

    :cond_0
    move v8, v4

    move v7, v6

    .line 82
    :goto_0
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/view/layout/FlowLayout;->getChildCount()I

    move-result v9

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    :goto_1
    if-ge v11, v9, :cond_b

    .line 85
    invoke-virtual {v0, v11}, Ling/galgaev/quran/view/layout/FlowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    .line 86
    invoke-virtual {v10}, Landroid/view/View;->getVisibility()I

    move-result v2

    move/from16 v19, v12

    const/16 v12, 0x8

    if-ne v2, v12, :cond_1

    move/from16 v21, v3

    move/from16 v22, v4

    move/from16 v12, v19

    goto/16 :goto_a

    :cond_1
    const/high16 v12, 0x40000000    # 2.0f

    if-ne v5, v12, :cond_2

    const/high16 v2, -0x80000000

    goto :goto_2

    :cond_2
    move v2, v5

    .line 91
    :goto_2
    invoke-static {v3, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    if-ne v6, v12, :cond_3

    const/high16 v12, -0x80000000

    goto :goto_3

    :cond_3
    move v12, v6

    .line 93
    :goto_3
    invoke-static {v4, v12}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v12

    .line 90
    invoke-virtual {v10, v2, v12}, Landroid/view/View;->measure(II)V

    .line 96
    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;

    .line 98
    invoke-direct {v0, v2}, Ling/galgaev/quran/view/layout/FlowLayout;->getHorizontalSpacing(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;)I

    move-result v12

    .line 99
    invoke-direct {v0, v2}, Ling/galgaev/quran/view/layout/FlowLayout;->getVerticalSpacing(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;)I

    move-result v19

    .line 101
    invoke-virtual {v10}, Landroid/view/View;->getMeasuredWidth()I

    move-result v20

    .line 102
    invoke-virtual {v10}, Landroid/view/View;->getMeasuredHeight()I

    move-result v10

    move/from16 v21, v3

    .line 109
    iget v3, v0, Ling/galgaev/quran/view/layout/FlowLayout;->orientation:I

    if-nez v3, :cond_4

    move/from16 v22, v4

    move v3, v10

    move/from16 v24, v19

    move/from16 v19, v12

    move/from16 v12, v24

    goto :goto_4

    :cond_4
    move/from16 v22, v4

    move/from16 v3, v20

    move/from16 v20, v10

    :goto_4
    add-int v4, v16, v20

    add-int v16, v4, v19

    .line 124
    invoke-static {v2}, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->access$100(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;)Z

    move-result v23

    if-nez v23, :cond_6

    if-eqz v7, :cond_5

    if-le v4, v8, :cond_5

    goto :goto_5

    :cond_5
    const/16 v23, 0x0

    goto :goto_6

    :cond_6
    :goto_5
    const/16 v23, 0x1

    :goto_6
    if-eqz v23, :cond_8

    .line 126
    iget v4, v0, Ling/galgaev/quran/view/layout/FlowLayout;->orientation:I

    if-nez v4, :cond_7

    .line 127
    invoke-direct {v0, v14, v11, v15}, Ling/galgaev/quran/view/layout/FlowLayout;->realignBottom(III)V

    move v14, v11

    :cond_7
    add-int v18, v18, v17

    add-int v17, v3, v12

    add-int v16, v20, v19

    move v15, v3

    move/from16 v4, v17

    move/from16 v17, v14

    move/from16 v14, v20

    goto :goto_7

    :cond_8
    move/from16 v24, v14

    move v14, v4

    move/from16 v4, v17

    move/from16 v17, v24

    :goto_7
    add-int/2addr v12, v3

    .line 140
    invoke-static {v4, v12}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 141
    invoke-static {v15, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 145
    iget v12, v0, Ling/galgaev/quran/view/layout/FlowLayout;->orientation:I

    if-nez v12, :cond_a

    .line 146
    iget-boolean v10, v0, Ling/galgaev/quran/view/layout/FlowLayout;->rtl:Z

    if-eqz v10, :cond_9

    .line 147
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/view/layout/FlowLayout;->getPaddingRight()I

    move-result v10

    sub-int v10, v8, v10

    sub-int/2addr v10, v14

    goto :goto_8

    .line 149
    :cond_9
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/view/layout/FlowLayout;->getPaddingLeft()I

    move-result v10

    add-int/2addr v10, v14

    sub-int v10, v10, v20

    .line 151
    :goto_8
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/view/layout/FlowLayout;->getPaddingTop()I

    move-result v12

    add-int v12, v12, v18

    goto :goto_9

    .line 153
    :cond_a
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/view/layout/FlowLayout;->getPaddingLeft()I

    move-result v12

    add-int v12, v12, v18

    .line 154
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/view/layout/FlowLayout;->getPaddingTop()I

    move-result v15

    add-int/2addr v15, v14

    sub-int v10, v15, v10

    move/from16 v24, v12

    move v12, v10

    move/from16 v10, v24

    .line 156
    :goto_9
    invoke-virtual {v2, v10, v12}, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->setPosition(II)V

    .line 158
    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int v10, v18, v3

    move v13, v2

    move v15, v3

    move v12, v10

    move/from16 v14, v17

    move/from16 v17, v4

    :goto_a
    add-int/lit8 v11, v11, 0x1

    move/from16 v2, p2

    move/from16 v3, v21

    move/from16 v4, v22

    goto/16 :goto_1

    :cond_b
    move/from16 v19, v12

    .line 162
    iget v2, v0, Ling/galgaev/quran/view/layout/FlowLayout;->orientation:I

    if-nez v2, :cond_c

    .line 163
    invoke-direct {v0, v14, v9, v15}, Ling/galgaev/quran/view/layout/FlowLayout;->realignBottom(III)V

    .line 165
    invoke-static {v13, v1}, Ling/galgaev/quran/view/layout/FlowLayout;->resolveSize(II)I

    move-result v1

    move/from16 v2, p2

    move/from16 v10, v19

    .line 166
    invoke-static {v10, v2}, Ling/galgaev/quran/view/layout/FlowLayout;->resolveSize(II)I

    move-result v2

    .line 164
    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/view/layout/FlowLayout;->setMeasuredDimension(II)V

    goto :goto_b

    :cond_c
    move/from16 v2, p2

    move/from16 v10, v19

    .line 169
    invoke-static {v10, v1}, Ling/galgaev/quran/view/layout/FlowLayout;->resolveSize(II)I

    move-result v1

    .line 170
    invoke-static {v13, v2}, Ling/galgaev/quran/view/layout/FlowLayout;->resolveSize(II)I

    move-result v2

    .line 168
    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/view/layout/FlowLayout;->setMeasuredDimension(II)V

    :goto_b
    return-void
.end method
