.class Ling/galgaev/quran/common/PlayQuran_Visual_Original$6;
.super Ljava/lang/Object;
.source "PlayQuran_Visual_Original.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_Visual_Original;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V
    .locals 0

    .line 550
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$6;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 555
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$6;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1100(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    .line 558
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$6;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-virtual {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->releaseMP()V

    return-void
.end method
