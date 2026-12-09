.class Ling/galgaev/quran/Q_PaperPage$1;
.super Ljava/lang/Object;
.source "Q_PaperPage.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/Q_PaperPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_PaperPage;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_PaperPage;)V
    .locals 0

    .line 383
    iput-object p1, p0, Ling/galgaev/quran/Q_PaperPage$1;->this$0:Ling/galgaev/quran/Q_PaperPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    const-string p1, "myLogs"

    const-string p2, "ListMiX Player !!!!!!onServiceConnected!!"

    .line 386
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 387
    iget-object p1, p0, Ling/galgaev/quran/Q_PaperPage$1;->this$0:Ling/galgaev/quran/Q_PaperPage;

    const/4 p2, 0x1

    iput-boolean p2, p1, Ling/galgaev/quran/Q_PaperPage;->isBoundPlayService:Z

    .line 389
    invoke-static {p1}, Ling/galgaev/quran/Q_PaperPage;->access$000(Ling/galgaev/quran/Q_PaperPage;)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "ListMiX Player !!!!!!!!!!!!!onServiceDisconnected!!"

    .line 403
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 404
    iget-object p1, p0, Ling/galgaev/quran/Q_PaperPage$1;->this$0:Ling/galgaev/quran/Q_PaperPage;

    const/4 v0, 0x0

    iput-boolean v0, p1, Ling/galgaev/quran/Q_PaperPage;->isBoundPlayService:Z

    return-void
.end method
