.class Ling/galgaev/quran/download/OtherDownloadFragment$1;
.super Landroid/content/BroadcastReceiver;
.source "OtherDownloadFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/download/OtherDownloadFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/download/OtherDownloadFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/download/OtherDownloadFragment;)V
    .locals 0

    .line 86
    iput-object p1, p0, Ling/galgaev/quran/download/OtherDownloadFragment$1;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    const/4 p1, 0x0

    const-string v0, "task"

    .line 89
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "status"

    .line 90
    invoke-virtual {p2, v1, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 91
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onReceive: task = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", status = "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "myLogs"

    invoke-static {v2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    const/16 v2, 0x14d

    if-ne v1, v2, :cond_0

    .line 95
    iget-object v2, p0, Ling/galgaev/quran/download/OtherDownloadFragment$1;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    invoke-static {v2, v0}, Ling/galgaev/quran/download/OtherDownloadFragment;->access$002(Ling/galgaev/quran/download/OtherDownloadFragment;Z)Z

    .line 96
    iget-object v2, p0, Ling/galgaev/quran/download/OtherDownloadFragment$1;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    invoke-static {v2}, Ling/galgaev/quran/download/OtherDownloadFragment;->access$100(Ling/galgaev/quran/download/OtherDownloadFragment;)V

    :cond_0
    const/16 v2, 0x1bc

    if-ne v1, v2, :cond_1

    .line 108
    iget-object v2, p0, Ling/galgaev/quran/download/OtherDownloadFragment$1;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    iget-object v2, v2, Ling/galgaev/quran/download/OtherDownloadFragment;->progBarUnzip:Landroid/widget/ProgressBar;

    const-string v3, "maxfiles"

    invoke-virtual {p2, v3, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setMax(I)V

    const-string v2, "result"

    .line 109
    invoke-virtual {p2, v2, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    .line 110
    iget-object v2, p0, Ling/galgaev/quran/download/OtherDownloadFragment$1;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    iget-object v2, v2, Ling/galgaev/quran/download/OtherDownloadFragment;->progBarUnzip:Landroid/widget/ProgressBar;

    invoke-virtual {v2, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 112
    iget-object p2, p0, Ling/galgaev/quran/download/OtherDownloadFragment$1;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    invoke-static {p2, v0}, Ling/galgaev/quran/download/OtherDownloadFragment;->access$002(Ling/galgaev/quran/download/OtherDownloadFragment;Z)Z

    .line 113
    iget-object p2, p0, Ling/galgaev/quran/download/OtherDownloadFragment$1;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    invoke-static {p2}, Ling/galgaev/quran/download/OtherDownloadFragment;->access$100(Ling/galgaev/quran/download/OtherDownloadFragment;)V

    :cond_1
    const/16 p2, 0x22b

    if-ne v1, p2, :cond_2

    .line 118
    iget-object p2, p0, Ling/galgaev/quran/download/OtherDownloadFragment$1;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    iget-object p2, p2, Ling/galgaev/quran/download/OtherDownloadFragment;->tvStatus:Landroid/widget/TextView;

    const-string v1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u041e\u043a\u043e\u043d\u0447\u0435\u043d\u0430"

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    iget-object p2, p0, Ling/galgaev/quran/download/OtherDownloadFragment$1;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    iget-object p2, p2, Ling/galgaev/quran/download/OtherDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    const-string v1, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    invoke-virtual {p2, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 120
    iget-object p2, p0, Ling/galgaev/quran/download/OtherDownloadFragment$1;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    iput-boolean v0, p2, Ling/galgaev/quran/download/OtherDownloadFragment;->isUInoSet:Z

    .line 121
    invoke-static {p2, p1}, Ling/galgaev/quran/download/OtherDownloadFragment;->access$002(Ling/galgaev/quran/download/OtherDownloadFragment;Z)Z

    :cond_2
    return-void
.end method
