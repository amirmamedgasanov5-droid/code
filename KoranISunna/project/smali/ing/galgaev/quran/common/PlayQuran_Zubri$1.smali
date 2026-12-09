.class Ling/galgaev/quran/common/PlayQuran_Zubri$1;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri;->restoreCounterList()V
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

    .line 271
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$1;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 274
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$1;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$1;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$000(Ling/galgaev/quran/common/PlayQuran_Zubri;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->restoreCounter(Ljava/util/List;)V

    return-void
.end method
