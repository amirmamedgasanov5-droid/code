.class public Lw1/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/inputmethod/InputConnection;


# instance fields
.field public final a:LG1/e;

.field public b:Lo0/w;


# direct methods
.method public constructor <init>(Lo0/w;LG1/e;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lw1/n;->a:LG1/e;

    iput-object p1, p0, Lw1/n;->b:Lo0/w;

    return-void
.end method


# virtual methods
.method public final a(Lo0/w;)V
    .locals 0

    invoke-virtual {p1}, Lo0/w;->closeConnection()V

    return-void
.end method

.method public final beginBatchEdit()Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lo0/w;->beginBatchEdit()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final clearMetaKeyStates(I)Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lo0/w;->clearMetaKeyStates(I)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final closeConnection()V
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_1

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lw1/n;->a(Lo0/w;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lw1/n;->b:Lo0/w;

    :cond_0
    iget-object v0, p0, Lw1/n;->a:LG1/e;

    invoke-virtual {v0, p0}, LG1/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public final commitCompletion(Landroid/view/inputmethod/CompletionInfo;)Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lo0/w;->commitCompletion(Landroid/view/inputmethod/CompletionInfo;)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final commitContent(Landroid/view/inputmethod/InputContentInfo;ILandroid/os/Bundle;)Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2, p3}, Lo0/w;->commitContent(Landroid/view/inputmethod/InputContentInfo;ILandroid/os/Bundle;)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final commitCorrection(Landroid/view/inputmethod/CorrectionInfo;)Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lo0/w;->commitCorrection(Landroid/view/inputmethod/CorrectionInfo;)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final commitText(Ljava/lang/CharSequence;I)Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lo0/w;->commitText(Ljava/lang/CharSequence;I)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final deleteSurroundingText(II)Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lo0/w;->deleteSurroundingText(II)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final deleteSurroundingTextInCodePoints(II)Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lo0/w;->deleteSurroundingTextInCodePoints(II)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final endBatchEdit()Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lo0/w;->b()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final finishComposingText()Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lo0/w;->finishComposingText()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final getCursorCapsMode(I)I
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lo0/w;->getCursorCapsMode(I)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lo0/w;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public final getHandler()Landroid/os/Handler;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getSelectedText(I)Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lo0/w;->getSelectedText(I)Ljava/lang/CharSequence;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public final getTextAfterCursor(II)Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lo0/w;->getTextAfterCursor(II)Ljava/lang/CharSequence;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public final getTextBeforeCursor(II)Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lo0/w;->getTextBeforeCursor(II)Ljava/lang/CharSequence;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public final performContextMenuAction(I)Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lo0/w;->performContextMenuAction(I)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final performEditorAction(I)Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lo0/w;->performEditorAction(I)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final performPrivateCommand(Ljava/lang/String;Landroid/os/Bundle;)Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lo0/w;->performPrivateCommand(Ljava/lang/String;Landroid/os/Bundle;)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final reportFullscreenMode(Z)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public final requestCursorUpdates(I)Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lo0/w;->requestCursorUpdates(I)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final sendKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lo0/w;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final setComposingRegion(II)Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lo0/w;->setComposingRegion(II)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final setComposingText(Ljava/lang/CharSequence;I)Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lo0/w;->setComposingText(Ljava/lang/CharSequence;I)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final setSelection(II)Z
    .locals 1

    iget-object v0, p0, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lo0/w;->setSelection(II)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
