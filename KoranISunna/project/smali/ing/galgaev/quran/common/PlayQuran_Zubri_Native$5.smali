.class Ling/galgaev/quran/common/PlayQuran_Zubri_Native$5;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri_Native.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->AyaDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

.field final synthetic val$paya:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)V
    .locals 0

    .line 1051
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$5;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$5;->val$paya:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1057
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$5;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$000(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0410\u044f\u0442 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$5;->val$paya:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " (\u0447\u0442\u0435\u0446 ... ) \u043d\u0435\u0442 \u043d\u0430 SD\n\u0438 \u043d\u0435\u0442 \u0418\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430 (\u0441\u043a\u0430\u0447\u0430\u0442\u044c)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x11

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    .line 1060
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$5;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->stateStop()V

    return-void
.end method
