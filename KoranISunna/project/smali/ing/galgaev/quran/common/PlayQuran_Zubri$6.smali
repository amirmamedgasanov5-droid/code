.class Ling/galgaev/quran/common/PlayQuran_Zubri$6;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri;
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

    .line 697
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$6;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 701
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$6;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1100(Ling/galgaev/quran/common/PlayQuran_Zubri;)I

    move-result v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1002(Ling/galgaev/quran/common/PlayQuran_Zubri;I)I

    .line 702
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$6;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$900(Ling/galgaev/quran/common/PlayQuran_Zubri;)Landroid/widget/SeekBar;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$6;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1000(Ling/galgaev/quran/common/PlayQuran_Zubri;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    return-void
.end method
