.class Ling/galgaev/quran/common/PlayQuran_Visual_Original$4;
.super Ljava/lang/Object;
.source "PlayQuran_Visual_Original.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Visual_Original;->niceReadQuranMPend()Z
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

    .line 516
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 520
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->releaseMP()V

    .line 522
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    if-eqz v0, :cond_0

    .line 523
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_VisualAya;->finish()V

    :cond_0
    return-void
.end method
