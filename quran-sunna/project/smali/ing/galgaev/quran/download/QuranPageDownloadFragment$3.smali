.class Ling/galgaev/quran/download/QuranPageDownloadFragment$3;
.super Ljava/lang/Object;
.source "QuranPageDownloadFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/download/QuranPageDownloadFragment;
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

    .line 165
    iput-object p1, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 169
    iget-object p1, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    invoke-static {p1}, Ling/galgaev/quran/download/QuranPageDownloadFragment;->access$000(Ling/galgaev/quran/download/QuranPageDownloadFragment;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 170
    iget-object p1, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p1}, Ling/galgaev/quran/download/QuranPageDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "stop"

    invoke-virtual {v0, v1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    iput-object v0, p1, Ling/galgaev/quran/download/QuranPageDownloadFragment;->intent:Landroid/content/Intent;

    .line 171
    iget-object p1, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    invoke-virtual {p1}, Ling/galgaev/quran/download/QuranPageDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    iget-object v0, v0, Ling/galgaev/quran/download/QuranPageDownloadFragment;->intent:Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 172
    iget-object p1, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ling/galgaev/quran/download/QuranPageDownloadFragment;->access$002(Ling/galgaev/quran/download/QuranPageDownloadFragment;Z)Z

    .line 173
    iget-object p1, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    invoke-static {p1}, Ling/galgaev/quran/download/QuranPageDownloadFragment;->access$200(Ling/galgaev/quran/download/QuranPageDownloadFragment;)V

    goto :goto_0

    .line 176
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p1}, Ling/galgaev/quran/download/QuranPageDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v1, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    iget-object v1, v1, Ling/galgaev/quran/download/QuranPageDownloadFragment;->musChoose:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    const-string v2, "mushaf"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    iput-object v0, p1, Ling/galgaev/quran/download/QuranPageDownloadFragment;->intent:Landroid/content/Intent;

    .line 177
    iget-object p1, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    invoke-virtual {p1}, Ling/galgaev/quran/download/QuranPageDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    iget-object v0, v0, Ling/galgaev/quran/download/QuranPageDownloadFragment;->intent:Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 178
    iget-object p1, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    invoke-static {p1}, Ling/galgaev/quran/download/QuranPageDownloadFragment;->access$100(Ling/galgaev/quran/download/QuranPageDownloadFragment;)V

    :goto_0
    return-void
.end method
