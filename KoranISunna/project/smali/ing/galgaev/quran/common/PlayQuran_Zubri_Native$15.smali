.class Ling/galgaev/quran/common/PlayQuran_Zubri_Native$15;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri_Native.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->resetAllListUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 1885
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$15;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1888
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$15;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    const/4 v1, -0x1

    invoke-interface {v0, v1}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->setPlayingAyaNow(I)V

    .line 1889
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$15;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->notifyDataSetChanged()V

    return-void
.end method
