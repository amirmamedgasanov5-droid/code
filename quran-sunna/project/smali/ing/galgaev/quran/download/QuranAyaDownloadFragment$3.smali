.class Ling/galgaev/quran/download/QuranAyaDownloadFragment$3;
.super Ljava/lang/Object;
.source "QuranAyaDownloadFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/download/QuranAyaDownloadFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/download/QuranAyaDownloadFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/download/QuranAyaDownloadFragment;)V
    .locals 0

    .line 170
    iput-object p1, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 174
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p1}, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/service/PNG_Aya_Broadcast_Service;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "task"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    iput-object v0, p1, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->intent:Landroid/content/Intent;

    .line 176
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    invoke-virtual {p1}, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    iget-object v0, v0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->intent:Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method
