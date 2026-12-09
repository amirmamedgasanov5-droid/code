.class public final Lo0/w;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/inputmethod/InputConnection;


# instance fields
.field public final a:Lh4/c;

.field public final b:Z

.field public final c:Lf0/T;

.field public final d:Lq0/Z;

.field public final e:Lh1/O0;

.field public f:I

.field public g:Lw1/u;

.field public h:I

.field public i:Z

.field public final j:Ljava/util/ArrayList;

.field public k:Z


# direct methods
.method public constructor <init>(Lw1/u;Lh4/c;ZLf0/T;Lq0/Z;Lh1/O0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lo0/w;->a:Lh4/c;

    iput-boolean p3, p0, Lo0/w;->b:Z

    iput-object p4, p0, Lo0/w;->c:Lf0/T;

    iput-object p5, p0, Lo0/w;->d:Lq0/Z;

    iput-object p6, p0, Lo0/w;->e:Lh1/O0;

    iput-object p1, p0, Lo0/w;->g:Lw1/u;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lo0/w;->j:Ljava/util/ArrayList;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lo0/w;->k:Z

    return-void
.end method


# virtual methods
.method public final a(Lw1/g;)V
    .locals 1

    iget v0, p0, Lo0/w;->f:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lo0/w;->f:I

    :try_start_0
    iget-object v0, p0, Lo0/w;->j:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Lo0/w;->b()Z

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Lo0/w;->b()Z

    throw p1
.end method

.method public final b()Z
    .locals 3

    iget v0, p0, Lo0/w;->f:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lo0/w;->f:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lo0/w;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Ly4/l;->N(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v1

    iget-object v2, p0, Lo0/w;->a:Lh4/c;

    iget-object v2, v2, Lh4/c;->J:Ljava/lang/Object;

    check-cast v2, Lo0/v;

    iget-object v2, v2, Lo0/v;->c:LK4/c;

    invoke-interface {v2, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_0
    iget v0, p0, Lo0/w;->f:I

    if-lez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final beginBatchEdit()Z
    .locals 2

    iget-boolean v0, p0, Lo0/w;->k:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lo0/w;->f:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lo0/w;->f:I

    return v1

    :cond_0
    return v0
.end method

.method public final c(I)V
    .locals 2

    new-instance v0, Landroid/view/KeyEvent;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p0, v0}, Lo0/w;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    new-instance v0, Landroid/view/KeyEvent;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p0, v0}, Lo0/w;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    return-void
.end method

.method public final clearMetaKeyStates(I)Z
    .locals 0

    iget-boolean p1, p0, Lo0/w;->k:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    :cond_0
    return p1
.end method

.method public final closeConnection()V
    .locals 5

    iget-object v0, p0, Lo0/w;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    iput v0, p0, Lo0/w;->f:I

    iput-boolean v0, p0, Lo0/w;->k:Z

    iget-object v1, p0, Lo0/w;->a:Lh4/c;

    iget-object v1, v1, Lh4/c;->J:Ljava/lang/Object;

    check-cast v1, Lo0/v;

    iget-object v2, v1, Lo0/v;->j:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_0
    if-ge v0, v2, :cond_1

    iget-object v3, v1, Lo0/v;->j:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, p0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public final commitCompletion(Landroid/view/inputmethod/CompletionInfo;)Z
    .locals 0

    iget-boolean p1, p0, Lo0/w;->k:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    :cond_0
    return p1
.end method

.method public final commitContent(Landroid/view/inputmethod/InputContentInfo;ILandroid/os/Bundle;)Z
    .locals 0

    iget-boolean p1, p0, Lo0/w;->k:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    :cond_0
    return p1
.end method

.method public final commitCorrection(Landroid/view/inputmethod/CorrectionInfo;)Z
    .locals 0

    iget-boolean p1, p0, Lo0/w;->k:Z

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lo0/w;->b:Z

    :cond_0
    return p1
.end method

.method public final commitText(Ljava/lang/CharSequence;I)Z
    .locals 2

    iget-boolean v0, p0, Lo0/w;->k:Z

    if-eqz v0, :cond_0

    new-instance v1, Lw1/a;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p2, p1}, Lw1/a;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v1}, Lo0/w;->a(Lw1/g;)V

    :cond_0
    return v0
.end method

