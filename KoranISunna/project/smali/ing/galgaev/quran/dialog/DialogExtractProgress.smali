.class public Ling/galgaev/quran/dialog/DialogExtractProgress;
.super Landroidx/fragment/app/DialogFragment;
.source "DialogExtractProgress.java"

# interfaces
.implements Ling/galgaev/quran/intrface/UnzipSteps;


# instance fields
.field dialog:Landroid/app/ProgressDialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    return-void
.end method

.method public static newInstance()Ling/galgaev/quran/dialog/DialogExtractProgress;
    .locals 1

    .line 20
    new-instance v0, Ling/galgaev/quran/dialog/DialogExtractProgress;

    invoke-direct {v0}, Ling/galgaev/quran/dialog/DialogExtractProgress;-><init>()V

    return-object v0
.end method

.method private startUnzip()V
    .locals 2

    .line 60
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ling/galgaev/quran/dialog/DialogExtractProgress$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/DialogExtractProgress$1;-><init>(Ling/galgaev/quran/dialog/DialogExtractProgress;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 67
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 40
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 2

    .line 48
    new-instance p1, Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogExtractProgress;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogExtractProgress;->getTheme()I

    move-result v1

    invoke-direct {p1, v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;I)V

    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogExtractProgress;->dialog:Landroid/app/ProgressDialog;

    .line 49
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogExtractProgress;->dialog:Landroid/app/ProgressDialog;

    const v0, 0x7f100176

    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogExtractProgress;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 50
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogExtractProgress;->dialog:Landroid/app/ProgressDialog;

    const v0, 0x7f100179

    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogExtractProgress;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 51
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogExtractProgress;->dialog:Landroid/app/ProgressDialog;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 52
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogExtractProgress;->dialog:Landroid/app/ProgressDialog;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 54
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogExtractProgress;->startUnzip()V

    .line 56
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogExtractProgress;->dialog:Landroid/app/ProgressDialog;

    return-object p1
.end method

.method public varargs onProgressUnzip([Ljava/lang/Integer;)V
    .locals 2

    .line 81
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogExtractProgress;->dialog:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    aget-object p1, p1, v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/app/ProgressDialog;->setProgress(I)V

    return-void
.end method

.method public onStartUnzip(I)V
    .locals 1

    .line 74
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogExtractProgress;->dialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, p1}, Landroid/app/ProgressDialog;->setMax(I)V

    return-void
.end method

.method public onUnzipComplite()V
    .locals 2

    .line 93
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogExtractProgress;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Ling/galgaev/quran/dialog/DialogExtractProgress$2;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/DialogExtractProgress$2;-><init>(Ling/galgaev/quran/dialog/DialogExtractProgress;)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
