.class public Ling/galgaev/quran/dialog/DialogDowloadProgress;
.super Landroidx/fragment/app/DialogFragment;
.source "DialogDowloadProgress.java"

# interfaces
.implements Ling/galgaev/quran/intrface/DownloadSteps;


# instance fields
.field db_URL:Ljava/lang/String;

.field db_name:Ljava/lang/String;

.field private isZip:Z

.field localPath:Ljava/lang/String;

.field pref_key:Ljava/lang/String;

.field progressBar:Landroid/widget/ProgressBar;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    return-void
.end method

.method static varargs newInstance(Z[Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogDowloadProgress;
    .locals 3

    .line 27
    new-instance v0, Ling/galgaev/quran/dialog/DialogDowloadProgress;

    invoke-direct {v0}, Ling/galgaev/quran/dialog/DialogDowloadProgress;-><init>()V

    .line 30
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "file_in_zip"

    .line 31
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/4 p0, 0x0

    .line 32
    aget-object p0, p1, p0

    const-string v2, "text_type"

    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 33
    aget-object p0, p1, p0

    const-string v2, "text_version"

    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x2

    .line 34
    aget-object p0, p1, p0

    const-string v2, "data_url"

    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 35
    aget-object p0, p1, p0

    const-string p1, "data_locale_path"

    invoke-virtual {v1, p1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    invoke-virtual {v0, v1}, Ling/galgaev/quran/dialog/DialogDowloadProgress;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method


# virtual methods
.method public onCancelled()V
    .locals 4

    .line 90
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 91
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogDowloadProgress;->db_name:Ljava/lang/String;

    const-string v2, "text_version"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 92
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDowloadProgress;->getTargetFragment()Landroidx/fragment/app/Fragment;

    move-result-object v1

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDowloadProgress;->getTargetRequestCode()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v0}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 45
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    .line 46
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDowloadProgress;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "text_version"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogDowloadProgress;->db_name:Ljava/lang/String;

    .line 47
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDowloadProgress;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "text_type"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogDowloadProgress;->pref_key:Ljava/lang/String;

    .line 50
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDowloadProgress;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "file_in_zip"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Ling/galgaev/quran/dialog/DialogDowloadProgress;->isZip:Z

    .line 51
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDowloadProgress;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "data_url"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogDowloadProgress;->db_URL:Ljava/lang/String;

    .line 52
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDowloadProgress;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "data_locale_path"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogDowloadProgress;->localPath:Ljava/lang/String;

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 3

    .line 58
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDowloadProgress;->getDialog()Landroid/app/Dialog;

    move-result-object p3

    invoke-virtual {p3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p3

    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Landroid/view/Window;->requestFeature(I)Z

    const p3, 0x7f0c004f

    .line 60
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f09021f

    .line 61
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ProgressBar;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogDowloadProgress;->progressBar:Landroid/widget/ProgressBar;

    .line 63
    new-instance p2, Ling/galgaev/quran/download/DownloadInetFile;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDowloadProgress;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogDowloadProgress;->localPath:Ljava/lang/String;

    iget-boolean v2, p0, Ling/galgaev/quran/dialog/DialogDowloadProgress;->isZip:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {p2, p3, v1, v2}, Ling/galgaev/quran/download/DownloadInetFile;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 64
    invoke-virtual {p2, p0}, Ling/galgaev/quran/download/DownloadInetFile;->setDownloadListner(Ling/galgaev/quran/intrface/DownloadSteps;)V

    new-array p3, v0, [Ljava/lang/String;

    .line 65
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogDowloadProgress;->db_URL:Ljava/lang/String;

    const/4 v1, 0x0

    aput-object v0, p3, v1

    invoke-virtual {p2, p3}, Ling/galgaev/quran/download/DownloadInetFile;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-object p1
.end method

.method public onDowloadComplite(Ljava/lang/Integer;)V
    .locals 3

    .line 73
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 74
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogDowloadProgress;->db_name:Ljava/lang/String;

    const-string v1, "text_version"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 75
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogDowloadProgress;->pref_key:Ljava/lang/String;

    const-string v1, "text_type"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 76
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDowloadProgress;->getTargetFragment()Landroidx/fragment/app/Fragment;

    move-result-object v0

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDowloadProgress;->getTargetRequestCode()I

    move-result v1

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2, p1}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 78
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDowloadProgress;->dismissAllowingStateLoss()V

    return-void
.end method

.method public varargs onProgress([Ljava/lang/Long;)V
    .locals 4

    .line 84
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " \u041f\u0420\u041e\u0413\u0420\u0415\u0421\u0421  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    aget-object v3, p1, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogDowloadProgress;->progressBar:Landroid/widget/ProgressBar;

    aget-object p1, p1, v2

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    long-to-int p1, v1

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method
