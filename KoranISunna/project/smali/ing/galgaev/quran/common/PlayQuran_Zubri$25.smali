.class Ling/galgaev/quran/common/PlayQuran_Zubri$25;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri;->resetAllListUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 2017
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$25;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2020
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$25;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    const/4 v1, -0x1

    invoke-interface {v0, v1}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->setPlayingAyaNow(I)V

    .line 2021
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$25;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->notifyDataSetChanged()V

    return-void
.end method
