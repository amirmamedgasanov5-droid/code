.class public final Lh1/y;
.super Lh4/c;
.source "SourceFile"


# instance fields
.field public final synthetic K:Lh1/B;


# direct methods
.method public constructor <init>(Lh1/B;)V
    .locals 0

    iput-object p1, p0, Lh1/y;->K:Lh1/B;

    const/16 p1, 0xe

    invoke-direct {p0, p1}, Lh4/c;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final c(ILW1/e;Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 1

    iget-object v0, p0, Lh1/y;->K:Lh1/B;

    invoke-virtual {v0, p1, p2, p3, p4}, Lh1/B;->e(ILW1/e;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method public final e(I)LW1/e;
    .locals 36

    move/from16 v0, p1

    move-object/from16 v1, p0

    iget-object v2, v1, Lh1/y;->K:Lh1/B;

    iget-object v3, v2, Lh1/B;->d:Lh1/v;

    invoke-virtual {v3}, Lh1/v;->getViewTreeOwners()Lh1/m;

    move-result-object v4

    if-eqz v4, :cond_0

    iget-object v4, v4, Lh1/m;->a:Landroidx/lifecycle/u;

    invoke-interface {v4}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v4

    if-eqz v4, :cond_0

    iget-object v4, v4, Landroidx/lifecycle/w;->c:Landroidx/lifecycle/p;

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    sget-object v6, Landroidx/lifecycle/p;->I:Landroidx/lifecycle/p;

    iget-object v7, v2, Lh1/B;->g:Landroid/view/accessibility/AccessibilityManager;

    if-ne v4, v6, :cond_2

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-static {}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    new-instance v5, LW1/e;

    invoke-direct {v5, v3}, LW1/e;-><init>(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    :goto_1
    move v11, v0

    goto/16 :goto_55

    :cond_2
    invoke-virtual {v2}, Lh1/B;->o()LO/m;

    move-result-object v4

    invoke-virtual {v4, v0}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lo1/p;

    if-nez v4, :cond_3

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-static {}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    new-instance v5, LW1/e;

    invoke-direct {v5, v3}, LW1/e;-><init>(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    goto :goto_1

    :cond_3
    iget-object v6, v4, Lo1/p;->a:Lo1/o;

    invoke-virtual {v6}, Lo1/o;->k()Lo1/j;

    move-result-object v7

    sget-object v8, Lo1/t;->m:Lo1/w;

    iget-object v7, v7, Lo1/j;->I:LO/L;

    invoke-virtual {v7, v8}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_4

    const/4 v7, 0x0

    :cond_4
    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-virtual {v2}, Lh1/B;->r()Z

    move-result v8

    if-nez v8, :cond_5

    move v11, v0

    const/4 v5, 0x0

    goto/16 :goto_55

    :cond_5
    invoke-static {}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v8

    new-instance v9, LW1/e;

    invoke-direct {v9, v8}, LW1/e;-><init>(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x22

    if-lt v10, v11, :cond_6

    invoke-static {v8, v7}, LV1/l;->j(Landroid/view/accessibility/AccessibilityNodeInfo;Z)V

    goto :goto_2

    :cond_6
    const/16 v10, 0x40

    invoke-virtual {v9, v10, v7}, LW1/e;->f(IZ)V

    :goto_2
    const/4 v7, -0x1

    if-ne v0, v7, :cond_8

    invoke-virtual {v3}, Landroid/view/View;->getParentForAccessibility()Landroid/view/ViewParent;

    move-result-object v10

    instance-of v11, v10, Landroid/view/View;

    if-eqz v11, :cond_7

    check-cast v10, Landroid/view/View;

    goto :goto_3

    :cond_7
    const/4 v10, 0x0

    :goto_3
    iput v7, v9, LW1/e;->b:I

    invoke-virtual {v8, v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->setParent(Landroid/view/View;)V

    goto :goto_5

    :cond_8
    invoke-virtual {v6}, Lo1/o;->l()Lo1/o;

    move-result-object v10

    if-eqz v10, :cond_9

    iget v10, v10, Lo1/o;->g:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    goto :goto_4

    :cond_9
    const/4 v10, 0x0

    :goto_4
    if-eqz v10, :cond_aa

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    invoke-virtual {v3}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object v11

    invoke-virtual {v11}, Lo1/q;->a()Lo1/o;

    move-result-object v11

    iget v11, v11, Lo1/o;->g:I

    if-ne v10, v11, :cond_a

    move v10, v7

    :cond_a
    iput v10, v9, LW1/e;->b:I

    invoke-virtual {v8, v3, v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->setParent(Landroid/view/View;I)V

    :goto_5
    iput v0, v9, LW1/e;->c:I

    invoke-virtual {v8, v3, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSource(Landroid/view/View;I)V

    invoke-virtual {v2, v4}, Lh1/B;->f(Lo1/p;)Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v10, "android.view.View"

    invoke-virtual {v9, v10}, LW1/e;->g(Ljava/lang/String;)V

    sget-object v10, Lo1/t;->D:Lo1/w;

    iget-object v11, v6, Lo1/o;->d:Lo1/j;

    iget-object v12, v11, Lo1/j;->I:LO/L;

    invoke-virtual {v12, v10}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b

    const-string v10, "android.widget.EditText"

    invoke-virtual {v9, v10}, LW1/e;->g(Ljava/lang/String;)V

    :cond_b
    sget-object v10, Lo1/t;->z:Lo1/w;

    invoke-virtual {v12, v10}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_c

    const-string v10, "android.widget.TextView"

    invoke-virtual {v9, v10}, LW1/e;->g(Ljava/lang/String;)V

    :cond_c
    sget-object v10, Lo1/t;->w:Lo1/w;

    invoke-virtual {v12, v10}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_d

    const/4 v10, 0x0

    :cond_d
    check-cast v10, Lo1/g;

    const/4 v13, 0x2

    const/4 v14, 0x4

    const/4 v15, 0x1

    if-eqz v10, :cond_12

    iget-boolean v5, v6, Lo1/o;->e:Z

    if-nez v5, :cond_e

    invoke-static {v6, v15, v14}, Lo1/o;->j(Lo1/o;ZI)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_12

    :cond_e
    iget v5, v10, Lo1/g;->a:I

    invoke-static {v5, v14}, Lo1/g;->a(II)Z

    move-result v16

    const-string v7, "AccessibilityNodeInfo.roleDescription"

    if-eqz v16, :cond_f

    const v5, 0x7f0e0085

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v14

    invoke-virtual {v14, v7, v5}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    goto :goto_6

    :cond_f
    invoke-static {v5, v13}, Lo1/g;->a(II)Z

    move-result v14

    if-eqz v14, :cond_10

    const v5, 0x7f0e0084

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v14

    invoke-virtual {v14, v7, v5}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    goto :goto_6

    :cond_10
    invoke-static {v5}, Lh1/J;->u(I)Ljava/lang/String;

    move-result-object v7

    const/4 v14, 0x5

    invoke-static {v5, v14}, Lo1/g;->a(II)Z

    move-result v5

    if-eqz v5, :cond_11

    invoke-virtual {v6}, Lo1/o;->o()Z

    move-result v5

    if-nez v5, :cond_11

    iget-boolean v5, v11, Lo1/j;->L:Z

    if-eqz v5, :cond_12

    :cond_11
    invoke-virtual {v9, v7}, LW1/e;->g(Ljava/lang/String;)V

    :cond_12
    :goto_6
    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setPackageName(Ljava/lang/CharSequence;)V

    invoke-static {v6}, Lo1/r;->f(Lo1/o;)Z

    move-result v5

    invoke-virtual {v8, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setImportantForAccessibility(Z)V

    invoke-virtual {v2}, Lh1/B;->r()Z

    move-result v5

    const/4 v7, 0x4

    invoke-static {v6, v15, v7}, Lo1/o;->j(Lo1/o;ZI)Ljava/util/List;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/Collection;->size()I

    move-result v7

    const/4 v13, 0x0

    const/4 v15, 0x0

    :goto_7
    iget-object v1, v2, Lh1/B;->M:LO/w;

    if-ge v13, v7, :cond_1a

    invoke-interface {v14, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    move/from16 v19, v7

    move-object/from16 v7, v18

    check-cast v7, Lo1/o;

    move-object/from16 v18, v14

    invoke-virtual {v2}, Lh1/B;->o()LO/m;

    move-result-object v14

    move-object/from16 v20, v11

    iget v11, v7, Lo1/o;->g:I

    invoke-virtual {v14, v11}, LO/m;->a(I)Z

    move-result v11

    if-eqz v11, :cond_19

    invoke-virtual {v3}, Lh1/v;->getAndroidViewsHandler$ui_release()Lh1/b0;

    move-result-object v11

    invoke-virtual {v11}, Lh1/b0;->getLayoutNodeToHolder()Ljava/util/HashMap;

    move-result-object v11

    iget-object v14, v7, Lo1/o;->c:Lg1/I;

    invoke-virtual {v11, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, LG1/n;

    iget v7, v7, Lo1/o;->g:I

    const/4 v14, -0x1

    if-ne v7, v14, :cond_13

    goto :goto_a

    :cond_13
    if-eqz v11, :cond_14

    invoke-virtual {v8, v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;)V

    goto :goto_9

    :cond_14
    invoke-virtual {v2}, Lh1/B;->o()LO/m;

    move-result-object v11

    invoke-virtual {v11, v7}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lo1/p;

    if-eqz v11, :cond_16

    iget-object v11, v11, Lo1/p;->a:Lo1/o;

    if-eqz v11, :cond_16

    invoke-virtual {v11}, Lo1/o;->k()Lo1/j;

    move-result-object v11

    sget-object v14, Lo1/t;->m:Lo1/w;

    iget-object v11, v11, Lo1/j;->I:LO/L;

    invoke-virtual {v11, v14}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-nez v11, :cond_15

    const/4 v11, 0x0

    :cond_15
    sget-object v14, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v11, v14}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    goto :goto_8

    :cond_16
    const/4 v11, 0x0

    :goto_8
    if-nez v5, :cond_17

    if-nez v11, :cond_18

    :cond_17
    invoke-virtual {v8, v3, v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    :cond_18
    :goto_9
    invoke-virtual {v1, v7, v15}, LO/w;->f(II)V

    add-int/lit8 v15, v15, 0x1

    :cond_19
    :goto_a
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v14, v18

    move/from16 v7, v19

    move-object/from16 v11, v20

    goto :goto_7

    :cond_1a
    move-object/from16 v20, v11

    iget v5, v2, Lh1/B;->n:I

    iget-object v7, v9, LW1/e;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    if-ne v0, v5, :cond_1b

    const/4 v5, 0x1

    invoke-virtual {v7, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setAccessibilityFocused(Z)V

    sget-object v5, LW1/d;->d:LW1/d;

    invoke-virtual {v9, v5}, LW1/e;->a(LW1/d;)V

    goto :goto_b

    :cond_1b
    const/4 v5, 0x0

    invoke-virtual {v7, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setAccessibilityFocused(Z)V

    sget-object v5, LW1/d;->c:LW1/d;

    invoke-virtual {v9, v5}, LW1/e;->a(LW1/d;)V

    :goto_b
    invoke-static {v6}, Lh1/J;->l(Lo1/o;)Lr1/g;

    move-result-object v5

    if-eqz v5, :cond_39

    iget-object v11, v2, Lh1/B;->d:Lh1/v;

    invoke-virtual {v11}, Lh1/v;->getFontFamilyResolver()Lv1/m;

    invoke-virtual {v11}, Lh1/v;->getDensity()LD1/c;

    move-result-object v11

    new-instance v13, Landroid/text/SpannableString;

    iget-object v14, v5, Lr1/g;->J:Ljava/lang/String;

    invoke-direct {v13, v14}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    iget-object v15, v5, Lr1/g;->K:Ljava/util/ArrayList;

    if-eqz v15, :cond_27

    move-object/from16 v19, v3

    invoke-interface {v15}, Ljava/util/Collection;->size()I

    move-result v3

    move-object/from16 v27, v1

    const/4 v1, 0x0

    :goto_c
    if-ge v1, v3, :cond_26

    invoke-interface {v15, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v21

    move/from16 v28, v3

    move-object/from16 v3, v21

    check-cast v3, Lr1/e;

    move-object/from16 v29, v15

    iget-object v15, v3, Lr1/e;->a:Ljava/lang/Object;

    check-cast v15, Lr1/E;

    iget-object v0, v15, Lr1/E;->a:LC1/o;

    move-object/from16 v30, v9

    move-object/from16 v31, v10

    invoke-interface {v0}, LC1/o;->a()J

    move-result-wide v9

    iget-object v0, v15, Lr1/E;->a:LC1/o;

    move-object/from16 v32, v6

    move-object/from16 v33, v7

    invoke-interface {v0}, LC1/o;->a()J

    move-result-wide v6

    invoke-static {v9, v10, v6, v7}, LO0/u;->c(JJ)Z

    move-result v6

    const-wide/16 v34, 0x10

    if-eqz v6, :cond_1c

    goto :goto_d

    :cond_1c
    cmp-long v0, v9, v34

    if-eqz v0, :cond_1d

    new-instance v0, LC1/c;

    invoke-direct {v0, v9, v10}, LC1/c;-><init>(J)V

    goto :goto_d

    :cond_1d
    sget-object v0, LC1/n;->a:LC1/n;

    :goto_d
    invoke-interface {v0}, LC1/o;->a()J

    move-result-wide v6

    iget v0, v3, Lr1/e;->b:I

    iget v3, v3, Lr1/e;->c:I

    invoke-static {v13, v6, v7, v0, v3}, LN3/t;->b(Landroid/text/Spannable;JII)V

    iget-wide v6, v15, Lr1/E;->b:J

    move-object/from16 v21, v13

    move-wide/from16 v22, v6

    move-object/from16 v24, v11

    move/from16 v25, v0

    move/from16 v26, v3

    invoke-static/range {v21 .. v26}, LN3/t;->c(Landroid/text/Spannable;JLD1/c;II)V

    iget-object v6, v15, Lr1/E;->c:Lv1/y;

    iget-object v7, v15, Lr1/E;->d:Lv1/u;

    if-nez v6, :cond_1f

    if-eqz v7, :cond_1e

    goto :goto_e

    :cond_1e
    const/16 v6, 0x21

    goto :goto_10

    :cond_1f
    :goto_e
    if-nez v6, :cond_20

    sget-object v6, Lv1/y;->M:Lv1/y;

    :cond_20
    if-eqz v7, :cond_21

    iget v7, v7, Lv1/u;->a:I

    goto :goto_f

    :cond_21
    const/4 v7, 0x0

    :goto_f
    new-instance v9, Landroid/text/style/StyleSpan;

    invoke-static {v7, v6}, LP3/L4;->a(ILv1/y;)I

    move-result v6

    invoke-direct {v9, v6}, Landroid/text/style/StyleSpan;-><init>(I)V

    const/16 v6, 0x21

    invoke-virtual {v13, v9, v0, v3, v6}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :goto_10
    iget-object v7, v15, Lr1/E;->m:LC1/l;

    if-eqz v7, :cond_23

    iget v7, v7, LC1/l;->a:I

    or-int/lit8 v9, v7, 0x1

    if-ne v9, v7, :cond_22

    new-instance v9, Landroid/text/style/UnderlineSpan;

    invoke-direct {v9}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-virtual {v13, v9, v0, v3, v6}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_22
    or-int/lit8 v9, v7, 0x2

    if-ne v9, v7, :cond_23

    new-instance v7, Landroid/text/style/StrikethroughSpan;

    invoke-direct {v7}, Landroid/text/style/StrikethroughSpan;-><init>()V

    invoke-virtual {v13, v7, v0, v3, v6}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_23
    iget-object v7, v15, Lr1/E;->j:LC1/p;

    if-eqz v7, :cond_24

    new-instance v9, Landroid/text/style/ScaleXSpan;

    iget v7, v7, LC1/p;->a:F

    invoke-direct {v9, v7}, Landroid/text/style/ScaleXSpan;-><init>(F)V

    invoke-virtual {v13, v9, v0, v3, v6}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_24
    iget-object v6, v15, Lr1/E;->k:Ly1/b;

    invoke-static {v13, v6, v0, v3}, LN3/t;->d(Landroid/text/Spannable;Ly1/b;II)V

    iget-wide v6, v15, Lr1/E;->l:J

    cmp-long v9, v6, v34

    if-eqz v9, :cond_25

    new-instance v9, Landroid/text/style/BackgroundColorSpan;

    invoke-static {v6, v7}, LO0/q;->J(J)I

    move-result v6

    invoke-direct {v9, v6}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    const/16 v6, 0x21

    invoke-virtual {v13, v9, v0, v3, v6}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_25
    add-int/lit8 v1, v1, 0x1

    move/from16 v0, p1

    move/from16 v3, v28

    move-object/from16 v15, v29

    move-object/from16 v9, v30

    move-object/from16 v10, v31

    move-object/from16 v6, v32

    move-object/from16 v7, v33

    goto/16 :goto_c

    :cond_26
    :goto_11
    move-object/from16 v32, v6

    move-object/from16 v33, v7

    move-object/from16 v30, v9

    move-object/from16 v31, v10

    goto :goto_12

    :cond_27
    move-object/from16 v27, v1

    move-object/from16 v19, v3

    goto :goto_11

    :goto_12
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v0

    sget-object v1, Ly4/s;->I:Ly4/s;

    iget-object v3, v5, Lr1/g;->I:Ljava/util/List;

    if-eqz v3, :cond_29

    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_13
    if-ge v7, v6, :cond_2a

    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lr1/e;

    iget-object v11, v10, Lr1/e;->a:Ljava/lang/Object;

    instance-of v11, v11, Lr1/P;

    if-eqz v11, :cond_28

    iget v11, v10, Lr1/e;->b:I

    iget v10, v10, Lr1/e;->c:I

    const/4 v15, 0x0

    invoke-static {v15, v0, v11, v10}, Lr1/h;->b(IIII)Z

    move-result v10

    if-eqz v10, :cond_28

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_28
    add-int/lit8 v7, v7, 0x1

    goto :goto_13

    :cond_29
    move-object v5, v1

    :cond_2a
    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v6, 0x0

    :goto_14
    if-ge v6, v0, :cond_2c

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lr1/e;

    iget-object v9, v7, Lr1/e;->a:Ljava/lang/Object;

    check-cast v9, Lr1/P;

    instance-of v10, v9, Lr1/P;

    if-eqz v10, :cond_2b

    new-instance v10, Landroid/text/style/TtsSpan$VerbatimBuilder;

    iget-object v9, v9, Lr1/P;->a:Ljava/lang/String;

    invoke-direct {v10, v9}, Landroid/text/style/TtsSpan$VerbatimBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Landroid/text/style/TtsSpan$Builder;->build()Landroid/text/style/TtsSpan;

    move-result-object v9

    iget v10, v7, Lr1/e;->b:I

    iget v7, v7, Lr1/e;->c:I

    const/16 v11, 0x21

    invoke-virtual {v13, v9, v10, v7, v11}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_14

    :cond_2b
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_2c
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v3, :cond_2e

    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_15
    if-ge v7, v6, :cond_2f

    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lr1/e;

    iget-object v11, v10, Lr1/e;->a:Ljava/lang/Object;

    instance-of v11, v11, Lr1/O;

    if-eqz v11, :cond_2d

    iget v11, v10, Lr1/e;->b:I

    iget v10, v10, Lr1/e;->c:I

    const/4 v15, 0x0

    invoke-static {v15, v0, v11, v10}, Lr1/h;->b(IIII)Z

    move-result v10

    if-eqz v10, :cond_2d

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2d
    add-int/lit8 v7, v7, 0x1

    goto :goto_15

    :cond_2e
    move-object v5, v1

    :cond_2f
    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v6, 0x0

    :goto_16
    iget-object v7, v2, Lh1/B;->I:Lz1/l;

    if-ge v6, v0, :cond_31

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lr1/e;

    iget-object v10, v9, Lr1/e;->a:Ljava/lang/Object;

    check-cast v10, Lr1/O;

    iget-object v7, v7, Lz1/l;->a:Ljava/lang/Object;

    check-cast v7, Ljava/util/WeakHashMap;

    invoke-virtual {v7, v10}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-nez v11, :cond_30

    new-instance v11, Landroid/text/style/URLSpan;

    iget-object v15, v10, Lr1/O;->a:Ljava/lang/String;

    invoke-direct {v11, v15}, Landroid/text/style/URLSpan;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v10, v11}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_30
    check-cast v11, Landroid/text/style/URLSpan;

    iget v7, v9, Lr1/e;->b:I

    iget v9, v9, Lr1/e;->c:I

    const/16 v10, 0x21

    invoke-virtual {v13, v11, v7, v9, v10}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_16

    :cond_31
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v3, :cond_33

    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v1, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_17
    if-ge v6, v5, :cond_33

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lr1/e;

    iget-object v11, v10, Lr1/e;->a:Ljava/lang/Object;

    instance-of v11, v11, Lr1/n;

    if-eqz v11, :cond_32

    iget v11, v10, Lr1/e;->b:I

    iget v10, v10, Lr1/e;->c:I

    const/4 v14, 0x0

    invoke-static {v14, v0, v11, v10}, Lr1/h;->b(IIII)Z

    move-result v10

    if-eqz v10, :cond_32

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_32
    add-int/lit8 v6, v6, 0x1

    goto :goto_17

    :cond_33
    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v3, 0x0

    :goto_18
    if-ge v3, v0, :cond_38

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lr1/e;

    iget v6, v5, Lr1/e;->b:I

    iget v9, v5, Lr1/e;->c:I

    if-eq v6, v9, :cond_37

    iget-object v10, v5, Lr1/e;->a:Ljava/lang/Object;

    move-object v11, v10

    check-cast v11, Lr1/n;

    instance-of v14, v11, Lr1/m;

    if-eqz v14, :cond_35

    check-cast v11, Lr1/m;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Lr1/e;

    const-string v11, "null cannot be cast to non-null type androidx.compose.ui.text.LinkAnnotation.Url"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v10, Lr1/m;

    invoke-direct {v5, v6, v9, v10}, Lr1/e;-><init>(IILjava/lang/Object;)V

    iget-object v11, v7, Lz1/l;->b:Ljava/lang/Object;

    check-cast v11, Ljava/util/WeakHashMap;

    invoke-virtual {v11, v5}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    if-nez v14, :cond_34

    new-instance v14, Landroid/text/style/URLSpan;

    iget-object v10, v10, Lr1/m;->a:Ljava/lang/String;

    invoke-direct {v14, v10}, Landroid/text/style/URLSpan;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v5, v14}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_34
    check-cast v14, Landroid/text/style/URLSpan;

    const/16 v5, 0x21

    invoke-virtual {v13, v14, v6, v9, v5}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_19

    :cond_35
    iget-object v10, v7, Lz1/l;->c:Ljava/lang/Object;

    check-cast v10, Ljava/util/WeakHashMap;

    invoke-virtual {v10, v5}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    if-nez v14, :cond_36

    new-instance v14, Lz1/f;

    invoke-direct {v14, v11}, Lz1/f;-><init>(Lr1/n;)V

    invoke-virtual {v10, v5, v14}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_36
    check-cast v14, Landroid/text/style/ClickableSpan;

    const/16 v5, 0x21

    invoke-virtual {v13, v14, v6, v9, v5}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_19

    :cond_37
    const/16 v5, 0x21

    :goto_19
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    :cond_38
    invoke-static {v13}, Lh1/B;->K(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/SpannableString;

    move-object/from16 v1, v33

    goto :goto_1a

    :cond_39
    move-object/from16 v27, v1

    move-object/from16 v19, v3

    move-object/from16 v32, v6

    move-object/from16 v30, v9

    move-object/from16 v31, v10

    move-object v1, v7

    const/4 v0, 0x0

    :goto_1a
    invoke-virtual {v1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setText(Ljava/lang/CharSequence;)V

    sget-object v0, Lo1/t;->J:Lo1/w;

    invoke-virtual {v12, v0}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3b

    const/4 v3, 0x1

    invoke-virtual {v8, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentInvalid(Z)V

    invoke-virtual {v12, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_3a

    const/4 v0, 0x0

    :cond_3a
    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v8, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setError(Ljava/lang/CharSequence;)V

    :cond_3b
    move-object/from16 v0, v32

    invoke-static {v0, v4}, Lh1/J;->k(Lo1/o;Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v3

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1e

    if-lt v5, v6, :cond_3c

    invoke-static {v1, v3}, LO1/a;->i(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/CharSequence;)V

    goto :goto_1b

    :cond_3c
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v5

    const-string v6, "androidx.view.accessibility.AccessibilityNodeInfoCompat.STATE_DESCRIPTION_KEY"

    invoke-virtual {v5, v6, v3}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    :goto_1b
    invoke-static {v0}, Lh1/J;->j(Lo1/o;)Z

    move-result v3

    invoke-virtual {v8, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCheckable(Z)V

    sget-object v3, Lo1/t;->H:Lo1/w;

    invoke-virtual {v12, v3}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_3d

    const/4 v3, 0x0

    :cond_3d
    check-cast v3, Lq1/a;

    if-eqz v3, :cond_3f

    sget-object v5, Lq1/a;->I:Lq1/a;

    if-ne v3, v5, :cond_3e

    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(Z)V

    goto :goto_1c

    :cond_3e
    sget-object v5, Lq1/a;->J:Lq1/a;

    if-ne v3, v5, :cond_3f

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(Z)V

    :cond_3f
    :goto_1c
    sget-object v3, Lo1/t;->G:Lo1/w;

    invoke-virtual {v12, v3}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_40

    const/4 v3, 0x0

    :cond_40
    check-cast v3, Ljava/lang/Boolean;

    if-eqz v3, :cond_43

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    move-object/from16 v10, v31

    if-nez v31, :cond_41

    const/4 v5, 0x0

    goto :goto_1d

    :cond_41
    iget v5, v10, Lo1/g;->a:I

    const/4 v6, 0x4

    invoke-static {v5, v6}, Lo1/g;->a(II)Z

    move-result v5

    :goto_1d
    if-eqz v5, :cond_42

    invoke-virtual {v8, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSelected(Z)V

    goto :goto_1e

    :cond_42
    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(Z)V

    :goto_1e
    move-object/from16 v3, v20

    goto :goto_1f

    :cond_43
    move-object/from16 v10, v31

    goto :goto_1e

    :goto_1f
    iget-boolean v5, v3, Lo1/j;->L:Z

    if-eqz v5, :cond_44

    const/4 v5, 0x4

    const/4 v6, 0x1

    invoke-static {v0, v6, v5}, Lo1/o;->j(Lo1/o;ZI)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_47

    :cond_44
    sget-object v5, Lo1/t;->a:Lo1/w;

    invoke-virtual {v12, v5}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_45

    const/4 v5, 0x0

    :cond_45
    check-cast v5, Ljava/util/List;

    if-eqz v5, :cond_46

    invoke-static {v5}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    goto :goto_20

    :cond_46
    const/4 v5, 0x0

    :goto_20
    invoke-virtual {v8, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_47
    sget-object v5, Lo1/t;->x:Lo1/w;

    invoke-virtual {v12, v5}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_48

    const/4 v5, 0x0

    :cond_48
    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_4b

    move-object v6, v0

    :goto_21
    if-eqz v6, :cond_4a

    sget-object v7, Lo1/u;->a:Lo1/w;

    iget-object v9, v6, Lo1/o;->d:Lo1/j;

    iget-object v11, v9, Lo1/j;->I:LO/L;

    invoke-virtual {v11, v7}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_49

    invoke-virtual {v9, v7}, Lo1/j;->c(Lo1/w;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto :goto_22

    :cond_49
    invoke-virtual {v6}, Lo1/o;->l()Lo1/o;

    move-result-object v6

    goto :goto_21

    :cond_4a
    const/4 v6, 0x0

    :goto_22
    if-eqz v6, :cond_4b

    invoke-virtual {v8, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setViewIdResourceName(Ljava/lang/String;)V

    :cond_4b
    sget-object v5, Lo1/t;->h:Lo1/w;

    invoke-virtual {v12, v5}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_4c

    const/4 v5, 0x0

    :cond_4c
    check-cast v5, Lx4/n;

    const/16 v6, 0x1c

    if-eqz v5, :cond_4e

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v5, v6, :cond_4d

    const/4 v5, 0x1

    invoke-static {v1, v5}, LI0/h;->D(Landroid/view/accessibility/AccessibilityNodeInfo;Z)V

    goto :goto_24

    :cond_4d
    move-object/from16 v7, v30

    const/4 v5, 0x1

    const/4 v9, 0x2

    invoke-virtual {v7, v9, v5}, LW1/e;->f(IZ)V

    :goto_23
    move/from16 v5, p1

    const/4 v9, -0x1

    goto :goto_25

    :cond_4e
    :goto_24
    move-object/from16 v7, v30

    goto :goto_23

    :goto_25
    if-eq v5, v9, :cond_50

    iget v11, v0, Lo1/o;->g:I

    move-object/from16 v13, v27

    invoke-virtual {v13, v11}, LO/w;->d(I)I

    move-result v11

    if-eq v11, v9, :cond_4f

    invoke-virtual {v8, v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->setDrawingOrder(I)V

    goto :goto_26

    :cond_4f
    const-string v9, "AccessibilityDelegate"

    const-string v11, "Drawing order is not available, was AccessibilityNodeInfo requested for a child node before its parent?"

    invoke-static {v9, v11}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_50
    :goto_26
    sget-object v9, Lo1/t;->I:Lo1/w;

    invoke-virtual {v12, v9}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v9

    invoke-virtual {v8, v9}, Landroid/view/accessibility/AccessibilityNodeInfo;->setPassword(Z)V

    sget-object v9, Lo1/t;->L:Lo1/w;

    invoke-virtual {v12, v9}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v9

    invoke-virtual {v8, v9}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEditable(Z)V

    sget-object v9, Lo1/t;->M:Lo1/w;

    invoke-static {v3, v9}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    if-eqz v9, :cond_51

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    goto :goto_27

    :cond_51
    const/4 v9, -0x1

    :goto_27
    invoke-virtual {v8, v9}, Landroid/view/accessibility/AccessibilityNodeInfo;->setMaxTextLength(I)V

    invoke-static {v0}, Lh1/J;->a(Lo1/o;)Z

    move-result v9

    invoke-virtual {v8, v9}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEnabled(Z)V

    sget-object v9, Lo1/t;->k:Lo1/w;

    invoke-virtual {v12, v9}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v11

    invoke-virtual {v8, v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->setFocusable(Z)V

    invoke-virtual {v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->isFocusable()Z

    move-result v11

    if-eqz v11, :cond_52

    invoke-virtual {v3, v9}, Lo1/j;->c(Lo1/w;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Boolean;

    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    invoke-virtual {v8, v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->setFocused(Z)V

    invoke-virtual {v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->isFocused()Z

    move-result v11

    if-eqz v11, :cond_53

    const/4 v11, 0x2

    invoke-virtual {v1, v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    iput v5, v2, Lh1/B;->o:I

    :cond_52
    const/4 v11, 0x1

    goto :goto_28

    :cond_53
    const/4 v11, 0x1

    invoke-virtual {v1, v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    :goto_28
    invoke-static {v0}, Lo1/r;->e(Lo1/o;)Z

    move-result v13

    xor-int/2addr v13, v11

    invoke-virtual {v1, v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->setVisibleToUser(Z)V

    sget-object v11, Lo1/t;->j:Lo1/w;

    invoke-static {v3, v11}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v11

    invoke-static {v11}, LA/f;->y(Ljava/lang/Object;)V

    const/4 v11, 0x0

    invoke-virtual {v1, v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClickable(Z)V

    sget-object v11, Lo1/i;->b:Lo1/w;

    invoke-static {v3, v11}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lo1/a;

    const/4 v13, 0x3

    if-eqz v11, :cond_5a

    sget-object v15, Lo1/t;->G:Lo1/w;

    invoke-static {v3, v15}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v15

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v15, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v10, :cond_54

    const/4 v14, 0x0

    goto :goto_29

    :cond_54
    iget v15, v10, Lo1/g;->a:I

    const/4 v14, 0x4

    invoke-static {v15, v14}, Lo1/g;->a(II)Z

    move-result v14

    :goto_29
    if-nez v14, :cond_57

    if-nez v10, :cond_55

    const/4 v10, 0x0

    goto :goto_2a

    :cond_55
    iget v10, v10, Lo1/g;->a:I

    invoke-static {v10, v13}, Lo1/g;->a(II)Z

    move-result v10

    :goto_2a
    if-eqz v10, :cond_56

    goto :goto_2b

    :cond_56
    const/4 v10, 0x0

    goto :goto_2c

    :cond_57
    :goto_2b
    const/4 v10, 0x1

    :goto_2c
    if-eqz v10, :cond_59

    if-eqz v10, :cond_58

    if-nez v6, :cond_58

    goto :goto_2d

    :cond_58
    const/4 v6, 0x0

    goto :goto_2e

    :cond_59
    :goto_2d
    const/4 v6, 0x1

    :goto_2e
    invoke-virtual {v1, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClickable(Z)V

    invoke-static {v0}, Lh1/J;->a(Lo1/o;)Z

    move-result v6

    if-eqz v6, :cond_5a

    invoke-virtual {v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v6

    if-eqz v6, :cond_5a

    new-instance v6, LW1/d;

    iget-object v10, v11, Lo1/a;->a:Ljava/lang/String;

    const/16 v11, 0x10

    invoke-direct {v6, v11, v10}, LW1/d;-><init>(ILjava/lang/String;)V

    invoke-virtual {v7, v6}, LW1/e;->a(LW1/d;)V

    :cond_5a
    const/4 v6, 0x0

    invoke-virtual {v1, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setLongClickable(Z)V

    sget-object v6, Lo1/i;->c:Lo1/w;

    invoke-static {v3, v6}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lo1/a;

    if-eqz v6, :cond_5b

    const/4 v10, 0x1

    invoke-virtual {v1, v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->setLongClickable(Z)V

    invoke-static {v0}, Lh1/J;->a(Lo1/o;)Z

    move-result v10

    if-eqz v10, :cond_5b

    new-instance v10, LW1/d;

    const/16 v11, 0x20

    iget-object v6, v6, Lo1/a;->a:Ljava/lang/String;

    invoke-direct {v10, v11, v6}, LW1/d;-><init>(ILjava/lang/String;)V

    invoke-virtual {v7, v10}, LW1/e;->a(LW1/d;)V

    :cond_5b
    sget-object v6, Lo1/i;->p:Lo1/w;

    invoke-static {v3, v6}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lo1/a;

    if-eqz v6, :cond_5c

    new-instance v10, LW1/d;

    const/16 v11, 0x4000

    iget-object v6, v6, Lo1/a;->a:Ljava/lang/String;

    invoke-direct {v10, v11, v6}, LW1/d;-><init>(ILjava/lang/String;)V

    invoke-virtual {v7, v10}, LW1/e;->a(LW1/d;)V

    :cond_5c
    invoke-static {v0}, Lh1/J;->a(Lo1/o;)Z

    move-result v6

    if-eqz v6, :cond_61

    sget-object v6, Lo1/i;->j:Lo1/w;

    invoke-static {v3, v6}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lo1/a;

    if-eqz v6, :cond_5d

    new-instance v10, LW1/d;

    const/high16 v11, 0x200000

    iget-object v6, v6, Lo1/a;->a:Ljava/lang/String;

    invoke-direct {v10, v11, v6}, LW1/d;-><init>(ILjava/lang/String;)V

    invoke-virtual {v7, v10}, LW1/e;->a(LW1/d;)V

    :cond_5d
    sget-object v6, Lo1/i;->o:Lo1/w;

    invoke-static {v3, v6}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lo1/a;

    if-eqz v6, :cond_5e

    new-instance v10, LW1/d;

    const v11, 0x1020054

    iget-object v6, v6, Lo1/a;->a:Ljava/lang/String;

    invoke-direct {v10, v11, v6}, LW1/d;-><init>(ILjava/lang/String;)V

    invoke-virtual {v7, v10}, LW1/e;->a(LW1/d;)V

    :cond_5e
    sget-object v6, Lo1/i;->q:Lo1/w;

    invoke-static {v3, v6}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lo1/a;

    if-eqz v6, :cond_5f

    new-instance v10, LW1/d;

    const/high16 v11, 0x10000

    iget-object v6, v6, Lo1/a;->a:Ljava/lang/String;

    invoke-direct {v10, v11, v6}, LW1/d;-><init>(ILjava/lang/String;)V

    invoke-virtual {v7, v10}, LW1/e;->a(LW1/d;)V

    :cond_5f
    sget-object v6, Lo1/i;->r:Lo1/w;

    invoke-static {v3, v6}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lo1/a;

    if-eqz v6, :cond_61

    invoke-virtual {v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->isFocused()Z

    move-result v10

    if-eqz v10, :cond_61

    invoke-virtual/range {v19 .. v19}, Lh1/v;->getClipboardManager()Lh1/h;

    move-result-object v10

    iget-object v10, v10, Lh1/h;->a:Landroid/content/ClipboardManager;

    invoke-virtual {v10}, Landroid/content/ClipboardManager;->getPrimaryClipDescription()Landroid/content/ClipDescription;

    move-result-object v10

    if-eqz v10, :cond_60

    const-string v11, "text/*"

    invoke-virtual {v10, v11}, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z

    move-result v10

    goto :goto_2f

    :cond_60
    const/4 v10, 0x0

    :goto_2f
    if-eqz v10, :cond_61

    new-instance v10, LW1/d;

    const v11, 0x8000

    iget-object v6, v6, Lo1/a;->a:Ljava/lang/String;

    invoke-direct {v10, v11, v6}, LW1/d;-><init>(ILjava/lang/String;)V

    invoke-virtual {v7, v10}, LW1/e;->a(LW1/d;)V

    :cond_61
    invoke-static {v0}, Lh1/B;->p(Lo1/o;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_63

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_62

    goto :goto_30

    :cond_62
    const/4 v6, 0x0

    goto :goto_31

    :cond_63
    :goto_30
    const/4 v6, 0x1

    :goto_31
    if-nez v6, :cond_6e

    invoke-virtual {v2, v0}, Lh1/B;->n(Lo1/o;)I

    move-result v6

    invoke-virtual {v2, v0}, Lh1/B;->m(Lo1/o;)I

    move-result v10

    invoke-virtual {v8, v6, v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->setTextSelection(II)V

    sget-object v6, Lo1/i;->i:Lo1/w;

    invoke-static {v3, v6}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lo1/a;

    new-instance v10, LW1/d;

    if-eqz v6, :cond_64

    iget-object v6, v6, Lo1/a;->a:Ljava/lang/String;

    goto :goto_32

    :cond_64
    const/4 v6, 0x0

    :goto_32
    const/high16 v11, 0x20000

    invoke-direct {v10, v11, v6}, LW1/d;-><init>(ILjava/lang/String;)V

    invoke-virtual {v7, v10}, LW1/e;->a(LW1/d;)V

    const/16 v6, 0x100

    invoke-virtual {v1, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    const/16 v6, 0x200

    invoke-virtual {v1, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    const/16 v6, 0xb

    invoke-virtual {v1, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setMovementGranularities(I)V

    sget-object v6, Lo1/t;->a:Lo1/w;

    invoke-static {v3, v6}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    if-eqz v6, :cond_66

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_65

    goto :goto_33

    :cond_65
    const/4 v6, 0x0

    goto :goto_34

    :cond_66
    :goto_33
    const/4 v6, 0x1

    :goto_34
    if-eqz v6, :cond_6e

    sget-object v6, Lo1/i;->a:Lo1/w;

    invoke-virtual {v12, v6}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6e

    sget-object v6, Lo1/t;->D:Lo1/w;

    invoke-virtual {v12, v6}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_67

    invoke-static {v3, v9}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v6

    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v6, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_67

    :goto_35
    const/4 v6, 0x1

    goto :goto_3a

    :cond_67
    iget-object v6, v0, Lo1/o;->c:Lg1/I;

    invoke-virtual {v6}, Lg1/I;->u()Lg1/I;

    move-result-object v6

    :goto_36
    if-eqz v6, :cond_6a

    invoke-virtual {v6}, Lg1/I;->w()Lo1/j;

    move-result-object v10

    if-eqz v10, :cond_68

    iget-boolean v11, v10, Lo1/j;->L:Z

    const/4 v14, 0x1

    if-ne v11, v14, :cond_68

    sget-object v11, Lo1/t;->D:Lo1/w;

    iget-object v10, v10, Lo1/j;->I:LO/L;

    invoke-virtual {v10, v11}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_68

    const/4 v10, 0x1

    goto :goto_37

    :cond_68
    const/4 v10, 0x0

    :goto_37
    if-eqz v10, :cond_69

    goto :goto_38

    :cond_69
    invoke-virtual {v6}, Lg1/I;->u()Lg1/I;

    move-result-object v6

    goto :goto_36

    :cond_6a
    const/4 v6, 0x0

    :goto_38
    if-eqz v6, :cond_6d

    invoke-virtual {v6}, Lg1/I;->w()Lo1/j;

    move-result-object v6

    if-eqz v6, :cond_6c

    iget-object v6, v6, Lo1/j;->I:LO/L;

    invoke-virtual {v6, v9}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_6b

    const/4 v6, 0x0

    :cond_6b
    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v6, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    goto :goto_39

    :cond_6c
    const/4 v6, 0x0

    :goto_39
    if-nez v6, :cond_6d

    goto :goto_35

    :cond_6d
    const/4 v6, 0x0

    :goto_3a
    if-nez v6, :cond_6e

    invoke-virtual {v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->getMovementGranularities()I

    move-result v6

    or-int/lit8 v6, v6, 0x14

    invoke-virtual {v1, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setMovementGranularities(I)V

    :cond_6e
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const-string v9, "androidx.compose.ui.semantics.id"

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7}, LW1/e;->e()Ljava/lang/CharSequence;

    move-result-object v9

    if-eqz v9, :cond_70

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-nez v9, :cond_6f

    goto :goto_3b

    :cond_6f
    const/4 v9, 0x0

    goto :goto_3c

    :cond_70
    :goto_3b
    const/4 v9, 0x1

    :goto_3c
    if-nez v9, :cond_71

    sget-object v9, Lo1/i;->a:Lo1/w;

    invoke-virtual {v12, v9}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_71

    const-string v9, "android.view.accessibility.extra.DATA_TEXT_CHARACTER_LOCATION_KEY"

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_71
    sget-object v9, Lo1/t;->x:Lo1/w;

    invoke-virtual {v12, v9}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_72

    const-string v9, "androidx.compose.ui.semantics.testTag"

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_72
    sget-object v9, Lo1/t;->N:Lo1/w;

    invoke-virtual {v12, v9}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_73

    const-string v9, "androidx.compose.ui.semantics.shapeType"

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v9, "androidx.compose.ui.semantics.shapeRect"

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v9, "androidx.compose.ui.semantics.shapeCorners"

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v9, "androidx.compose.ui.semantics.shapeRegion"

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_73
    iget-object v9, v3, Lo1/j;->K:LO/M;

    if-eqz v9, :cond_79

    iget-object v10, v9, LO/M;->b:[Ljava/lang/Object;

    iget-object v9, v9, LO/M;->a:[J

    array-length v11, v9

    const/4 v14, 0x2

    sub-int/2addr v11, v14

    if-ltz v11, :cond_79

    move-object v15, v4

    const/4 v14, 0x0

    :goto_3d
    aget-wide v4, v9, v14

    move/from16 v21, v14

    not-long v13, v4

    const/16 v22, 0x7

    shl-long v13, v13, v22

    and-long/2addr v13, v4

    const-wide v22, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v13, v13, v22

    cmp-long v13, v13, v22

    if-eqz v13, :cond_78

    sub-int v14, v21, v11

    not-int v13, v14

    ushr-int/lit8 v13, v13, 0x1f

    const/16 v14, 0x8

    rsub-int/lit8 v13, v13, 0x8

    const/4 v14, 0x0

    :goto_3e
    if-ge v14, v13, :cond_77

    const-wide/16 v23, 0xff

    and-long v23, v4, v23

    const-wide/16 v25, 0x80

    cmp-long v23, v23, v25

    if-gez v23, :cond_74

    const/16 v23, 0x1

    goto :goto_3f

    :cond_74
    const/16 v23, 0x0

    :goto_3f
    if-eqz v23, :cond_76

    shl-int/lit8 v23, v21, 0x3

    add-int v23, v23, v14

    aget-object v23, v10, v23

    move-object/from16 v24, v9

    move-object/from16 v9, v23

    check-cast v9, Lo1/w;

    iget-object v9, v9, Lo1/w;->d:Ljava/lang/String;

    if-eqz v9, :cond_75

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_75
    :goto_40
    const/16 v9, 0x8

    goto :goto_41

    :cond_76
    move-object/from16 v24, v9

    goto :goto_40

    :goto_41
    shr-long/2addr v4, v9

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v9, v24

    goto :goto_3e

    :cond_77
    move-object/from16 v24, v9

    const/16 v9, 0x8

    if-ne v13, v9, :cond_7a

    :goto_42
    move/from16 v4, v21

    goto :goto_43

    :cond_78
    move-object/from16 v24, v9

    goto :goto_42

    :goto_43
    if-eq v4, v11, :cond_7a

    add-int/lit8 v14, v4, 0x1

    move-object/from16 v9, v24

    const/4 v13, 0x3

    goto :goto_3d

    :cond_79
    move-object v15, v4

    :cond_7a
    invoke-virtual {v8, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setAvailableExtraData(Ljava/util/List;)V

    sget-object v4, Lo1/t;->c:Lo1/w;

    invoke-static {v3, v4}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lo1/f;

    if-eqz v3, :cond_7e

    sget-object v4, Lo1/i;->h:Lo1/w;

    invoke-virtual {v12, v4}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7b

    const-string v5, "android.widget.SeekBar"

    invoke-virtual {v7, v5}, LW1/e;->g(Ljava/lang/String;)V

    goto :goto_44

    :cond_7b
    const-string v5, "android.widget.ProgressBar"

    invoke-virtual {v7, v5}, LW1/e;->g(Ljava/lang/String;)V

    :goto_44
    sget-object v5, Lo1/f;->d:Lo1/f;

    iget v6, v3, Lo1/f;->a:F

    iget-object v8, v3, Lo1/f;->b:LP4/a;

    if-eq v3, v5, :cond_7c

    invoke-virtual {v8}, LP4/a;->c()Ljava/lang/Comparable;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    iget v5, v8, LP4/a;->I:F

    new-instance v9, LC/f;

    const/4 v10, 0x1

    invoke-static {v10, v5, v3, v6}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->obtain(IFFF)Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;

    move-result-object v3

    const/16 v5, 0xf

    invoke-direct {v9, v5, v3}, LC/f;-><init>(ILjava/lang/Object;)V

    iget-object v3, v9, LC/f;->J:Ljava/lang/Object;

    check-cast v3, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;

    iget-object v5, v7, LW1/e;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v5, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setRangeInfo(Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;)V

    :cond_7c
    invoke-virtual {v0}, Lo1/o;->m()Lo1/j;

    move-result-object v3

    iget-object v3, v3, Lo1/j;->I:LO/L;

    invoke-virtual {v3, v4}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7e

    invoke-static {v0}, Lh1/J;->a(Lo1/o;)Z

    move-result v3

    if-eqz v3, :cond_7e

    invoke-virtual {v8}, LP4/a;->c()Ljava/lang/Comparable;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-virtual {v8}, LP4/a;->b()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    invoke-static {v3, v4}, LO3/y3;->a(FF)F

    move-result v3

    cmpg-float v3, v6, v3

    if-gez v3, :cond_7d

    sget-object v3, LW1/d;->e:LW1/d;

    invoke-virtual {v7, v3}, LW1/e;->a(LW1/d;)V

    :cond_7d
    invoke-virtual {v8}, LP4/a;->b()Ljava/lang/Comparable;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-virtual {v8}, LP4/a;->c()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    invoke-static {v3, v4}, LO3/y3;->b(FF)F

    move-result v3

    cmpl-float v3, v6, v3

    if-lez v3, :cond_7e

    sget-object v3, LW1/d;->f:LW1/d;

    invoke-virtual {v7, v3}, LW1/e;->a(LW1/d;)V

    :cond_7e
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v0}, Lh1/J;->a(Lo1/o;)Z

    move-result v4

    if-eqz v4, :cond_80

    sget-object v4, Lo1/i;->h:Lo1/w;

    iget-object v5, v0, Lo1/o;->d:Lo1/j;

    iget-object v5, v5, Lo1/j;->I:LO/L;

    invoke-virtual {v5, v4}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    if-nez v4, :cond_7f

    move-object v4, v5

    :cond_7f
    check-cast v4, Lo1/a;

    if-eqz v4, :cond_80

    new-instance v6, LW1/d;

    const v8, 0x102003d

    iget-object v4, v4, Lo1/a;->a:Ljava/lang/String;

    invoke-direct {v6, v5, v8, v4, v5}, LW1/d;-><init>(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/Class;)V

    invoke-virtual {v7, v6}, LW1/e;->a(LW1/d;)V

    :cond_80
    invoke-static {v7, v0}, LO3/F4;->b(LW1/e;Lo1/o;)V

    invoke-static {v7, v0}, LO3/F4;->c(LW1/e;Lo1/o;)V

    invoke-virtual {v0}, Lo1/o;->m()Lo1/j;

    move-result-object v4

    sget-object v5, Lo1/t;->s:Lo1/w;

    invoke-static {v4, v5}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lo1/h;

    invoke-virtual {v0}, Lo1/o;->m()Lo1/j;

    move-result-object v5

    sget-object v6, Lo1/i;->d:Lo1/w;

    invoke-static {v5, v6}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lo1/a;

    const/4 v6, 0x0

    if-eqz v4, :cond_8a

    if-eqz v5, :cond_8a

    invoke-virtual {v0}, Lo1/o;->k()Lo1/j;

    move-result-object v8

    sget-object v9, Lo1/t;->f:Lo1/w;

    iget-object v8, v8, Lo1/j;->I:LO/L;

    invoke-virtual {v8, v9}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_81

    const/4 v8, 0x0

    :cond_81
    if-nez v8, :cond_84

    invoke-virtual {v0}, Lo1/o;->k()Lo1/j;

    move-result-object v8

    sget-object v9, Lo1/t;->e:Lo1/w;

    iget-object v8, v8, Lo1/j;->I:LO/L;

    invoke-virtual {v8, v9}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_82

    const/4 v8, 0x0

    :cond_82
    if-eqz v8, :cond_83

    goto :goto_45

    :cond_83
    const/4 v8, 0x0

    goto :goto_46

    :cond_84
    :goto_45
    const/4 v8, 0x1

    :goto_46
    if-nez v8, :cond_85

    const-string v8, "android.widget.HorizontalScrollView"

    invoke-virtual {v7, v8}, LW1/e;->g(Ljava/lang/String;)V

    :cond_85
    iget-object v8, v4, Lo1/h;->b:LK4/a;

    invoke-interface {v8}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    cmpl-float v8, v8, v6

    if-lez v8, :cond_86

    const/4 v8, 0x1

    invoke-virtual {v1, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->setScrollable(Z)V

    :cond_86
    invoke-static {v0}, Lh1/J;->a(Lo1/o;)Z

    move-result v8

    if-eqz v8, :cond_8a

    invoke-static {v4}, Lh1/B;->v(Lo1/h;)Z

    move-result v8

    if-eqz v8, :cond_88

    sget-object v8, LW1/d;->e:LW1/d;

    invoke-virtual {v7, v8}, LW1/e;->a(LW1/d;)V

    invoke-static {v0}, Lh1/J;->c(Lo1/o;)Z

    move-result v8

    if-nez v8, :cond_87

    sget-object v8, LW1/d;->j:LW1/d;

    goto :goto_47

    :cond_87
    sget-object v8, LW1/d;->h:LW1/d;

    :goto_47
    invoke-virtual {v7, v8}, LW1/e;->a(LW1/d;)V

    :cond_88
    invoke-static {v4}, Lh1/B;->u(Lo1/h;)Z

    move-result v4

    if-eqz v4, :cond_8a

    sget-object v4, LW1/d;->f:LW1/d;

    invoke-virtual {v7, v4}, LW1/e;->a(LW1/d;)V

    invoke-static {v0}, Lh1/J;->c(Lo1/o;)Z

    move-result v4

    if-nez v4, :cond_89

    sget-object v4, LW1/d;->h:LW1/d;

    goto :goto_48

    :cond_89
    sget-object v4, LW1/d;->j:LW1/d;

    :goto_48
    invoke-virtual {v7, v4}, LW1/e;->a(LW1/d;)V

    :cond_8a
    invoke-virtual {v0}, Lo1/o;->m()Lo1/j;

    move-result-object v4

    sget-object v8, Lo1/t;->t:Lo1/w;

    invoke-static {v4, v8}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lo1/h;

    if-eqz v4, :cond_92

    if-eqz v5, :cond_92

    invoke-virtual {v0}, Lo1/o;->k()Lo1/j;

    move-result-object v5

    sget-object v8, Lo1/t;->f:Lo1/w;

    iget-object v5, v5, Lo1/j;->I:LO/L;

    invoke-virtual {v5, v8}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_8b

    const/4 v5, 0x0

    :cond_8b
    if-nez v5, :cond_8e

    invoke-virtual {v0}, Lo1/o;->k()Lo1/j;

    move-result-object v5

    sget-object v8, Lo1/t;->e:Lo1/w;

    iget-object v5, v5, Lo1/j;->I:LO/L;

    invoke-virtual {v5, v8}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_8c

    const/4 v5, 0x0

    :cond_8c
    if-eqz v5, :cond_8d

    goto :goto_49

    :cond_8d
    const/4 v5, 0x0

    goto :goto_4a

    :cond_8e
    :goto_49
    const/4 v5, 0x1

    :goto_4a
    if-nez v5, :cond_8f

    const-string v5, "android.widget.ScrollView"

    invoke-virtual {v7, v5}, LW1/e;->g(Ljava/lang/String;)V

    :cond_8f
    iget-object v5, v4, Lo1/h;->b:LK4/a;

    invoke-interface {v5}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    cmpl-float v5, v5, v6

    if-lez v5, :cond_90

    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setScrollable(Z)V

    :cond_90
    invoke-static {v0}, Lh1/J;->a(Lo1/o;)Z

    move-result v5

    if-eqz v5, :cond_92

    invoke-static {v4}, Lh1/B;->v(Lo1/h;)Z

    move-result v5

    if-eqz v5, :cond_91

    sget-object v5, LW1/d;->e:LW1/d;

    invoke-virtual {v7, v5}, LW1/e;->a(LW1/d;)V

    sget-object v5, LW1/d;->i:LW1/d;

    invoke-virtual {v7, v5}, LW1/e;->a(LW1/d;)V

    :cond_91
    invoke-static {v4}, Lh1/B;->u(Lo1/h;)Z

    move-result v4

    if-eqz v4, :cond_92

    sget-object v4, LW1/d;->f:LW1/d;

    invoke-virtual {v7, v4}, LW1/e;->a(LW1/d;)V

    sget-object v4, LW1/d;->g:LW1/d;

    invoke-virtual {v7, v4}, LW1/e;->a(LW1/d;)V

    :cond_92
    const/16 v4, 0x1d

    if-lt v3, v4, :cond_93

    invoke-static {v7, v0}, Lh1/J;->e(LW1/e;Lo1/o;)V

    :cond_93
    invoke-virtual {v0}, Lo1/o;->m()Lo1/j;

    move-result-object v4

    sget-object v5, Lo1/t;->d:Lo1/w;

    invoke-static {v4, v5}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    const/16 v5, 0x1c

    if-lt v3, v5, :cond_94

    invoke-static {v1, v4}, LI0/h;->u(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/CharSequence;)V

    goto :goto_4b

    :cond_94
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    const-string v5, "androidx.view.accessibility.AccessibilityNodeInfoCompat.PANE_TITLE_KEY"

    invoke-virtual {v3, v5, v4}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    :goto_4b
    invoke-static {v0}, Lh1/J;->a(Lo1/o;)Z

    move-result v3

    if-eqz v3, :cond_a2

    invoke-virtual {v0}, Lo1/o;->m()Lo1/j;

    move-result-object v3

    sget-object v4, Lo1/i;->s:Lo1/w;

    invoke-static {v3, v4}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lo1/a;

    if-eqz v3, :cond_95

    new-instance v4, LW1/d;

    const/high16 v5, 0x40000

    iget-object v3, v3, Lo1/a;->a:Ljava/lang/String;

    invoke-direct {v4, v5, v3}, LW1/d;-><init>(ILjava/lang/String;)V

    invoke-virtual {v7, v4}, LW1/e;->a(LW1/d;)V

    :cond_95
    invoke-virtual {v0}, Lo1/o;->m()Lo1/j;

    move-result-object v3

    sget-object v4, Lo1/i;->t:Lo1/w;

    invoke-static {v3, v4}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lo1/a;

    if-eqz v3, :cond_96

    new-instance v4, LW1/d;

    const/high16 v5, 0x80000

    iget-object v3, v3, Lo1/a;->a:Ljava/lang/String;

    invoke-direct {v4, v5, v3}, LW1/d;-><init>(ILjava/lang/String;)V

    invoke-virtual {v7, v4}, LW1/e;->a(LW1/d;)V

    :cond_96
    invoke-virtual {v0}, Lo1/o;->m()Lo1/j;

    move-result-object v3

    sget-object v4, Lo1/i;->u:Lo1/w;

    invoke-static {v3, v4}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lo1/a;

    if-eqz v3, :cond_97

    new-instance v4, LW1/d;

    const/high16 v5, 0x100000

    iget-object v3, v3, Lo1/a;->a:Ljava/lang/String;

    invoke-direct {v4, v5, v3}, LW1/d;-><init>(ILjava/lang/String;)V

    invoke-virtual {v7, v4}, LW1/e;->a(LW1/d;)V

    :cond_97
    invoke-virtual {v0}, Lo1/o;->m()Lo1/j;

    move-result-object v3

    sget-object v4, Lo1/i;->w:Lo1/w;

    iget-object v3, v3, Lo1/j;->I:LO/L;

    invoke-virtual {v3, v4}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a2

    invoke-virtual {v0}, Lo1/o;->m()Lo1/j;

    move-result-object v3

    invoke-virtual {v3, v4}, Lo1/j;->c(Lo1/w;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    sget-object v5, Lh1/B;->Q:LO/x;

    iget v6, v5, LO/x;->b:I

    if-ge v4, v6, :cond_a1

    new-instance v4, LO/W;

    const/4 v6, 0x0

    invoke-direct {v4, v6}, LO/W;-><init>(I)V

    invoke-static {}, LO/P;->a()LO/D;

    move-result-object v6

    iget-object v8, v2, Lh1/B;->v:LO/W;

    iget-boolean v9, v8, LO/W;->I:Z

    if-eqz v9, :cond_98

    invoke-static {v8}, LO/t;->a(LO/W;)V

    :cond_98
    iget-object v9, v8, LO/W;->J:[I

    iget v10, v8, LO/W;->L:I

    move/from16 v11, p1

    invoke-static {v10, v11, v9}, LP/a;->a(II[I)I

    move-result v9

    if-ltz v9, :cond_99

    const/4 v9, 0x1

    goto :goto_4c

    :cond_99
    const/4 v9, 0x0

    :goto_4c
    if-eqz v9, :cond_9f

    invoke-virtual {v8, v11}, LO/W;->c(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LO/D;

    const/16 v10, 0x10

    new-array v10, v10, [I

    iget-object v12, v5, LO/x;->a:[I

    iget v5, v5, LO/x;->b:I

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_4d
    if-ge v13, v5, :cond_9b

    aget v20, v12, v13

    move/from16 v21, v5

    add-int/lit8 v5, v14, 0x1

    move-object/from16 v22, v12

    array-length v12, v10

    if-ge v12, v5, :cond_9a

    array-length v12, v10

    const/16 v16, 0x3

    mul-int/lit8 v12, v12, 0x3

    const/16 v17, 0x2

    div-int/lit8 v12, v12, 0x2

    invoke-static {v5, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-static {v10, v12}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v10

    const-string v12, "copyOf(...)"

    invoke-static {v10, v12}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_4e

    :cond_9a
    const/16 v16, 0x3

    const/16 v17, 0x2

    :goto_4e
    aput v20, v10, v14

    add-int/lit8 v13, v13, 0x1

    move v14, v5

    move/from16 v5, v21

    move-object/from16 v12, v22

    goto :goto_4d

    :cond_9b
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v12

    if-gtz v12, :cond_9e

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-gtz v3, :cond_9c

    goto :goto_4f

    :cond_9c
    const/4 v12, 0x0

    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, LA/f;->y(Ljava/lang/Object;)V

    if-lez v14, :cond_9d

    aget v0, v10, v12

    const/4 v0, 0x0

    throw v0

    :cond_9d
    const/4 v0, 0x0

    const-string v1, "Index must be between 0 and size"

    invoke-static {v1}, LP/a;->d(Ljava/lang/String;)V

    throw v0

    :cond_9e
    const/4 v0, 0x0

    const/4 v12, 0x0

    invoke-interface {v3, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, LA/f;->y(Ljava/lang/Object;)V

    invoke-static {v9}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    throw v0

    :cond_9f
    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v9

    if-gtz v9, :cond_a0

    :goto_4f
    iget-object v3, v2, Lh1/B;->u:LO/W;

    invoke-virtual {v3, v11, v4}, LO/W;->e(ILjava/lang/Object;)V

    invoke-virtual {v8, v11, v6}, LO/W;->e(ILjava/lang/Object;)V

    :goto_50
    move-object v3, v15

    goto :goto_51

    :cond_a0
    const/4 v4, 0x0

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, LA/f;->y(Ljava/lang/Object;)V

    invoke-virtual {v5, v4}, LO/x;->b(I)I

    const/4 v0, 0x0

    throw v0

    :cond_a1
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can\'t have more than "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v5, LO/x;->b:I

    const-string v3, " custom actions for one widget"

    invoke-static {v1, v2, v3}, Lq/q;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a2
    move/from16 v11, p1

    goto :goto_50

    :goto_51
    invoke-static {v0, v3}, Lh1/J;->d(Lo1/o;Landroid/content/res/Resources;)Z

    move-result v3

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1c

    if-lt v4, v5, :cond_a3

    invoke-static {v1, v3}, LI0/h;->v(Landroid/view/accessibility/AccessibilityNodeInfo;Z)V

    goto :goto_52

    :cond_a3
    const/4 v4, 0x1

    invoke-virtual {v7, v4, v3}, LW1/e;->f(IZ)V

    :goto_52
    iget-object v3, v2, Lh1/B;->E:LO/w;

    invoke-virtual {v3, v11}, LO/w;->d(I)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_a5

    invoke-virtual/range {v19 .. v19}, Lh1/v;->getAndroidViewsHandler$ui_release()Lh1/b0;

    move-result-object v4

    invoke-static {v4, v3}, Lh1/J;->s(Lh1/b0;I)LG1/n;

    move-result-object v4

    if-eqz v4, :cond_a4

    invoke-virtual {v1, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setTraversalBefore(Landroid/view/View;)V

    move-object/from16 v4, v19

    goto :goto_53

    :cond_a4
    move-object/from16 v4, v19

    invoke-virtual {v1, v4, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setTraversalBefore(Landroid/view/View;I)V

    :goto_53
    iget-object v3, v2, Lh1/B;->G:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v2, v11, v7, v3, v5}, Lh1/B;->e(ILW1/e;Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_54

    :cond_a5
    move-object/from16 v4, v19

    :goto_54
    iget-object v3, v2, Lh1/B;->F:LO/w;

    invoke-virtual {v3, v11}, LO/w;->d(I)I

    move-result v3

    const/4 v5, -0x1

    if-eq v3, v5, :cond_a6

    invoke-virtual {v4}, Lh1/v;->getAndroidViewsHandler$ui_release()Lh1/b0;

    move-result-object v4

    invoke-static {v4, v3}, Lh1/J;->s(Lh1/b0;I)LG1/n;

    move-result-object v3

    if-eqz v3, :cond_a6

    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setTraversalAfter(Landroid/view/View;)V

    iget-object v1, v2, Lh1/B;->H:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v2, v11, v7, v1, v3}, Lh1/B;->e(ILW1/e;Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_a6
    invoke-virtual {v0}, Lo1/o;->m()Lo1/j;

    move-result-object v0

    sget-object v1, Lo1/u;->b:Lo1/w;

    invoke-static {v0, v1}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_a7

    invoke-virtual {v7, v0}, LW1/e;->g(Ljava/lang/String;)V

    :cond_a7
    move-object v5, v7

    :goto_55
    iget-boolean v0, v2, Lh1/B;->r:Z

    if-eqz v0, :cond_a9

    iget v0, v2, Lh1/B;->n:I

    if-ne v11, v0, :cond_a8

    iput-object v5, v2, Lh1/B;->p:LW1/e;

    :cond_a8
    iget v0, v2, Lh1/B;->o:I

    if-ne v11, v0, :cond_a9

    iput-object v5, v2, Lh1/B;->q:LW1/e;

    :cond_a9
    return-object v5

    :cond_aa
    move v11, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "semanticsNode "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " has null parent"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ld1/a;->c(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0
.end method

.method public final m(I)LW1/e;
    .locals 2

    const/4 v0, 0x1

    iget-object v1, p0, Lh1/y;->K:Lh1/B;

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    iget p1, v1, Lh1/B;->n:I

    invoke-virtual {p0, p1}, Lh1/y;->e(I)LW1/e;

    move-result-object p1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unknown focus type: "

    invoke-static {p1, v1}, Lk/A;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget p1, v1, Lh1/B;->o:I

    const/high16 v0, -0x80000000

    if-ne p1, v0, :cond_2

    const/4 p1, 0x0

    goto :goto_0

    :cond_2
    invoke-virtual {p0, p1}, Lh1/y;->e(I)LW1/e;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public final q(IILandroid/os/Bundle;)Z
    .locals 20

    move/from16 v0, p1

    move/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p0

    iget-object v4, v3, Lh1/y;->K:Lh1/B;

    invoke-virtual {v4}, Lh1/B;->o()LO/m;

    move-result-object v5

    invoke-virtual {v5, v0}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lo1/p;

    const/4 v6, 0x0

    if-eqz v5, :cond_86

    iget-object v5, v5, Lo1/p;->a:Lo1/o;

    if-nez v5, :cond_0

    goto/16 :goto_41

    :cond_0
    sget-object v7, Lo1/t;->m:Lo1/w;

    iget-object v8, v5, Lo1/o;->d:Lo1/j;

    iget-object v9, v8, Lo1/j;->I:LO/L;

    invoke-virtual {v9, v7}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_1

    const/4 v7, 0x0

    :cond_1
    sget-object v11, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v7, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v4}, Lh1/B;->r()Z

    move-result v7

    if-nez v7, :cond_2

    goto/16 :goto_41

    :cond_2
    const/4 v15, 0x1

    const/16 v13, 0x40

    const/high16 v14, -0x80000000

    iget-object v7, v4, Lh1/B;->d:Lh1/v;

    if-eq v1, v13, :cond_83

    const/16 v13, 0x80

    if-eq v1, v13, :cond_82

    const/16 v14, 0x200

    const/4 v13, 0x2

    const/16 v10, 0x100

    iget v12, v5, Lo1/o;->g:I

    if-eq v1, v10, :cond_64

    if-eq v1, v14, :cond_64

    const/16 v8, 0x4000

    if-eq v1, v8, :cond_62

    const/high16 v8, 0x20000

    if-eq v1, v8, :cond_5e

    invoke-static {v5}, Lh1/J;->a(Lo1/o;)Z

    move-result v8

    if-nez v8, :cond_3

    goto/16 :goto_41

    :cond_3
    if-eq v1, v15, :cond_5b

    if-eq v1, v13, :cond_59

    sparse-switch v1, :sswitch_data_0

    packed-switch v1, :pswitch_data_0

    packed-switch v1, :pswitch_data_1

    iget-object v2, v4, Lh1/B;->u:LO/W;

    invoke-virtual {v2, v0}, LO/W;->c(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LO/W;

    if-eqz v0, :cond_86

    invoke-virtual {v0, v1}, LO/W;->c(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    if-nez v0, :cond_4

    goto/16 :goto_41

    :cond_4
    sget-object v0, Lo1/i;->w:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_5

    const/4 v10, 0x0

    goto :goto_0

    :cond_5
    move-object v10, v0

    :goto_0
    check-cast v10, Ljava/util/List;

    if-nez v10, :cond_6

    goto/16 :goto_41

    :cond_6
    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v0

    if-gtz v0, :cond_7

    goto/16 :goto_41

    :cond_7
    invoke-interface {v10, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :pswitch_0
    sget-object v0, Lo1/i;->A:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v10, 0x0

    goto :goto_1

    :cond_8
    move-object v10, v0

    :goto_1
    check-cast v10, Lo1/a;

    if-eqz v10, :cond_86

    iget-object v0, v10, Lo1/a;->b:Lx4/c;

    check-cast v0, LK4/a;

    if-eqz v0, :cond_86

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :pswitch_1
    sget-object v0, Lo1/i;->y:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_9

    const/4 v10, 0x0

    goto :goto_2

    :cond_9
    move-object v10, v0

    :goto_2
    check-cast v10, Lo1/a;

    if-eqz v10, :cond_86

    iget-object v0, v10, Lo1/a;->b:Lx4/c;

    check-cast v0, LK4/a;

    if-eqz v0, :cond_86

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :pswitch_2
    sget-object v0, Lo1/i;->z:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v10, 0x0

    goto :goto_3

    :cond_a
    move-object v10, v0

    :goto_3
    check-cast v10, Lo1/a;

    if-eqz v10, :cond_86

    iget-object v0, v10, Lo1/a;->b:Lx4/c;

    check-cast v0, LK4/a;

    if-eqz v0, :cond_86

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :pswitch_3
    sget-object v0, Lo1/i;->x:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_b

    const/4 v10, 0x0

    goto :goto_4

    :cond_b
    move-object v10, v0

    :goto_4
    check-cast v10, Lo1/a;

    if-eqz v10, :cond_86

    iget-object v0, v10, Lo1/a;->b:Lx4/c;

    check-cast v0, LK4/a;

    if-eqz v0, :cond_86

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :sswitch_0
    sget-object v0, Lo1/i;->o:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_c

    const/4 v10, 0x0

    goto :goto_5

    :cond_c
    move-object v10, v0

    :goto_5
    check-cast v10, Lo1/a;

    if-eqz v10, :cond_86

    iget-object v0, v10, Lo1/a;->b:Lx4/c;

    check-cast v0, LK4/a;

    if-eqz v0, :cond_86

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :sswitch_1
    if-eqz v2, :cond_86

    const-string v0, "android.view.accessibility.action.ARGUMENT_PROGRESS_VALUE"

    invoke-virtual {v2, v0}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    goto/16 :goto_41

    :cond_d
    sget-object v1, Lo1/i;->h:Lo1/w;

    invoke-virtual {v9, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_e

    const/4 v10, 0x0

    goto :goto_6

    :cond_e
    move-object v10, v1

    :goto_6
    check-cast v10, Lo1/a;

    if-eqz v10, :cond_86

    iget-object v1, v10, Lo1/a;->b:Lx4/c;

    check-cast v1, LK4/c;

    if-eqz v1, :cond_86

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :sswitch_2
    invoke-virtual {v5}, Lo1/o;->l()Lo1/o;

    move-result-object v0

    if-eqz v0, :cond_10

    iget-object v1, v0, Lo1/o;->d:Lo1/j;

    sget-object v2, Lo1/i;->d:Lo1/w;

    iget-object v1, v1, Lo1/j;->I:LO/L;

    invoke-virtual {v1, v2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_f

    const/4 v1, 0x0

    :cond_f
    check-cast v1, Lo1/a;

    goto :goto_7

    :cond_10
    const/4 v1, 0x0

    :goto_7
    if-eqz v0, :cond_13

    if-eqz v1, :cond_11

    goto :goto_8

    :cond_11
    invoke-virtual {v0}, Lo1/o;->l()Lo1/o;

    move-result-object v0

    if-eqz v0, :cond_10

    iget-object v1, v0, Lo1/o;->d:Lo1/j;

    sget-object v2, Lo1/i;->d:Lo1/w;

    iget-object v1, v1, Lo1/j;->I:LO/L;

    invoke-virtual {v1, v2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_12

    const/4 v1, 0x0

    :cond_12
    check-cast v1, Lo1/a;

    goto :goto_7

    :cond_13
    :goto_8
    if-nez v0, :cond_14

    invoke-virtual {v5}, Lo1/o;->g()LN0/c;

    move-result-object v0

    new-instance v1, Landroid/graphics/Rect;

    iget v2, v0, LN0/c;->a:F

    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-float v2, v4

    float-to-int v2, v2

    iget v4, v0, LN0/c;->b:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-float v4, v4

    float-to-int v4, v4

    iget v5, v0, LN0/c;->c:F

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-float v5, v5

    invoke-static {v5}, LM4/a;->f(F)I

    move-result v5

    iget v0, v0, LN0/c;->d:F

    float-to-double v8, v0

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-float v0, v8

    invoke-static {v0}, LM4/a;->f(F)I

    move-result v0

    invoke-direct {v1, v2, v4, v5, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v7, v1}, Landroid/view/View;->requestRectangleOnScreen(Landroid/graphics/Rect;)Z

    move-result v6

    goto/16 :goto_41

    :cond_14
    iget-object v2, v0, Lo1/o;->c:Lg1/I;

    iget-object v4, v2, Lg1/I;->m0:Lg1/f0;

    iget-object v4, v4, Lg1/f0;->c:Lg1/u;

    invoke-static {v4}, Le1/d0;->e(Le1/v;)LN0/c;

    move-result-object v4

    iget-object v2, v2, Lg1/I;->m0:Lg1/f0;

    iget-object v2, v2, Lg1/f0;->c:Lg1/u;

    invoke-virtual {v2}, Lg1/j0;->Z()Le1/v;

    move-result-object v2

    const-wide/16 v9, 0x0

    if-eqz v2, :cond_15

    check-cast v2, Lg1/j0;

    invoke-virtual {v2, v9, v10}, Lg1/j0;->j0(J)J

    move-result-wide v11

    goto :goto_9

    :cond_15
    move-wide v11, v9

    :goto_9
    invoke-virtual {v4, v11, v12}, LN0/c;->i(J)LN0/c;

    move-result-object v2

    invoke-virtual {v5}, Lo1/o;->d()Lg1/j0;

    move-result-object v4

    if-eqz v4, :cond_17

    invoke-virtual {v4}, Lg1/j0;->t1()LH0/p;

    move-result-object v7

    iget-boolean v7, v7, LH0/p;->V:Z

    if-eqz v7, :cond_16

    goto :goto_a

    :cond_16
    const/4 v4, 0x0

    :goto_a
    if-eqz v4, :cond_17

    invoke-virtual {v4, v9, v10}, Lg1/j0;->j0(J)J

    move-result-wide v11

    goto :goto_b

    :cond_17
    move-wide v11, v9

    :goto_b
    invoke-virtual {v5}, Lo1/o;->d()Lg1/j0;

    move-result-object v4

    if-eqz v4, :cond_18

    iget-wide v9, v4, Le1/X;->K:J

    :cond_18
    invoke-static {v9, v10}, LO3/C;->a(J)J

    move-result-wide v9

    invoke-static {v11, v12, v9, v10}, LO3/Y2;->a(JJ)LN0/c;

    move-result-object v4

    sget-object v7, Lo1/t;->s:Lo1/w;

    iget-object v0, v0, Lo1/o;->d:Lo1/j;

    iget-object v0, v0, Lo1/j;->I:LO/L;

    invoke-virtual {v0, v7}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_19

    const/4 v7, 0x0

    :cond_19
    check-cast v7, Lo1/h;

    sget-object v9, Lo1/t;->t:Lo1/w;

    invoke-virtual {v0, v9}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1a

    const/4 v10, 0x0

    goto :goto_c

    :cond_1a
    move-object v10, v0

    :goto_c
    check-cast v10, Lo1/h;

    iget v0, v4, LN0/c;->a:F

    iget v9, v2, LN0/c;->a:F

    sub-float/2addr v0, v9

    iget v9, v4, LN0/c;->c:F

    iget v11, v2, LN0/c;->c:F

    sub-float/2addr v9, v11

    invoke-static {v0}, Ljava/lang/Math;->signum(F)F

    move-result v11

    invoke-static {v9}, Ljava/lang/Math;->signum(F)F

    move-result v12

    cmpg-float v11, v11, v12

    if-nez v11, :cond_1c

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v11

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v12

    cmpg-float v11, v11, v12

    if-gez v11, :cond_1b

    goto :goto_d

    :cond_1b
    move v0, v9

    goto :goto_d

    :cond_1c
    const/4 v0, 0x0

    :goto_d
    if-eqz v7, :cond_1d

    iget-boolean v7, v7, Lo1/h;->c:Z

    if-ne v7, v15, :cond_1d

    neg-float v0, v0

    :cond_1d
    invoke-static {v5}, Lh1/J;->c(Lo1/o;)Z

    move-result v5

    if-eqz v5, :cond_1e

    neg-float v0, v0

    :cond_1e
    iget v5, v4, LN0/c;->b:F

    iget v7, v2, LN0/c;->b:F

    sub-float/2addr v5, v7

    iget v4, v4, LN0/c;->d:F

    iget v2, v2, LN0/c;->d:F

    sub-float/2addr v4, v2

    invoke-static {v5}, Ljava/lang/Math;->signum(F)F

    move-result v2

    invoke-static {v4}, Ljava/lang/Math;->signum(F)F

    move-result v7

    cmpg-float v2, v2, v7

    if-nez v2, :cond_20

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v7

    cmpg-float v2, v2, v7

    if-gez v2, :cond_1f

    move v8, v5

    goto :goto_e

    :cond_1f
    move v8, v4

    goto :goto_e

    :cond_20
    const/4 v8, 0x0

    :goto_e
    if-eqz v10, :cond_21

    iget-boolean v2, v10, Lo1/h;->c:Z

    if-ne v2, v15, :cond_21

    neg-float v8, v8

    :cond_21
    if-eqz v1, :cond_86

    iget-object v1, v1, Lo1/a;->b:Lx4/c;

    check-cast v1, LK4/e;

    if-eqz v1, :cond_86

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v1, v0, v2}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-ne v0, v15, :cond_86

    :goto_f
    move v6, v15

    goto/16 :goto_41

    :sswitch_3
    if-eqz v2, :cond_22

    const-string v0, "ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE"

    invoke-virtual {v2, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_10

    :cond_22
    const/4 v0, 0x0

    :goto_10
    sget-object v1, Lo1/i;->j:Lo1/w;

    invoke-virtual {v9, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_23

    const/4 v10, 0x0

    goto :goto_11

    :cond_23
    move-object v10, v1

    :goto_11
    check-cast v10, Lo1/a;

    if-eqz v10, :cond_86

    iget-object v1, v10, Lo1/a;->b:Lx4/c;

    check-cast v1, LK4/c;

    if-eqz v1, :cond_86

    new-instance v2, Lr1/g;

    if-nez v0, :cond_24

    const-string v0, ""

    :cond_24
    invoke-direct {v2, v0}, Lr1/g;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :sswitch_4
    sget-object v0, Lo1/i;->u:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_25

    const/4 v10, 0x0

    goto :goto_12

    :cond_25
    move-object v10, v0

    :goto_12
    check-cast v10, Lo1/a;

    if-eqz v10, :cond_86

    iget-object v0, v10, Lo1/a;->b:Lx4/c;

    check-cast v0, LK4/a;

    if-eqz v0, :cond_86

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :sswitch_5
    sget-object v0, Lo1/i;->t:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_26

    const/4 v10, 0x0

    goto :goto_13

    :cond_26
    move-object v10, v0

    :goto_13
    check-cast v10, Lo1/a;

    if-eqz v10, :cond_86

    iget-object v0, v10, Lo1/a;->b:Lx4/c;

    check-cast v0, LK4/a;

    if-eqz v0, :cond_86

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :sswitch_6
    sget-object v0, Lo1/i;->s:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_27

    const/4 v10, 0x0

    goto :goto_14

    :cond_27
    move-object v10, v0

    :goto_14
    check-cast v10, Lo1/a;

    if-eqz v10, :cond_86

    iget-object v0, v10, Lo1/a;->b:Lx4/c;

    check-cast v0, LK4/a;

    if-eqz v0, :cond_86

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :sswitch_7
    sget-object v0, Lo1/i;->q:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_28

    const/4 v10, 0x0

    goto :goto_15

    :cond_28
    move-object v10, v0

    :goto_15
    check-cast v10, Lo1/a;

    if-eqz v10, :cond_86

    iget-object v0, v10, Lo1/a;->b:Lx4/c;

    check-cast v0, LK4/a;

    if-eqz v0, :cond_86

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :sswitch_8
    sget-object v0, Lo1/i;->r:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_29

    const/4 v10, 0x0

    goto :goto_16

    :cond_29
    move-object v10, v0

    :goto_16
    check-cast v10, Lo1/a;

    if-eqz v10, :cond_86

    iget-object v0, v10, Lo1/a;->b:Lx4/c;

    check-cast v0, LK4/a;

    if-eqz v0, :cond_86

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :pswitch_4
    :sswitch_9
    const/16 v0, 0x1000

    if-ne v1, v0, :cond_2a

    move v0, v15

    goto :goto_17

    :cond_2a
    move v0, v6

    :goto_17
    const/16 v2, 0x2000

    if-ne v1, v2, :cond_2b

    move v2, v15

    goto :goto_18

    :cond_2b
    move v2, v6

    :goto_18
    const v4, 0x1020039

    if-ne v1, v4, :cond_2c

    move v4, v15

    goto :goto_19

    :cond_2c
    move v4, v6

    :goto_19
    const v7, 0x102003b

    if-ne v1, v7, :cond_2d

    move v7, v15

    goto :goto_1a

    :cond_2d
    move v7, v6

    :goto_1a
    const v10, 0x1020038

    if-ne v1, v10, :cond_2e

    move v10, v15

    goto :goto_1b

    :cond_2e
    move v10, v6

    :goto_1b
    const v11, 0x102003a

    if-ne v1, v11, :cond_2f

    move v1, v15

    goto :goto_1c

    :cond_2f
    move v1, v6

    :goto_1c
    if-nez v4, :cond_31

    if-nez v7, :cond_31

    if-nez v0, :cond_31

    if-eqz v2, :cond_30

    goto :goto_1d

    :cond_30
    move v11, v6

    goto :goto_1e

    :cond_31
    :goto_1d
    move v11, v15

    :goto_1e
    if-nez v10, :cond_33

    if-nez v1, :cond_33

    if-nez v0, :cond_33

    if-eqz v2, :cond_32

    goto :goto_1f

    :cond_32
    move v1, v6

    goto :goto_20

    :cond_33
    :goto_1f
    move v1, v15

    :goto_20
    if-nez v0, :cond_34

    if-eqz v2, :cond_39

    :cond_34
    sget-object v0, Lo1/t;->c:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_35

    const/4 v0, 0x0

    :cond_35
    check-cast v0, Lo1/f;

    sget-object v12, Lo1/i;->h:Lo1/w;

    invoke-virtual {v9, v12}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-nez v12, :cond_36

    const/4 v12, 0x0

    :cond_36
    check-cast v12, Lo1/a;

    if-eqz v0, :cond_39

    if-eqz v12, :cond_39

    iget-object v1, v0, Lo1/f;->b:LP4/a;

    iget v4, v1, LP4/a;->J:F

    iget v1, v1, LP4/a;->I:F

    invoke-static {v4, v1}, LO3/y3;->a(FF)F

    move-result v5

    invoke-static {v1, v4}, LO3/y3;->b(FF)F

    move-result v1

    iget v4, v0, Lo1/f;->c:I

    if-lez v4, :cond_37

    sub-float/2addr v5, v1

    add-int/2addr v4, v15

    int-to-float v1, v4

    :goto_21
    div-float/2addr v5, v1

    goto :goto_22

    :cond_37
    sub-float/2addr v5, v1

    const/16 v1, 0x14

    int-to-float v1, v1

    goto :goto_21

    :goto_22
    if-eqz v2, :cond_38

    neg-float v5, v5

    :cond_38
    iget-object v1, v12, Lo1/a;->b:Lx4/c;

    check-cast v1, LK4/c;

    if-eqz v1, :cond_86

    iget v0, v0, Lo1/f;->a:F

    add-float/2addr v0, v5

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :cond_39
    iget-object v0, v5, Lo1/o;->c:Lg1/I;

    iget-object v0, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->c:Lg1/u;

    invoke-static {v0}, Le1/d0;->e(Le1/v;)LN0/c;

    move-result-object v0

    invoke-virtual {v0}, LN0/c;->c()J

    move-result-wide v12

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v14, Lo1/i;->B:Lo1/w;

    invoke-virtual {v9, v14}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    if-nez v14, :cond_3a

    const/4 v14, 0x0

    :cond_3a
    check-cast v14, Lo1/a;

    if-eqz v14, :cond_3b

    iget-object v14, v14, Lo1/a;->b:Lx4/c;

    check-cast v14, LK4/c;

    if-eqz v14, :cond_3b

    invoke-interface {v14, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Boolean;

    invoke-virtual {v14}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v14

    if-eqz v14, :cond_3b

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    goto :goto_23

    :cond_3b
    const/4 v0, 0x0

    :goto_23
    sget-object v14, Lo1/i;->d:Lo1/w;

    invoke-virtual {v9, v14}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    if-nez v14, :cond_3c

    const/4 v14, 0x0

    :cond_3c
    check-cast v14, Lo1/a;

    if-nez v14, :cond_3d

    goto/16 :goto_41

    :cond_3d
    sget-object v15, Lo1/t;->s:Lo1/w;

    invoke-virtual {v9, v15}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    if-nez v15, :cond_3e

    const/4 v15, 0x0

    :cond_3e
    check-cast v15, Lo1/h;

    iget-object v14, v14, Lo1/a;->b:Lx4/c;

    if-eqz v15, :cond_4b

    if-eqz v11, :cond_4b

    if-eqz v0, :cond_3f

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v11

    move-object/from16 v19, v9

    goto :goto_24

    :cond_3f
    const/16 v11, 0x20

    move-object/from16 v19, v9

    shr-long v8, v12, v11

    long-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    :goto_24
    if-nez v4, :cond_40

    if-eqz v2, :cond_41

    :cond_40
    neg-float v11, v11

    :cond_41
    iget-boolean v8, v15, Lo1/h;->c:Z

    if-eqz v8, :cond_42

    neg-float v11, v11

    :cond_42
    invoke-static {v5}, Lh1/J;->c(Lo1/o;)Z

    move-result v5

    if-eqz v5, :cond_44

    if-nez v4, :cond_43

    if-eqz v7, :cond_44

    :cond_43
    neg-float v11, v11

    :cond_44
    invoke-static {v15, v11}, Lh1/B;->t(Lo1/h;F)Z

    move-result v4

    if-eqz v4, :cond_4a

    sget-object v0, Lo1/i;->y:Lo1/w;

    move-object/from16 v9, v19

    invoke-virtual {v9, v0}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_45

    sget-object v1, Lo1/i;->A:Lo1/w;

    invoke-virtual {v9, v1}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_46

    :cond_45
    const/4 v1, 0x0

    goto :goto_25

    :cond_46
    check-cast v14, LK4/e;

    if-eqz v14, :cond_86

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v14, v0, v1}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :goto_25
    cmpl-float v1, v11, v1

    if-lez v1, :cond_48

    sget-object v0, Lo1/i;->A:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_47

    const/4 v10, 0x0

    goto :goto_26

    :cond_47
    move-object v10, v0

    :goto_26
    check-cast v10, Lo1/a;

    goto :goto_28

    :cond_48
    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_49

    const/4 v10, 0x0

    goto :goto_27

    :cond_49
    move-object v10, v0

    :goto_27
    check-cast v10, Lo1/a;

    :goto_28
    if-eqz v10, :cond_86

    iget-object v0, v10, Lo1/a;->b:Lx4/c;

    check-cast v0, LK4/a;

    if-eqz v0, :cond_86

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :cond_4a
    move-object/from16 v9, v19

    :cond_4b
    sget-object v4, Lo1/t;->t:Lo1/w;

    invoke-virtual {v9, v4}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_4c

    const/4 v4, 0x0

    :cond_4c
    check-cast v4, Lo1/h;

    if-eqz v4, :cond_86

    if-eqz v1, :cond_86

    if-eqz v0, :cond_4d

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_29

    :cond_4d
    const-wide v0, 0xffffffffL

    and-long/2addr v0, v12

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    :goto_29
    if-nez v10, :cond_4e

    if-eqz v2, :cond_4f

    :cond_4e
    neg-float v0, v0

    :cond_4f
    iget-boolean v1, v4, Lo1/h;->c:Z

    if-eqz v1, :cond_50

    neg-float v0, v0

    :cond_50
    invoke-static {v4, v0}, Lh1/B;->t(Lo1/h;F)Z

    move-result v1

    if-eqz v1, :cond_86

    sget-object v1, Lo1/i;->x:Lo1/w;

    invoke-virtual {v9, v1}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_51

    sget-object v2, Lo1/i;->z:Lo1/w;

    invoke-virtual {v9, v2}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_52

    :cond_51
    const/4 v2, 0x0

    goto :goto_2a

    :cond_52
    check-cast v14, LK4/e;

    if-eqz v14, :cond_86

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v14, v1, v0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :goto_2a
    cmpl-float v0, v0, v2

    if-lez v0, :cond_54

    sget-object v0, Lo1/i;->z:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_53

    const/4 v10, 0x0

    goto :goto_2b

    :cond_53
    move-object v10, v0

    :goto_2b
    check-cast v10, Lo1/a;

    goto :goto_2d

    :cond_54
    invoke-virtual {v9, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_55

    const/4 v10, 0x0

    goto :goto_2c

    :cond_55
    move-object v10, v0

    :goto_2c
    check-cast v10, Lo1/a;

    :goto_2d
    if-eqz v10, :cond_86

    iget-object v0, v10, Lo1/a;->b:Lx4/c;

    check-cast v0, LK4/a;

    if-eqz v0, :cond_86

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :sswitch_a
    sget-object v0, Lo1/i;->c:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_56

    const/4 v10, 0x0

    goto :goto_2e

    :cond_56
    move-object v10, v0

    :goto_2e
    check-cast v10, Lo1/a;

    if-eqz v10, :cond_86

    iget-object v0, v10, Lo1/a;->b:Lx4/c;

    check-cast v0, LK4/a;

    if-eqz v0, :cond_86

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :sswitch_b
    sget-object v1, Lo1/i;->b:Lo1/w;

    invoke-virtual {v9, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_57

    const/4 v1, 0x0

    :cond_57
    check-cast v1, Lo1/a;

    if-eqz v1, :cond_58

    iget-object v1, v1, Lo1/a;->b:Lx4/c;

    check-cast v1, LK4/a;

    if-eqz v1, :cond_58

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    move-object/from16 v16, v1

    const/4 v1, 0x0

    const/16 v2, 0xc

    goto :goto_2f

    :cond_58
    const/4 v1, 0x0

    const/16 v2, 0xc

    const/16 v16, 0x0

    :goto_2f
    invoke-static {v4, v0, v15, v1, v2}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    if-eqz v16, :cond_86

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :cond_59
    sget-object v0, Lo1/t;->k:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_5a

    const/4 v10, 0x0

    goto :goto_30

    :cond_5a
    move-object v10, v0

    :goto_30
    invoke-static {v10, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_86

    invoke-virtual {v7}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    check-cast v0, LM0/m;

    const/16 v1, 0x8

    invoke-virtual {v0, v1, v6, v15}, LM0/m;->b(IZZ)Z

    goto/16 :goto_f

    :cond_5b
    invoke-virtual {v7}, Landroid/view/View;->isInTouchMode()Z

    move-result v0

    if-eqz v0, :cond_5c

    invoke-virtual {v7}, Landroid/view/View;->requestFocusFromTouch()Z

    :cond_5c
    sget-object v0, Lo1/i;->v:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_5d

    const/4 v10, 0x0

    goto :goto_31

    :cond_5d
    move-object v10, v0

    :goto_31
    check-cast v10, Lo1/a;

    if-eqz v10, :cond_86

    iget-object v0, v10, Lo1/a;->b:Lx4/c;

    check-cast v0, LK4/a;

    if-eqz v0, :cond_86

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :cond_5e
    if-eqz v2, :cond_5f

    const-string v0, "ACTION_ARGUMENT_SELECTION_START_INT"

    const/4 v1, -0x1

    invoke-virtual {v2, v0, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v18

    move/from16 v0, v18

    goto :goto_32

    :cond_5f
    const/4 v1, -0x1

    move v0, v1

    :goto_32
    if-eqz v2, :cond_60

    const-string v7, "ACTION_ARGUMENT_SELECTION_END_INT"

    invoke-virtual {v2, v7, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    goto :goto_33

    :cond_60
    const/4 v1, -0x1

    :goto_33
    invoke-virtual {v4, v5, v0, v1, v6}, Lh1/B;->G(Lo1/o;IIZ)Z

    move-result v0

    if-eqz v0, :cond_61

    invoke-virtual {v4, v12}, Lh1/B;->w(I)I

    move-result v1

    const/4 v2, 0x0

    const/16 v5, 0xc

    invoke-static {v4, v1, v6, v2, v5}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    :cond_61
    move v6, v0

    goto/16 :goto_41

    :cond_62
    sget-object v0, Lo1/i;->p:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_63

    const/4 v10, 0x0

    goto :goto_34

    :cond_63
    move-object v10, v0

    :goto_34
    check-cast v10, Lo1/a;

    if-eqz v10, :cond_86

    iget-object v0, v10, Lo1/a;->b:Lx4/c;

    check-cast v0, LK4/a;

    if-eqz v0, :cond_86

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto/16 :goto_41

    :cond_64
    if-eqz v2, :cond_86

    const-string v0, "ACTION_ARGUMENT_MOVEMENT_GRANULARITY_INT"

    invoke-virtual {v2, v0}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v11, "ACTION_ARGUMENT_EXTEND_SELECTION_BOOLEAN"

    invoke-virtual {v2, v11}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    if-ne v1, v10, :cond_65

    move v1, v15

    goto :goto_35

    :cond_65
    move v1, v6

    :goto_35
    iget-object v11, v4, Lh1/B;->x:Ljava/lang/Integer;

    if-nez v11, :cond_66

    :goto_36
    const/4 v11, -0x1

    goto :goto_37

    :cond_66
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    if-eq v12, v11, :cond_67

    goto :goto_36

    :goto_37
    iput v11, v4, Lh1/B;->w:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iput-object v11, v4, Lh1/B;->x:Ljava/lang/Integer;

    :cond_67
    invoke-static {v5}, Lh1/B;->p(Lo1/o;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_86

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_68

    goto/16 :goto_41

    :cond_68
    invoke-static {v5}, Lh1/B;->p(Lo1/o;)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_6a

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v17

    if-nez v17, :cond_69

    goto :goto_38

    :cond_69
    if-eq v0, v15, :cond_75

    if-eq v0, v13, :cond_73

    const/4 v7, 0x4

    if-eq v0, v7, :cond_6d

    const/16 v13, 0x8

    if-eq v0, v13, :cond_6b

    const/16 v13, 0x10

    if-eq v0, v13, :cond_6d

    :cond_6a
    :goto_38
    const/4 v7, 0x0

    goto/16 :goto_39

    :cond_6b
    sget-object v7, Lh1/d;->c:Lh1/d;

    if-nez v7, :cond_6c

    new-instance v7, Lh1/d;

    invoke-direct {v7}, La2/g;-><init>()V

    sput-object v7, Lh1/d;->c:Lh1/d;

    :cond_6c
    sget-object v7, Lh1/d;->c:Lh1/d;

    const-string v8, "null cannot be cast to non-null type androidx.compose.ui.platform.AccessibilityIterators.ParagraphTextSegmentIterator"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v12, v7, La2/g;->a:Ljava/lang/Object;

    goto/16 :goto_39

    :cond_6d
    sget-object v13, Lo1/i;->a:Lo1/w;

    invoke-virtual {v9, v13}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_6e

    goto :goto_38

    :cond_6e
    invoke-static {v8}, Lh1/J;->n(Lo1/j;)Lr1/J;

    move-result-object v8

    if-nez v8, :cond_6f

    goto :goto_38

    :cond_6f
    if-ne v0, v7, :cond_71

    sget-object v7, Lh1/b;->g:Lh1/b;

    if-nez v7, :cond_70

    new-instance v7, Lh1/b;

    const/4 v13, 0x2

    invoke-direct {v7, v13}, Lh1/b;-><init>(I)V

    sput-object v7, Lh1/b;->g:Lh1/b;

    :cond_70
    sget-object v7, Lh1/b;->g:Lh1/b;

    const-string v13, "null cannot be cast to non-null type androidx.compose.ui.platform.AccessibilityIterators.LineTextSegmentIterator"

    invoke-static {v7, v13}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v12, v7, La2/g;->a:Ljava/lang/Object;

    iput-object v8, v7, Lh1/b;->d:Ljava/lang/Object;

    goto :goto_39

    :cond_71
    sget-object v7, Lh1/c;->e:Lh1/c;

    if-nez v7, :cond_72

    new-instance v7, Lh1/c;

    invoke-direct {v7}, La2/g;-><init>()V

    new-instance v13, Landroid/graphics/Rect;

    invoke-direct {v13}, Landroid/graphics/Rect;-><init>()V

    sput-object v7, Lh1/c;->e:Lh1/c;

    :cond_72
    sget-object v7, Lh1/c;->e:Lh1/c;

    const-string v13, "null cannot be cast to non-null type androidx.compose.ui.platform.AccessibilityIterators.PageTextSegmentIterator"

    invoke-static {v7, v13}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v12, v7, La2/g;->a:Ljava/lang/Object;

    iput-object v8, v7, Lh1/c;->c:Lr1/J;

    iput-object v5, v7, Lh1/c;->d:Lo1/o;

    goto :goto_39

    :cond_73
    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v7

    iget-object v7, v7, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    sget-object v8, Lh1/b;->f:Lh1/b;

    if-nez v8, :cond_74

    new-instance v8, Lh1/b;

    const/4 v13, 0x1

    invoke-direct {v8, v13}, Lh1/b;-><init>(I)V

    invoke-static {v7}, Ljava/text/BreakIterator;->getWordInstance(Ljava/util/Locale;)Ljava/text/BreakIterator;

    move-result-object v7

    iput-object v7, v8, Lh1/b;->d:Ljava/lang/Object;

    sput-object v8, Lh1/b;->f:Lh1/b;

    :cond_74
    sget-object v7, Lh1/b;->f:Lh1/b;

    const-string v8, "null cannot be cast to non-null type androidx.compose.ui.platform.AccessibilityIterators.WordTextSegmentIterator"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v12}, Lh1/b;->f(Ljava/lang/String;)V

    goto :goto_39

    :cond_75
    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v7

    iget-object v7, v7, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    sget-object v8, Lh1/b;->e:Lh1/b;

    if-nez v8, :cond_76

    new-instance v8, Lh1/b;

    const/4 v13, 0x0

    invoke-direct {v8, v13}, Lh1/b;-><init>(I)V

    invoke-static {v7}, Ljava/text/BreakIterator;->getCharacterInstance(Ljava/util/Locale;)Ljava/text/BreakIterator;

    move-result-object v7

    iput-object v7, v8, Lh1/b;->d:Ljava/lang/Object;

    sput-object v8, Lh1/b;->e:Lh1/b;

    :cond_76
    sget-object v7, Lh1/b;->e:Lh1/b;

    const-string v8, "null cannot be cast to non-null type androidx.compose.ui.platform.AccessibilityIterators.CharacterTextSegmentIterator"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v12}, Lh1/b;->f(Ljava/lang/String;)V

    :goto_39
    if-nez v7, :cond_77

    goto/16 :goto_41

    :cond_77
    invoke-virtual {v4, v5}, Lh1/B;->m(Lo1/o;)I

    move-result v8

    const/4 v12, -0x1

    if-ne v8, v12, :cond_79

    if-eqz v1, :cond_78

    move v8, v6

    goto :goto_3a

    :cond_78
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v8

    :cond_79
    :goto_3a
    if-eqz v1, :cond_7a

    invoke-virtual {v7, v8}, La2/g;->a(I)[I

    move-result-object v7

    goto :goto_3b

    :cond_7a
    invoke-virtual {v7, v8}, La2/g;->d(I)[I

    move-result-object v7

    :goto_3b
    if-nez v7, :cond_7b

    goto/16 :goto_41

    :cond_7b
    aget v11, v7, v6

    aget v12, v7, v15

    if-eqz v2, :cond_7f

    sget-object v2, Lo1/t;->a:Lo1/w;

    invoke-virtual {v9, v2}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7f

    sget-object v2, Lo1/t;->D:Lo1/w;

    invoke-virtual {v9, v2}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7f

    invoke-virtual {v4, v5}, Lh1/B;->n(Lo1/o;)I

    move-result v2

    const/4 v6, -0x1

    if-ne v2, v6, :cond_7d

    if-eqz v1, :cond_7c

    move v2, v11

    goto :goto_3c

    :cond_7c
    move v2, v12

    :cond_7d
    :goto_3c
    if-eqz v1, :cond_7e

    move v6, v12

    goto :goto_3e

    :cond_7e
    move v6, v11

    goto :goto_3e

    :cond_7f
    if-eqz v1, :cond_80

    move v2, v12

    goto :goto_3d

    :cond_80
    move v2, v11

    :goto_3d
    move v6, v2

    :goto_3e
    if-eqz v1, :cond_81

    move v9, v10

    goto :goto_3f

    :cond_81
    move v9, v14

    :goto_3f
    new-instance v1, LY/C;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v13

    move-object v7, v1

    move-object v8, v5

    move v10, v0

    invoke-direct/range {v7 .. v14}, LY/C;-><init>(Lo1/o;IIIIJ)V

    iput-object v1, v4, Lh1/B;->B:LY/C;

    invoke-virtual {v4, v5, v2, v6, v15}, Lh1/B;->G(Lo1/o;IIZ)Z

    goto/16 :goto_f

    :cond_82
    iget v1, v4, Lh1/B;->n:I

    if-ne v1, v0, :cond_86

    iput v14, v4, Lh1/B;->n:I

    const/4 v1, 0x0

    iput-object v1, v4, Lh1/B;->p:LW1/e;

    invoke-virtual {v7}, Landroid/view/View;->invalidate()V

    const/high16 v2, 0x10000

    const/16 v5, 0xc

    invoke-static {v4, v0, v2, v1, v5}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    goto/16 :goto_f

    :cond_83
    iget-object v1, v4, Lh1/B;->g:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_86

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z

    move-result v1

    if-eqz v1, :cond_86

    iget v1, v4, Lh1/B;->n:I

    if-ne v1, v0, :cond_84

    goto :goto_41

    :cond_84
    const/4 v2, 0x0

    if-eq v1, v14, :cond_85

    const/high16 v5, 0x10000

    const/16 v6, 0xc

    invoke-static {v4, v1, v5, v2, v6}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    goto :goto_40

    :cond_85
    const/16 v6, 0xc

    :goto_40
    iput v0, v4, Lh1/B;->n:I

    invoke-virtual {v7}, Landroid/view/View;->invalidate()V

    const v1, 0x8000

    invoke-static {v4, v0, v1, v2, v6}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    goto/16 :goto_f

    :cond_86
    :goto_41
    return v6

    nop

    :sswitch_data_0
    .sparse-switch
        0x10 -> :sswitch_b
        0x20 -> :sswitch_a
        0x1000 -> :sswitch_9
        0x2000 -> :sswitch_9
        0x8000 -> :sswitch_8
        0x10000 -> :sswitch_7
        0x40000 -> :sswitch_6
        0x80000 -> :sswitch_5
        0x100000 -> :sswitch_4
        0x200000 -> :sswitch_3
        0x1020036 -> :sswitch_2
        0x102003d -> :sswitch_1
        0x1020054 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x1020038
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1020046
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
