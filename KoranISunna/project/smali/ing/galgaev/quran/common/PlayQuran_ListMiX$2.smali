.class Ling/galgaev/quran/common/PlayQuran_ListMiX$2;
.super Ljava/lang/Object;
.source "PlayQuran_ListMiX.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_ListMiX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V
    .locals 0

    .line 224
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$2;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    const-string p1, "myLogs"

    const-string p2, "ListMiX Player !!!!!!onServiceConnected!!"

    .line 227
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$2;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    const/4 p2, 0x1

    iput-boolean p2, p1, Ling/galgaev/quran/common/PlayQuran_ListMiX;->isBoundPlayService:Z

    .line 230
    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->access$100(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V

    .line 238
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$2;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget p2, p1, Ling/galgaev/quran/common/PlayQuran_ListMiX;->nomerSuriInt:I

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$2;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget v0, v0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->nomerAyaPlayer:I

    invoke-virtual {p1, p2, v0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->resumePlayerSD(II)V

    .line 240
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$2;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->access$200(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "ListMiX Player !!!!!!!!!!!!!onServiceDisconnected!!"

    .line 244
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$2;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    const/4 v0, 0x0

    iput-boolean v0, p1, Ling/galgaev/quran/common/PlayQuran_ListMiX;->isBoundPlayService:Z

    return-void
.end method
