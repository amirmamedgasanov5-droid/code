.class Ling/galgaev/quran/activity/Krepost_Activity$7;
.super Ljava/lang/Object;
.source "Krepost_Activity.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/Krepost_Activity;->bindServicePlayer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/Krepost_Activity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/Krepost_Activity;)V
    .locals 0

    .line 891
    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity$7;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "Krepost_Activity onServiceConnected!!"

    .line 893
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 894
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity$7;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    const/4 v0, 0x1

    iput-boolean v0, p1, Ling/galgaev/quran/activity/Krepost_Activity;->bound:Z

    .line 897
    check-cast p2, Ling/galgaev/quran/service/BonusPlayerService$MyBinder;

    invoke-virtual {p2}, Ling/galgaev/quran/service/BonusPlayerService$MyBinder;->getService()Ling/galgaev/quran/service/BonusPlayerService;

    move-result-object p2

    iput-object p2, p1, Ling/galgaev/quran/activity/Krepost_Activity;->playerService:Ling/galgaev/quran/service/BonusPlayerService;

    .line 900
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity$7;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    iget-object p1, p1, Ling/galgaev/quran/activity/Krepost_Activity;->playerService:Ling/galgaev/quran/service/BonusPlayerService;

    invoke-virtual {p1}, Ling/galgaev/quran/service/BonusPlayerService;->refreshPlayerData()V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "Krepost_Activity onServiceDisconnected!!"

    .line 904
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 905
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity$7;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    const/4 v0, 0x0

    iput-boolean v0, p1, Ling/galgaev/quran/activity/Krepost_Activity;->bound:Z

    return-void
.end method
