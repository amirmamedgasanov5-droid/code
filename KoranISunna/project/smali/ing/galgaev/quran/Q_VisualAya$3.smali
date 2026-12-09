.class Ling/galgaev/quran/Q_VisualAya$3;
.super Ljava/lang/Object;
.source "Q_VisualAya.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_VisualAya;->setVideoBackground(Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_VisualAya;

.field final synthetic val$finalCompletePath:Ljava/lang/String;

.field final synthetic val$finalUrl_adr:Ljava/lang/String;

.field final synthetic val$finalVideoVer:Ljava/lang/String;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_VisualAya;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 676
    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya$3;->this$0:Ling/galgaev/quran/Q_VisualAya;

    iput-object p2, p0, Ling/galgaev/quran/Q_VisualAya$3;->val$finalCompletePath:Ljava/lang/String;

    iput-object p3, p0, Ling/galgaev/quran/Q_VisualAya$3;->val$finalVideoVer:Ljava/lang/String;

    iput-object p4, p0, Ling/galgaev/quran/Q_VisualAya$3;->val$finalUrl_adr:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 678
    new-instance p1, Ling/galgaev/quran/download/DownloadInetFile;

    iget-object p2, p0, Ling/galgaev/quran/Q_VisualAya$3;->this$0:Ling/galgaev/quran/Q_VisualAya;

    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$3;->val$finalCompletePath:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {p1, p2, v0, v2}, Ling/galgaev/quran/download/DownloadInetFile;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 680
    new-instance p2, Ling/galgaev/quran/Q_VisualAya$3$1;

    invoke-direct {p2, p0}, Ling/galgaev/quran/Q_VisualAya$3$1;-><init>(Ling/galgaev/quran/Q_VisualAya$3;)V

    invoke-virtual {p1, p2}, Ling/galgaev/quran/download/DownloadInetFile;->setDownloadListner(Ling/galgaev/quran/intrface/DownloadSteps;)V

    .line 706
    sget-object p2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya$3;->val$finalUrl_adr:Ljava/lang/String;

    aput-object v2, v0, v1

    invoke-virtual {p1, p2, v0}, Ling/galgaev/quran/download/DownloadInetFile;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method