.method public final deleteSurroundingText(II)Z
    .locals 1

    iget-boolean v0, p0, Lo0/w;->k:Z

    if-eqz v0, :cond_0

    new-instance v0, Lw1/e;

    invoke-direct {v0, p1, p2}, Lw1/e;-><init>(II)V

    invoke-virtual {p0, v0}, Lo0/w;->a(Lw1/g;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    return v0
.end method

.method public final deleteSurroundingTextInCodePoints(II)Z
    .locals 1

    iget-boolean v0, p0, Lo0/w;->k:Z

    if-eqz v0, :cond_0

    new-instance v0, Lw1/f;

    invoke-direct {v0, p1, p2}, Lw1/f;-><init>(II)V

    invoke-virtual {p0, v0}, Lo0/w;->a(Lw1/g;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    return v0
.end method

.method public final endBatchEdit()Z
    .locals 1

    invoke-virtual {p0}, Lo0/w;->b()Z

    move-result v0

    return v0
.end method

.method public final finishComposingText()Z
    .locals 1

    iget-boolean v0, p0, Lo0/w;->k:Z

    if-eqz v0, :cond_0

    new-instance v0, Lw1/i;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0, v0}, Lo0/w;->a(Lw1/g;)V

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public final getCursorCapsMode(I)I
    .locals 4

    iget-object v0, p0, Lo0/w;->g:Lw1/u;

    iget-object v1, v0, Lw1/u;->a:Lr1/g;

    iget-object v1, v1, Lr1/g;->J:Ljava/lang/String;

    iget-wide v2, v0, Lw1/u;->b:J

    invoke-static {v2, v3}, Lr1/M;->f(J)I

    move-result v0

    invoke-static {v1, v0, p1}, Landroid/text/TextUtils;->getCapsMode(Ljava/lang/CharSequence;II)I

    move-result p1

    return p1
.end method

.method public final getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;
    .locals 2

    const/4 v0, 0x1

    and-int/2addr p2, v0

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lo0/w;->i:Z

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    iget v1, p1, Landroid/view/inputmethod/ExtractedTextRequest;->token:I

    :cond_1
    iput v1, p0, Lo0/w;->h:I

    :cond_2
    iget-object p1, p0, Lo0/w;->g:Lw1/u;

    invoke-static {p1}, LP3/c0;->a(Lw1/u;)Landroid/view/inputmethod/ExtractedText;

    move-result-object p1

    return-object p1
.end method

.method public final getHandler()Landroid/os/Handler;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getSelectedText(I)Ljava/lang/CharSequence;
    .locals 2

    iget-object p1, p0, Lo0/w;->g:Lw1/u;

    iget-wide v0, p1, Lw1/u;->b:J

    invoke-static {v0, v1}, Lr1/M;->c(J)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lo0/w;->g:Lw1/u;

    invoke-static {p1}, LP3/b5;->a(Lw1/u;)Lr1/g;

    move-result-object p1

    iget-object p1, p1, Lr1/g;->J:Ljava/lang/String;

    :goto_0
    return-object p1
.end method

.method public final getTextAfterCursor(II)Ljava/lang/CharSequence;
    .locals 0

    iget-object p2, p0, Lo0/w;->g:Lw1/u;

    invoke-static {p2, p1}, LP3/b5;->b(Lw1/u;I)Lr1/g;

    move-result-object p1

    iget-object p1, p1, Lr1/g;->J:Ljava/lang/String;

    return-object p1
.end method

.method public final getTextBeforeCursor(II)Ljava/lang/CharSequence;
    .locals 0

    iget-object p2, p0, Lo0/w;->g:Lw1/u;

    invoke-static {p2, p1}, LP3/b5;->c(Lw1/u;I)Lr1/g;

    move-result-object p1

    iget-object p1, p1, Lr1/g;->J:Ljava/lang/String;

    return-object p1
.end method

.method public final performContextMenuAction(I)Z
    .locals 2

    iget-boolean v0, p0, Lo0/w;->k:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/16 p1, 0x117

    invoke-virtual {p0, p1}, Lo0/w;->c(I)V

    goto :goto_0

    :pswitch_1
    const/16 p1, 0x116

    invoke-virtual {p0, p1}, Lo0/w;->c(I)V

    goto :goto_0

    :pswitch_2
    const/16 p1, 0x115

    invoke-virtual {p0, p1}, Lo0/w;->c(I)V

    goto :goto_0

    :pswitch_3
    new-instance p1, Lw1/t;

    iget-object v1, p0, Lo0/w;->g:Lw1/u;

    iget-object v1, v1, Lw1/u;->a:Lr1/g;

    iget-object v1, v1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {p1, v0, v1}, Lw1/t;-><init>(II)V

    invoke-virtual {p0, p1}, Lo0/w;->a(Lw1/g;)V

    :cond_0
    :goto_0
    return v0

    :pswitch_data_0
    .packed-switch 0x102001f
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final performEditorAction(I)Z
    .locals 3

    iget-boolean v0, p0, Lo0/w;->k:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    packed-switch p1, :pswitch_data_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "IME sends unsupported Editor Action: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "RecordingIC"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    move p1, v0

    goto :goto_0

    :pswitch_0
    const/4 p1, 0x5

    goto :goto_0

    :pswitch_1
    const/4 p1, 0x7

    goto :goto_0

    :pswitch_2
    const/4 p1, 0x6

    goto :goto_0

    :pswitch_3
    const/4 p1, 0x4

    goto :goto_0

    :pswitch_4
    const/4 p1, 0x3

    goto :goto_0

    :pswitch_5
    const/4 p1, 0x2

    :goto_0
    iget-object v1, p0, Lo0/w;->a:Lh4/c;

    iget-object v1, v1, Lh4/c;->J:Ljava/lang/Object;

    check-cast v1, Lo0/v;

    iget-object v1, v1, Lo0/v;->d:LK4/c;

    new-instance v2, Lw1/j;

    invoke-direct {v2, p1}, Lw1/j;-><init>(I)V

    invoke-interface {v1, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final performHandwritingGesture(Landroid/view/inputmethod/HandwritingGesture;Ljava/util/concurrent/Executor;Ljava/util/function/IntConsumer;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x22

    if-lt v6, v7, :cond_2c

    new-instance v6, Lf0/a;

    const/4 v7, 0x7

    invoke-direct {v6, v7, v0}, Lf0/a;-><init>(ILjava/lang/Object;)V

    iget-object v7, v0, Lo0/w;->c:Lf0/T;

    const/4 v8, 0x3

    if-eqz v7, :cond_29

    iget-object v9, v7, Lf0/T;->j:Lr1/g;

    if-nez v9, :cond_0

    goto/16 :goto_10

    :cond_0
    invoke-virtual {v7}, Lf0/T;->d()Lf0/v0;

    move-result-object v10

    const/4 v11, 0x0

    if-eqz v10, :cond_1

    iget-object v10, v10, Lf0/v0;->a:Lr1/J;

    iget-object v10, v10, Lr1/J;->a:Lr1/I;

    if-eqz v10, :cond_1

    iget-object v10, v10, Lr1/I;->a:Lr1/g;

    goto :goto_0

    :cond_1
    move-object v10, v11

    :goto_0
    invoke-virtual {v9, v10}, Lr1/g;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2

    goto/16 :goto_10

    :cond_2
    invoke-static/range {p1 .. p1}, Lo0/m;->u(Ljava/lang/Object;)Z

    move-result v8

    const-wide v12, 0xffffffffL

    const/16 v10, 0x20

    iget-object v14, v0, Lo0/w;->d:Lq0/Z;

    if-eqz v8, :cond_6

    invoke-static/range {p1 .. p1}, Lo0/m;->p(Ljava/lang/Object;)Landroid/view/inputmethod/SelectGesture;

    move-result-object v3

    invoke-static {v3}, Lo0/m;->j(Landroid/view/inputmethod/SelectGesture;)Landroid/graphics/RectF;

    move-result-object v8

    invoke-static {v8}, LO0/q;->M(Landroid/graphics/RectF;)LN0/c;

    move-result-object v8

    invoke-static {v3}, Lo0/m;->c(Landroid/view/inputmethod/SelectGesture;)I

    move-result v9

    if-eq v9, v5, :cond_3

    goto :goto_1

    :cond_3
    move v4, v5

    :goto_1
    invoke-static {v7, v8, v4}, LP3/a0;->f(Lf0/T;LN0/c;I)J

    move-result-wide v7

    invoke-static {v7, v8}, Lr1/M;->c(J)Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-static {v3}, Lo0/m;->l(Ljava/lang/Object;)Landroid/view/inputmethod/HandwritingGesture;

    move-result-object v3

    invoke-static {v3, v6}, LP3/Z;->a(Landroid/view/inputmethod/HandwritingGesture;Lf0/a;)I

    move-result v3

    goto/16 :goto_f

    :cond_4
    new-instance v3, Lw1/t;

    shr-long v9, v7, v10

    long-to-int v4, v9

    and-long/2addr v7, v12

    long-to-int v7, v7

    invoke-direct {v3, v4, v7}, Lw1/t;-><init>(II)V

    invoke-virtual {v6, v3}, Lf0/a;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v14, :cond_5

    invoke-virtual {v14, v5}, Lq0/Z;->h(Z)V

    :cond_5
    :goto_2
    move v3, v5

    goto/16 :goto_f

    :cond_6
    invoke-static/range {p1 .. p1}, Lo0/m;->C(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    invoke-static/range {p1 .. p1}, Lo0/m;->k(Ljava/lang/Object;)Landroid/view/inputmethod/DeleteGesture;

    move-result-object v3

    invoke-static {v3}, Lo0/m;->a(Landroid/view/inputmethod/DeleteGesture;)I

    move-result v8

    if-eq v8, v5, :cond_7

    move v8, v4

    goto :goto_3

    :cond_7
    move v8, v5

    :goto_3
    invoke-static {v3}, Lo0/m;->h(Landroid/view/inputmethod/DeleteGesture;)Landroid/graphics/RectF;

    move-result-object v10

    invoke-static {v10}, LO0/q;->M(Landroid/graphics/RectF;)LN0/c;

    move-result-object v10

    invoke-static {v7, v10, v8}, LP3/a0;->f(Lf0/T;LN0/c;I)J

    move-result-wide v10

    invoke-static {v10, v11}, Lr1/M;->c(J)Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-static {v3}, Lo0/m;->l(Ljava/lang/Object;)Landroid/view/inputmethod/HandwritingGesture;

    move-result-object v3

    invoke-static {v3, v6}, LP3/Z;->a(Landroid/view/inputmethod/HandwritingGesture;Lf0/a;)I

    move-result v3

    goto/16 :goto_f

    :cond_8
    if-ne v8, v5, :cond_9

    move v4, v5

    :cond_9
    invoke-static {v10, v11, v9, v4, v6}, LP3/Z;->b(JLr1/g;ZLf0/a;)V

    goto :goto_2

    :cond_a
    invoke-static/range {p1 .. p1}, Lo0/m;->D(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_d

    invoke-static/range {p1 .. p1}, Lo0/n;->e(Ljava/lang/Object;)Landroid/view/inputmethod/SelectRangeGesture;

    move-result-object v3

    invoke-static {v3}, Lo0/n;->a(Landroid/view/inputmethod/SelectRangeGesture;)Landroid/graphics/RectF;

    move-result-object v8

    invoke-static {v8}, LO0/q;->M(Landroid/graphics/RectF;)LN0/c;

    move-result-object v8

    invoke-static {v3}, Lo0/n;->i(Landroid/view/inputmethod/SelectRangeGesture;)Landroid/graphics/RectF;

    move-result-object v9

    invoke-static {v9}, LO0/q;->M(Landroid/graphics/RectF;)LN0/c;

    move-result-object v9

    invoke-static {v3}, Lo0/m;->d(Landroid/view/inputmethod/SelectRangeGesture;)I

    move-result v11

    if-eq v11, v5, :cond_b

    goto :goto_4

    :cond_b
    move v4, v5

    :goto_4
    invoke-static {v7, v8, v9, v4}, LP3/a0;->b(Lf0/T;LN0/c;LN0/c;I)J

    move-result-wide v7

    invoke-static {v7, v8}, Lr1/M;->c(J)Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-static {v3}, Lo0/m;->l(Ljava/lang/Object;)Landroid/view/inputmethod/HandwritingGesture;

    move-result-object v3

    invoke-static {v3, v6}, LP3/Z;->a(Landroid/view/inputmethod/HandwritingGesture;Lf0/a;)I

    move-result v3

    goto/16 :goto_f

    :cond_c
    new-instance v3, Lw1/t;

    shr-long v9, v7, v10

    long-to-int v4, v9

    and-long/2addr v7, v12

    long-to-int v7, v7

    invoke-direct {v3, v4, v7}, Lw1/t;-><init>(II)V

    invoke-virtual {v6, v3}, Lf0/a;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v14, :cond_5

    invoke-virtual {v14, v5}, Lq0/Z;->h(Z)V

    goto/16 :goto_2

    :cond_d
    invoke-static/range {p1 .. p1}, Lo0/n;->g(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_11

    invoke-static/range {p1 .. p1}, Lo0/n;->d(Ljava/lang/Object;)Landroid/view/inputmethod/DeleteRangeGesture;

    move-result-object v3

    invoke-static {v3}, Lo0/m;->b(Landroid/view/inputmethod/DeleteRangeGesture;)I

    move-result v8

    if-eq v8, v5, :cond_e

    move v8, v4

    goto :goto_5

    :cond_e
    move v8, v5

    :goto_5
    invoke-static {v3}, Lo0/m;->i(Landroid/view/inputmethod/DeleteRangeGesture;)Landroid/graphics/RectF;

    move-result-object v10

    invoke-static {v10}, LO0/q;->M(Landroid/graphics/RectF;)LN0/c;

    move-result-object v10

    invoke-static {v3}, Lo0/m;->w(Landroid/view/inputmethod/DeleteRangeGesture;)Landroid/graphics/RectF;

    move-result-object v11

    invoke-static {v11}, LO0/q;->M(Landroid/graphics/RectF;)LN0/c;

    move-result-object v11

    invoke-static {v7, v10, v11, v8}, LP3/a0;->b(Lf0/T;LN0/c;LN0/c;I)J

    move-result-wide v10

    invoke-static {v10, v11}, Lr1/M;->c(J)Z

    move-result v7

    if-eqz v7, :cond_f

    invoke-static {v3}, Lo0/m;->l(Ljava/lang/Object;)Landroid/view/inputmethod/HandwritingGesture;

    move-result-object v3

    invoke-static {v3, v6}, LP3/Z;->a(Landroid/view/inputmethod/HandwritingGesture;Lf0/a;)I

    move-result v3

    goto/16 :goto_f

    :cond_f
    if-ne v8, v5, :cond_10

    move v4, v5

    :cond_10
    invoke-static {v10, v11, v9, v4, v6}, LP3/Z;->b(JLr1/g;ZLf0/a;)V

    goto/16 :goto_2

    :cond_11
    invoke-static/range {p1 .. p1}, Lo0/m;->B(Ljava/lang/Object;)Z

    move-result v8

    iget-object v12, v0, Lo0/w;->e:Lh1/O0;

    const/4 v13, -0x1

    if-eqz v8, :cond_1a

    invoke-static/range {p1 .. p1}, Lo0/m;->n(Ljava/lang/Object;)Landroid/view/inputmethod/JoinOrSplitGesture;

    move-result-object v8

    if-nez v12, :cond_12

    invoke-static {v8}, Lo0/m;->l(Ljava/lang/Object;)Landroid/view/inputmethod/HandwritingGesture;

    move-result-object v3

    invoke-static {v3, v6}, LP3/Z;->a(Landroid/view/inputmethod/HandwritingGesture;Lf0/a;)I

    move-result v3

    goto/16 :goto_f

    :cond_12
    invoke-static {v8}, Lo0/m;->f(Landroid/view/inputmethod/JoinOrSplitGesture;)Landroid/graphics/PointF;

    move-result-object v11

    invoke-static {v11}, LP3/a0;->d(Landroid/graphics/PointF;)J

    move-result-wide v14

    invoke-static {v7, v14, v15, v12}, LP3/a0;->a(Lf0/T;JLh1/O0;)I

    move-result v11

    if-eq v11, v13, :cond_19

    invoke-virtual {v7}, Lf0/T;->d()Lf0/v0;

    move-result-object v7

    if-eqz v7, :cond_13

    iget-object v7, v7, Lf0/v0;->a:Lr1/J;

    invoke-static {v7, v11}, LP3/a0;->c(Lr1/J;I)Z

    move-result v7

    if-ne v7, v5, :cond_13

    goto :goto_9

    :cond_13
    move v7, v11

    :goto_6
    if-lez v7, :cond_15

    invoke-static {v9, v7}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v8

    invoke-static {v8}, LP3/a0;->h(I)Z

    move-result v12

    if-nez v12, :cond_14

    goto :goto_7

    :cond_14
    invoke-static {v8}, Ljava/lang/Character;->charCount(I)I

    move-result v8

    sub-int/2addr v7, v8

    goto :goto_6

    :cond_15
    :goto_7
    iget-object v8, v9, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v11, v8, :cond_17

    invoke-static {v9, v11}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v8

    invoke-static {v8}, LP3/a0;->h(I)Z

    move-result v12

    if-nez v12, :cond_16

    goto :goto_8

    :cond_16
    invoke-static {v8}, Ljava/lang/Character;->charCount(I)I

    move-result v8

    add-int/2addr v11, v8

    goto :goto_7

    :cond_17
    :goto_8
    invoke-static {v7, v11}, Lr1/D;->b(II)J

    move-result-wide v7

    invoke-static {v7, v8}, Lr1/M;->c(J)Z

    move-result v11

    if-eqz v11, :cond_18

    shr-long/2addr v7, v10

    long-to-int v7, v7

    new-instance v8, Lw1/t;

    invoke-direct {v8, v7, v7}, Lw1/t;-><init>(II)V

    new-instance v7, Lw1/a;

    const-string v9, " "

    invoke-direct {v7, v5, v9}, Lw1/a;-><init>(ILjava/lang/String;)V

    new-array v3, v3, [Lw1/g;

    aput-object v8, v3, v4

    aput-object v7, v3, v5

    new-instance v4, Lo0/o;

    invoke-direct {v4, v3}, Lo0/o;-><init>([Lw1/g;)V

    invoke-virtual {v6, v4}, Lf0/a;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_2

    :cond_18
    invoke-static {v7, v8, v9, v4, v6}, LP3/Z;->b(JLr1/g;ZLf0/a;)V

    goto/16 :goto_2

    :cond_19
    :goto_9
    invoke-static {v8}, Lo0/m;->l(Ljava/lang/Object;)Landroid/view/inputmethod/HandwritingGesture;

    move-result-object v3

    invoke-static {v3, v6}, LP3/Z;->a(Landroid/view/inputmethod/HandwritingGesture;Lf0/a;)I

    move-result v3

    goto/16 :goto_f

    :cond_1a
    invoke-static/range {p1 .. p1}, Lo0/m;->y(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1e

    invoke-static/range {p1 .. p1}, Lo0/m;->m(Ljava/lang/Object;)Landroid/view/inputmethod/InsertGesture;

    move-result-object v8

    if-nez v12, :cond_1b

    invoke-static {v8}, Lo0/m;->l(Ljava/lang/Object;)Landroid/view/inputmethod/HandwritingGesture;

    move-result-object v3

    invoke-static {v3, v6}, LP3/Z;->a(Landroid/view/inputmethod/HandwritingGesture;Lf0/a;)I

    move-result v3

    goto/16 :goto_f

    :cond_1b
    invoke-static {v8}, Lo0/m;->e(Landroid/view/inputmethod/InsertGesture;)Landroid/graphics/PointF;

    move-result-object v9

    invoke-static {v9}, LP3/a0;->d(Landroid/graphics/PointF;)J

    move-result-wide v9

    invoke-static {v7, v9, v10, v12}, LP3/a0;->a(Lf0/T;JLh1/O0;)I

    move-result v9

    if-eq v9, v13, :cond_1d

    invoke-virtual {v7}, Lf0/T;->d()Lf0/v0;

    move-result-object v7

    if-eqz v7, :cond_1c

    iget-object v7, v7, Lf0/v0;->a:Lr1/J;

    invoke-static {v7, v9}, LP3/a0;->c(Lr1/J;I)Z

    move-result v7

    if-ne v7, v5, :cond_1c

    goto :goto_a

    :cond_1c
    invoke-static {v8}, Lo0/m;->s(Landroid/view/inputmethod/InsertGesture;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lw1/t;

    invoke-direct {v8, v9, v9}, Lw1/t;-><init>(II)V

    new-instance v9, Lw1/a;

    invoke-direct {v9, v5, v7}, Lw1/a;-><init>(ILjava/lang/String;)V

    new-array v3, v3, [Lw1/g;

    aput-object v8, v3, v4

    aput-object v9, v3, v5

    new-instance v4, Lo0/o;

    invoke-direct {v4, v3}, Lo0/o;-><init>([Lw1/g;)V

    invoke-virtual {v6, v4}, Lf0/a;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_2

    :cond_1d
    :goto_a
    invoke-static {v8}, Lo0/m;->l(Ljava/lang/Object;)Landroid/view/inputmethod/HandwritingGesture;

    move-result-object v3

    invoke-static {v3, v6}, LP3/Z;->a(Landroid/view/inputmethod/HandwritingGesture;Lf0/a;)I

    move-result v3

    goto/16 :goto_f

    :cond_1e
    invoke-static/range {p1 .. p1}, Lo0/m;->A(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_28

    invoke-static/range {p1 .. p1}, Lo0/m;->o(Ljava/lang/Object;)Landroid/view/inputmethod/RemoveSpaceGesture;

    move-result-object v8

    invoke-virtual {v7}, Lf0/T;->d()Lf0/v0;

    move-result-object v14

    if-eqz v14, :cond_1f

    iget-object v11, v14, Lf0/v0;->a:Lr1/J;

    :cond_1f
    invoke-static {v8}, Lo0/m;->g(Landroid/view/inputmethod/RemoveSpaceGesture;)Landroid/graphics/PointF;

    move-result-object v14

    invoke-static {v14}, LP3/a0;->d(Landroid/graphics/PointF;)J

    move-result-wide v14

    invoke-static {v8}, Lo0/m;->v(Landroid/view/inputmethod/RemoveSpaceGesture;)Landroid/graphics/PointF;

    move-result-object v16

    move-object/from16 v17, v6

    invoke-static/range {v16 .. v16}, LP3/a0;->d(Landroid/graphics/PointF;)J

    move-result-wide v5

    invoke-virtual {v7}, Lf0/T;->c()Le1/v;

    move-result-object v7

    if-eqz v11, :cond_24

    if-nez v7, :cond_20

    goto :goto_c

    :cond_20
    invoke-interface {v7, v14, v15}, Le1/v;->Q(J)J

    move-result-wide v14

    invoke-interface {v7, v5, v6}, Le1/v;->Q(J)J

    move-result-wide v5

    iget-object v7, v11, Lr1/J;->b:Lr1/o;

    invoke-static {v7, v14, v15, v12}, LP3/a0;->e(Lr1/o;JLh1/O0;)I

    move-result v11

    invoke-static {v7, v5, v6, v12}, LP3/a0;->e(Lr1/o;JLh1/O0;)I

    move-result v12

    if-ne v11, v13, :cond_21

    if-ne v12, v13, :cond_23

    sget-wide v5, Lr1/M;->b:J

    goto :goto_d

    :cond_21
    if-ne v12, v13, :cond_22

    goto :goto_b

    :cond_22
    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    :goto_b
    move v12, v11

    :cond_23
    invoke-virtual {v7, v12}, Lr1/o;->f(I)F

    move-result v11

    invoke-virtual {v7, v12}, Lr1/o;->b(I)F

    move-result v12

    add-float/2addr v12, v11

    int-to-float v11, v3

    div-float/2addr v12, v11

    new-instance v11, LN0/c;

    shr-long/2addr v14, v10

    long-to-int v14, v14

    invoke-static {v14}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v15

    shr-long/2addr v5, v10

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    invoke-static {v15, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    const v15, 0x3dcccccd    # 0.1f

    sub-float v3, v12, v15

    invoke-static {v14}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    invoke-static {v14, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    add-float/2addr v12, v15

    invoke-direct {v11, v6, v3, v5, v12}, LN0/c;-><init>(FFFF)V

    sget-object v3, Lr1/H;->a:LD/c;

    invoke-virtual {v7, v11, v4, v3}, Lr1/o;->h(LN0/c;ILD/c;)J

    move-result-wide v5

    goto :goto_d

    :cond_24
    :goto_c
    sget-wide v5, Lr1/M;->b:J

    :goto_d
    invoke-static {v5, v6}, Lr1/M;->c(J)Z

    move-result v3

    if-eqz v3, :cond_25

    invoke-static {v8}, Lo0/m;->l(Ljava/lang/Object;)Landroid/view/inputmethod/HandwritingGesture;

    move-result-object v3

    move-object/from16 v7, v17

    invoke-static {v3, v7}, LP3/Z;->a(Landroid/view/inputmethod/HandwritingGesture;Lf0/a;)I

    move-result v3

    goto/16 :goto_f

    :cond_25
    move-object/from16 v7, v17

    new-instance v3, Lkotlin/jvm/internal/s;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput v13, v3, Lkotlin/jvm/internal/s;->I:I

    new-instance v11, Lkotlin/jvm/internal/s;

    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    iput v13, v11, Lkotlin/jvm/internal/s;->I:I

    invoke-static {v5, v6}, Lr1/M;->f(J)I

    move-result v12

    invoke-static {v5, v6}, Lr1/M;->e(J)I

    move-result v14

    invoke-virtual {v9, v12, v14}, Lr1/g;->a(II)Lr1/g;

    move-result-object v9

    new-instance v12, LS4/i;

    const-string v14, "\\s+"

    invoke-direct {v12, v14}, LS4/i;-><init>(Ljava/lang/String;)V

    new-instance v14, LZ2/d;

    const/4 v15, 0x5

    invoke-direct {v14, v3, v15, v11}, LZ2/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v9, v9, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v12, v9, v14}, LS4/i;->b(Ljava/lang/String;LK4/c;)Ljava/lang/String;

    move-result-object v9

    iget v3, v3, Lkotlin/jvm/internal/s;->I:I

    if-eq v3, v13, :cond_27

    iget v12, v11, Lkotlin/jvm/internal/s;->I:I

    if-ne v12, v13, :cond_26

    goto :goto_e

    :cond_26
    shr-long v13, v5, v10

    long-to-int v8, v13

    add-int v10, v8, v3

    add-int/2addr v8, v12

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    invoke-static {v5, v6}, Lr1/M;->d(J)I

    move-result v5

    iget v6, v11, Lkotlin/jvm/internal/s;->I:I

    sub-int/2addr v5, v6

    sub-int/2addr v12, v5

    invoke-virtual {v9, v3, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const-string v5, "substring(...)"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Lw1/t;

    invoke-direct {v5, v10, v8}, Lw1/t;-><init>(II)V

    new-instance v6, Lw1/a;

    const/4 v8, 0x1

    invoke-direct {v6, v8, v3}, Lw1/a;-><init>(ILjava/lang/String;)V

    const/4 v3, 0x2

    new-array v3, v3, [Lw1/g;

    aput-object v5, v3, v4

    aput-object v6, v3, v8

    new-instance v4, Lo0/o;

    invoke-direct {v4, v3}, Lo0/o;-><init>([Lw1/g;)V

    invoke-virtual {v7, v4}, Lf0/a;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x1

    goto :goto_f

    :cond_27
    :goto_e
    invoke-static {v8}, Lo0/m;->l(Ljava/lang/Object;)Landroid/view/inputmethod/HandwritingGesture;

    move-result-object v3

    invoke-static {v3, v7}, LP3/Z;->a(Landroid/view/inputmethod/HandwritingGesture;Lf0/a;)I

    move-result v3

    :cond_28
    :goto_f
    move v8, v3

    :cond_29
    :goto_10
    if-nez v2, :cond_2a

    goto :goto_11

    :cond_2a
    if-eqz v1, :cond_2b

    new-instance v3, LM1/k;

    const/4 v4, 0x1

    invoke-direct {v3, v8, v4, v2}, LM1/k;-><init>(IILjava/lang/Object;)V

    invoke-interface {v1, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_11

    :cond_2b
    invoke-interface {v2, v8}, Ljava/util/function/IntConsumer;->accept(I)V

    :cond_2c
    :goto_11
    return-void
.end method

.method public final performPrivateCommand(Ljava/lang/String;Landroid/os/Bundle;)Z
    .locals 0

    iget-boolean p1, p0, Lo0/w;->k:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    :cond_0
    return p1
.end method

.method public final previewHandwritingGesture(Landroid/view/inputmethod/PreviewableHandwritingGesture;Landroid/os/CancellationSignal;)Z
    .locals 8

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    const/4 v2, 0x0

    if-lt v0, v1, :cond_14

    iget-object v0, p0, Lo0/w;->c:Lf0/T;

    if-eqz v0, :cond_14

    iget-object v1, v0, Lf0/T;->j:Lr1/g;

    if-nez v1, :cond_0

    goto/16 :goto_6

    :cond_0
    invoke-virtual {v0}, Lf0/T;->d()Lf0/v0;

    move-result-object v3

    if-eqz v3, :cond_1

    iget-object v3, v3, Lf0/v0;->a:Lr1/J;

    iget-object v3, v3, Lr1/J;->a:Lr1/I;

    if-eqz v3, :cond_1

    iget-object v3, v3, Lr1/I;->a:Lr1/g;

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v1, v3}, Lr1/g;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_6

    :cond_2
    invoke-static {p1}, Lo0/m;->u(Ljava/lang/Object;)Z

    move-result v1

    sget-object v3, Lf0/G;->I:Lf0/G;

    iget-object v4, p0, Lo0/w;->d:Lq0/Z;

    const/4 v5, 0x1

    if-eqz v1, :cond_6

    invoke-static {p1}, Lo0/m;->p(Ljava/lang/Object;)Landroid/view/inputmethod/SelectGesture;

    move-result-object p1

    if-eqz v4, :cond_12

    invoke-static {p1}, Lo0/m;->j(Landroid/view/inputmethod/SelectGesture;)Landroid/graphics/RectF;

    move-result-object v1

    invoke-static {v1}, LO0/q;->M(Landroid/graphics/RectF;)LN0/c;

    move-result-object v1

    invoke-static {p1}, Lo0/m;->c(Landroid/view/inputmethod/SelectGesture;)I

    move-result p1

    if-eq p1, v5, :cond_3

    move p1, v2

    goto :goto_1

    :cond_3
    move p1, v5

    :goto_1
    invoke-static {v0, v1, p1}, LP3/a0;->f(Lf0/T;LN0/c;I)J

    move-result-wide v0

    iget-object p1, v4, Lq0/Z;->d:Lf0/T;

    if-eqz p1, :cond_4

    invoke-virtual {p1, v0, v1}, Lf0/T;->f(J)V

    :cond_4
    iget-object p1, v4, Lq0/Z;->d:Lf0/T;

    if-eqz p1, :cond_5

    sget-wide v6, Lr1/M;->b:J

    invoke-virtual {p1, v6, v7}, Lf0/T;->e(J)V

    :cond_5
    invoke-static {v0, v1}, Lr1/M;->c(J)Z

    move-result p1

    if-nez p1, :cond_12

    invoke-virtual {v4, v2}, Lq0/Z;->t(Z)V

    invoke-virtual {v4, v3}, Lq0/Z;->q(Lf0/G;)V

    goto/16 :goto_5

    :cond_6
    invoke-static {p1}, Lo0/m;->C(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-static {p1}, Lo0/m;->k(Ljava/lang/Object;)Landroid/view/inputmethod/DeleteGesture;

    move-result-object p1

    if-eqz v4, :cond_12

    invoke-static {p1}, Lo0/m;->h(Landroid/view/inputmethod/DeleteGesture;)Landroid/graphics/RectF;

    move-result-object v1

    invoke-static {v1}, LO0/q;->M(Landroid/graphics/RectF;)LN0/c;

    move-result-object v1

    invoke-static {p1}, Lo0/m;->a(Landroid/view/inputmethod/DeleteGesture;)I

    move-result p1

    if-eq p1, v5, :cond_7

    move p1, v2

    goto :goto_2

    :cond_7
    move p1, v5

    :goto_2
    invoke-static {v0, v1, p1}, LP3/a0;->f(Lf0/T;LN0/c;I)J

    move-result-wide v0

    iget-object p1, v4, Lq0/Z;->d:Lf0/T;

    if-eqz p1, :cond_8

    invoke-virtual {p1, v0, v1}, Lf0/T;->e(J)V

    :cond_8
    iget-object p1, v4, Lq0/Z;->d:Lf0/T;

    if-eqz p1, :cond_9

    sget-wide v6, Lr1/M;->b:J

    invoke-virtual {p1, v6, v7}, Lf0/T;->f(J)V

    :cond_9
    invoke-static {v0, v1}, Lr1/M;->c(J)Z

    move-result p1

    if-nez p1, :cond_12

    invoke-virtual {v4, v2}, Lq0/Z;->t(Z)V

    invoke-virtual {v4, v3}, Lq0/Z;->q(Lf0/G;)V

    goto/16 :goto_5

    :cond_a
    invoke-static {p1}, Lo0/m;->D(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-static {p1}, Lo0/n;->e(Ljava/lang/Object;)Landroid/view/inputmethod/SelectRangeGesture;

    move-result-object p1

    if-eqz v4, :cond_12

    invoke-static {p1}, Lo0/n;->a(Landroid/view/inputmethod/SelectRangeGesture;)Landroid/graphics/RectF;

    move-result-object v1

    invoke-static {v1}, LO0/q;->M(Landroid/graphics/RectF;)LN0/c;

    move-result-object v1

    invoke-static {p1}, Lo0/n;->i(Landroid/view/inputmethod/SelectRangeGesture;)Landroid/graphics/RectF;

    move-result-object v6

    invoke-static {v6}, LO0/q;->M(Landroid/graphics/RectF;)LN0/c;

    move-result-object v6

    invoke-static {p1}, Lo0/m;->d(Landroid/view/inputmethod/SelectRangeGesture;)I

    move-result p1

    if-eq p1, v5, :cond_b

    move p1, v2

    goto :goto_3

    :cond_b
    move p1, v5

    :goto_3
    invoke-static {v0, v1, v6, p1}, LP3/a0;->b(Lf0/T;LN0/c;LN0/c;I)J

    move-result-wide v0

    iget-object p1, v4, Lq0/Z;->d:Lf0/T;

    if-eqz p1, :cond_c

    invoke-virtual {p1, v0, v1}, Lf0/T;->f(J)V

    :cond_c
    iget-object p1, v4, Lq0/Z;->d:Lf0/T;

    if-eqz p1, :cond_d

    sget-wide v6, Lr1/M;->b:J

    invoke-virtual {p1, v6, v7}, Lf0/T;->e(J)V

    :cond_d
    invoke-static {v0, v1}, Lr1/M;->c(J)Z

    move-result p1

    if-nez p1, :cond_12

    invoke-virtual {v4, v2}, Lq0/Z;->t(Z)V

    invoke-virtual {v4, v3}, Lq0/Z;->q(Lf0/G;)V

    goto :goto_5

    :cond_e
    invoke-static {p1}, Lo0/n;->g(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-static {p1}, Lo0/n;->d(Ljava/lang/Object;)Landroid/view/inputmethod/DeleteRangeGesture;

    move-result-object p1

    if-eqz v4, :cond_12

    invoke-static {p1}, Lo0/m;->i(Landroid/view/inputmethod/DeleteRangeGesture;)Landroid/graphics/RectF;

    move-result-object v1

    invoke-static {v1}, LO0/q;->M(Landroid/graphics/RectF;)LN0/c;

    move-result-object v1

    invoke-static {p1}, Lo0/m;->w(Landroid/view/inputmethod/DeleteRangeGesture;)Landroid/graphics/RectF;

    move-result-object v6

    invoke-static {v6}, LO0/q;->M(Landroid/graphics/RectF;)LN0/c;

    move-result-object v6

    invoke-static {p1}, Lo0/m;->b(Landroid/view/inputmethod/DeleteRangeGesture;)I

    move-result p1

    if-eq p1, v5, :cond_f

    move p1, v2

    goto :goto_4

    :cond_f
    move p1, v5

    :goto_4
    invoke-static {v0, v1, v6, p1}, LP3/a0;->b(Lf0/T;LN0/c;LN0/c;I)J

    move-result-wide v0

    iget-object p1, v4, Lq0/Z;->d:Lf0/T;

    if-eqz p1, :cond_10

    invoke-virtual {p1, v0, v1}, Lf0/T;->e(J)V

    :cond_10
    iget-object p1, v4, Lq0/Z;->d:Lf0/T;

    if-eqz p1, :cond_11

    sget-wide v6, Lr1/M;->b:J

    invoke-virtual {p1, v6, v7}, Lf0/T;->f(J)V

    :cond_11
    invoke-static {v0, v1}, Lr1/M;->c(J)Z

    move-result p1

    if-nez p1, :cond_12

    invoke-virtual {v4, v2}, Lq0/Z;->t(Z)V

    invoke-virtual {v4, v3}, Lq0/Z;->q(Lf0/G;)V

    :cond_12
    :goto_5
    if-eqz p2, :cond_13

    new-instance p1, Ln1/g;

    const/4 v0, 0x1

    invoke-direct {p1, v0, v4}, Ln1/g;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p2, p1}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    :cond_13
    move v2, v5

    :cond_14
    :goto_6
    return v2
.end method

.method public final reportFullscreenMode(Z)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public final requestCursorUpdates(I)Z
    .locals 9

    iget-boolean v0, p0, Lo0/w;->k:Z

    if-eqz v0, :cond_a

    and-int/lit8 v0, p1, 0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    and-int/lit8 v3, p1, 0x2

    if-eqz v3, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    move v3, v2

    :goto_1
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x21

    if-lt v4, v5, :cond_8

    and-int/lit8 v5, p1, 0x10

    if-eqz v5, :cond_2

    move v5, v1

    goto :goto_2

    :cond_2
    move v5, v2

    :goto_2
    and-int/lit8 v6, p1, 0x8

    if-eqz v6, :cond_3

    move v6, v1

    goto :goto_3

    :cond_3
    move v6, v2

    :goto_3
    and-int/lit8 v7, p1, 0x4

    if-eqz v7, :cond_4

    move v7, v1

    goto :goto_4

    :cond_4
    move v7, v2

    :goto_4
    const/16 v8, 0x22

    if-lt v4, v8, :cond_5

    and-int/lit8 p1, p1, 0x20

    if-eqz p1, :cond_5

    move v2, v1

    :cond_5
    if-nez v5, :cond_7

    if-nez v6, :cond_7

    if-nez v7, :cond_7

    if-nez v2, :cond_7

    if-lt v4, v8, :cond_6

    move p1, v1

    move v2, p1

    move v5, v2

    move v6, v5

    goto :goto_5

    :cond_6
    move v5, v1

    move v6, v5

    move p1, v2

    move v2, v6

    goto :goto_5

    :cond_7
    move p1, v2

    move v2, v7

    goto :goto_5

    :cond_8
    move v5, v1

    move v6, v5

    move p1, v2

    :goto_5
    iget-object v4, p0, Lo0/w;->a:Lh4/c;

    iget-object v4, v4, Lh4/c;->J:Ljava/lang/Object;

    check-cast v4, Lo0/v;

    iget-object v4, v4, Lo0/v;->m:Lo0/s;

    iget-object v7, v4, Lo0/s;->c:Ljava/lang/Object;

    monitor-enter v7

    :try_start_0
    iput-boolean v5, v4, Lo0/s;->f:Z

    iput-boolean v6, v4, Lo0/s;->g:Z

    iput-boolean v2, v4, Lo0/s;->h:Z

    iput-boolean p1, v4, Lo0/s;->i:Z

    if-eqz v0, :cond_9

    iput-boolean v1, v4, Lo0/s;->e:Z

    iget-object p1, v4, Lo0/s;->j:Lw1/u;

    if-eqz p1, :cond_9

    invoke-virtual {v4}, Lo0/s;->a()V

    goto :goto_6

    :catchall_0
    move-exception p1

    goto :goto_7

    :cond_9
    :goto_6
    iput-boolean v3, v4, Lo0/s;->d:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v7

    return v1

    :goto_7
    monitor-exit v7

    throw p1

    :cond_a
    return v0
.end method

.method public final sendKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    iget-boolean v0, p0, Lo0/w;->k:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lo0/w;->a:Lh4/c;

    iget-object v0, v0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, Lo0/v;

    iget-object v0, v0, Lo0/v;->k:Ljava/lang/Object;

    invoke-interface {v0}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/BaseInputConnection;

    invoke-virtual {v0, p1}, Landroid/view/inputmethod/BaseInputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    const/4 p1, 0x1

    return p1

    :cond_0
    return v0
.end method

.method public final setComposingRegion(II)Z
    .locals 2

    iget-boolean v0, p0, Lo0/w;->k:Z

    if-eqz v0, :cond_0

    new-instance v1, Lw1/r;

    invoke-direct {v1, p1, p2}, Lw1/r;-><init>(II)V

    invoke-virtual {p0, v1}, Lo0/w;->a(Lw1/g;)V

    :cond_0
    return v0
.end method

.method public final setComposingText(Ljava/lang/CharSequence;I)Z
    .locals 2

    iget-boolean v0, p0, Lo0/w;->k:Z

    if-eqz v0, :cond_0

    new-instance v1, Lw1/s;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p2, p1}, Lw1/s;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v1}, Lo0/w;->a(Lw1/g;)V

    :cond_0
    return v0
.end method

.method public final setSelection(II)Z
    .locals 1

    iget-boolean v0, p0, Lo0/w;->k:Z

    if-eqz v0, :cond_0

    new-instance v0, Lw1/t;

    invoke-direct {v0, p1, p2}, Lw1/t;-><init>(II)V

    invoke-virtual {p0, v0}, Lo0/w;->a(Lw1/g;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    return v0
.end method
