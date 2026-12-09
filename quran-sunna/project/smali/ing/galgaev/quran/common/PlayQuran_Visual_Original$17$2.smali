.class Ling/galgaev/quran/common/PlayQuran_Visual_Original$17$2;
.super Ljava/lang/Object;
.source "PlayQuran_Visual_Original.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;)V
    .locals 0

    .line 1719
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17$2;->this$1:Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1723
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17$2;->this$1:Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;->val$eReverb:Landroid/media/audiofx/EnvironmentalReverb;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17$2;->this$1:Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;

    iget-object v1, v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget v1, v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rever:I

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbLevel(S)V

    return-void
.end method
