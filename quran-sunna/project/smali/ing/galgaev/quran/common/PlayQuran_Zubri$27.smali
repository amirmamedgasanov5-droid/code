.class Ling/galgaev/quran/common/PlayQuran_Zubri$27;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri;->statePlay()V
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

    .line 2051
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$27;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2056
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$27;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btPlayPause:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$27;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget v1, v1, Ling/galgaev/quran/common/PlayQuran_Zubri;->ic_pause_res_id:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 2057
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$27;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2102(Ling/galgaev/quran/common/PlayQuran_Zubri;I)I

    return-void
.end method
