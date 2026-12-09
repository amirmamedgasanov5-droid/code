.class Ling/galgaev/quran/download/QuranAudioDownloadFragment$5;
.super Ljava/lang/Object;
.source "QuranAudioDownloadFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/download/QuranAudioDownloadFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/download/QuranAudioDownloadFragment;)V
    .locals 0

    .line 404
    iput-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$5;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 407
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$5;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object p1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->dlgChooseSura:Landroid/app/DialogFragment;

    iget-object v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$5;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-virtual {v0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    const-string v1, "dlgChooseSura"

    invoke-virtual {p1, v0, v1}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method
