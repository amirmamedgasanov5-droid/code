.class Ling/galgaev/quran/download/QuranPageDownloadFragment$1;
.super Landroid/content/BroadcastReceiver;
.source "QuranPageDownloadFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/download/QuranPageDownloadFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/download/QuranPageDownloadFragment;)V
    .locals 0

    .line 84
    iput-object p1, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    const/4 p1, 0x0

    const-string v0, "task"

    .line 87
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    const-string v0, "status"

    .line 88
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0x14d

    if-ne v0, v2, :cond_0

    .line 93
    iget-object v2, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    invoke-static {v2, v1}, Ling/galgaev/quran/download/QuranPageDownloadFragment;->access$002(Ling/galgaev/quran/download/QuranPageDownloadFragment;Z)Z

    .line 94
    iget-object v2, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    invoke-static {v2}, Ling/galgaev/quran/download/QuranPageDownloadFragment;->access$100(Ling/galgaev/quran/download/QuranPageDownloadFragment;)V

    :cond_0
    const/16 v2, 0x1bc

    if-ne v0, v2, :cond_1

    const-string v2, "result"

    .line 106
    invoke-virtual {p2, v2, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 108
    iget-object p2, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    iget-object p2, p2, Ling/galgaev/quran/download/QuranPageDownloadFragment;->progBarUnzip:Landroid/widget/ProgressBar;

    invoke-virtual {p2, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 110
    iget-object p1, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    invoke-static {p1, v1}, Ling/galgaev/quran/download/QuranPageDownloadFragment;->access$002(Ling/galgaev/quran/download/QuranPageDownloadFragment;Z)Z

    .line 111
    iget-object p1, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    invoke-static {p1}, Ling/galgaev/quran/download/QuranPageDownloadFragment;->access$100(Ling/galgaev/quran/download/QuranPageDownloadFragment;)V

    :cond_1
    const/16 p1, 0x22b

    if-ne v0, p1, :cond_2

    .line 116
    iget-object p1, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    iget-object p1, p1, Ling/galgaev/quran/download/QuranPageDownloadFragment;->tvStatus:Landroid/widget/TextView;

    const-string p2, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u041e\u043a\u043e\u043d\u0447\u0435\u043d\u0430"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method
