.class Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask$1;
.super Ljava/lang/Object;
.source "Quran_Audio_Service_rel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;)V
    .locals 0

    .line 2361
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask$1;->this$1:Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2364
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask$1;->this$1:Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$000(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask$1;->this$1:Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;

    iget-object v1, v1, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->msg:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
