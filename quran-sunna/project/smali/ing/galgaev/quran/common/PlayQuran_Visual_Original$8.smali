.class Ling/galgaev/quran/common/PlayQuran_Visual_Original$8;
.super Ljava/lang/Object;
.source "PlayQuran_Visual_Original.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Visual_Original;->fileDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

.field final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;Ljava/lang/String;)V
    .locals 0

    .line 843
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$8;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$8;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 849
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$8;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$300(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$8;->val$message:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 850
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$8;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1300(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    return-void
.end method
