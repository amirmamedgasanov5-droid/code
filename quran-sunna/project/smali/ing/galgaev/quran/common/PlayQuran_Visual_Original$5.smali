.class Ling/galgaev/quran/common/PlayQuran_Visual_Original$5;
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

    .line 529
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$5;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 533
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$5;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    if-eqz v0, :cond_0

    .line 534
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$5;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    iget-boolean v0, v0, Ling/galgaev/quran/Q_VisualAya;->isActivityResumed:Z

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$5;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1000(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    or-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 535
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$5;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_VisualAya;->hideUi()V

    .line 536
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$5;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1100(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    :cond_0
    return-void
.end method
