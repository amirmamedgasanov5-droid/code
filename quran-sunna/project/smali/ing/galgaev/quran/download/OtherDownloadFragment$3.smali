.class Ling/galgaev/quran/download/OtherDownloadFragment$3;
.super Ljava/lang/Object;
.source "OtherDownloadFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/download/OtherDownloadFragment;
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

    .line 171
    iput-object p1, p0, Ling/galgaev/quran/download/OtherDownloadFragment$3;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 176
    iget-object p1, p0, Ling/galgaev/quran/download/OtherDownloadFragment$3;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    invoke-static {p1}, Ling/galgaev/quran/download/OtherDownloadFragment;->access$000(Ling/galgaev/quran/download/OtherDownloadFragment;)Z

    move-result p1

    const-string v0, "myLogs"

    if-eqz p1, :cond_0

    .line 177
    iget-object p1, p0, Ling/galgaev/quran/download/OtherDownloadFragment$3;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p1}, Ling/galgaev/quran/download/OtherDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const-class v3, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "stop"

    invoke-virtual {v1, v2, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    iput-object v1, p1, Ling/galgaev/quran/download/OtherDownloadFragment;->intent:Landroid/content/Intent;

    .line 178
    iget-object p1, p0, Ling/galgaev/quran/download/OtherDownloadFragment$3;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    invoke-virtual {p1}, Ling/galgaev/quran/download/OtherDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object v1, p0, Ling/galgaev/quran/download/OtherDownloadFragment$3;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    iget-object v1, v1, Ling/galgaev/quran/download/OtherDownloadFragment;->intent:Landroid/content/Intent;

    invoke-virtual {p1, v1}, Landroidx/fragment/app/FragmentActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 180
    iget-object p1, p0, Ling/galgaev/quran/download/OtherDownloadFragment$3;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Ling/galgaev/quran/download/OtherDownloadFragment;->access$002(Ling/galgaev/quran/download/OtherDownloadFragment;Z)Z

    .line 181
    iget-object p1, p0, Ling/galgaev/quran/download/OtherDownloadFragment$3;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    invoke-static {p1}, Ling/galgaev/quran/download/OtherDownloadFragment;->access$200(Ling/galgaev/quran/download/OtherDownloadFragment;)V

    const-string p1, "dowload_ClickListener   stop "

    .line 182
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 189
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/download/OtherDownloadFragment$3;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p1}, Ling/galgaev/quran/download/OtherDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const-class v3, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v2, p0, Ling/galgaev/quran/download/OtherDownloadFragment$3;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    iget-object v2, v2, Ling/galgaev/quran/download/OtherDownloadFragment;->musChoose:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    const-string v3, "version"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    iput-object v1, p1, Ling/galgaev/quran/download/OtherDownloadFragment;->intent:Landroid/content/Intent;

    .line 190
    iget-object p1, p0, Ling/galgaev/quran/download/OtherDownloadFragment$3;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    invoke-virtual {p1}, Ling/galgaev/quran/download/OtherDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object v1, p0, Ling/galgaev/quran/download/OtherDownloadFragment$3;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    iget-object v1, v1, Ling/galgaev/quran/download/OtherDownloadFragment;->intent:Landroid/content/Intent;

    invoke-virtual {p1, v1}, Landroidx/fragment/app/FragmentActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 191
    iget-object p1, p0, Ling/galgaev/quran/download/OtherDownloadFragment$3;->this$0:Ling/galgaev/quran/download/OtherDownloadFragment;

    invoke-static {p1}, Ling/galgaev/quran/download/OtherDownloadFragment;->access$100(Ling/galgaev/quran/download/OtherDownloadFragment;)V

    const-string p1, "dowload_ClickListener   version "

    .line 192
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
