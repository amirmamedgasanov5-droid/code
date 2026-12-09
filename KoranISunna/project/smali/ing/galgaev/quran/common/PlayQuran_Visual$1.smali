.class Ling/galgaev/quran/common/PlayQuran_Visual$1;
.super Ljava/lang/Object;
.source "PlayQuran_Visual.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Visual;->bindServicePlayer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Visual;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Visual;)V
    .locals 0

    .line 164
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$1;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "PlayQuran_Visual Player onServiceConnected!!"

    .line 167
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$1;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    const/4 v0, 0x1

    iput-boolean v0, p1, Ling/galgaev/quran/common/PlayQuran_Visual;->isBoundPlayService:Z

    .line 174
    check-cast p2, Ling/galgaev/quran/service/Quran_Audio_Service$MyBinder;

    invoke-virtual {p2}, Ling/galgaev/quran/service/Quran_Audio_Service$MyBinder;->getService()Ling/galgaev/quran/service/Quran_Audio_Service;

    move-result-object p2

    iput-object p2, p1, Ling/galgaev/quran/common/PlayQuran_Visual;->playerService:Ling/galgaev/quran/service/Quran_Audio_Service;

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "PlayQuran_Visual Player onServiceDisconnected!!"

    .line 179
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$1;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    const/4 v0, 0x0

    iput-boolean v0, p1, Ling/galgaev/quran/common/PlayQuran_Visual;->isBoundPlayService:Z

    return-void
.end method
