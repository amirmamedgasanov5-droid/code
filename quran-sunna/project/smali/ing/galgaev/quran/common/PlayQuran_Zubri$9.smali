.class Ling/galgaev/quran/common/PlayQuran_Zubri$9;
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

    .line 971
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 974
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2002(Ling/galgaev/quran/common/PlayQuran_Zubri;I)I

    .line 983
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2100(Ling/galgaev/quran/common/PlayQuran_Zubri;)I

    move-result v0

    const-string v2, "thread"

    const/4 v3, 0x1

    if-ne v0, v3, :cond_4

    .line 984
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$800(Ling/galgaev/quran/common/PlayQuran_Zubri;)I

    move-result v3

    invoke-static {v0, v3}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2002(Ling/galgaev/quran/common/PlayQuran_Zubri;I)I

    .line 992
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->getWordTime()I

    move-result v0

    if-ne v0, v1, :cond_0

    return-void

    .line 1000
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2000(Ling/galgaev/quran/common/PlayQuran_Zubri;)I

    move-result v1

    if-le v1, v0, :cond_1

    .line 1003
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$500(Ling/galgaev/quran/common/PlayQuran_Zubri;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$9$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$9$1;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri$9;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1020
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2300(Ling/galgaev/quran/common/PlayQuran_Zubri;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1022
    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x21

    invoke-virtual {v0, v3, v4}, Ljava/util/concurrent/TimeUnit;->sleep(J)V

    .line 1023
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2300(Ling/galgaev/quran/common/PlayQuran_Zubri;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1024
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    new-instance v1, Ljava/lang/Thread;

    iget-object v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v3, v3, Ling/galgaev/quran/common/PlayQuran_Zubri;->currentWordPositionMP:Ljava/lang/Runnable;

    invoke-direct {v1, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-static {v0, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2402(Ling/galgaev/quran/common/PlayQuran_Zubri;Ljava/lang/Thread;)Ljava/lang/Thread;

    .line 1025
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2400(Ling/galgaev/quran/common/PlayQuran_Zubri;)Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1028
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    const-string v0, "\u041e\u0428\u0418\u0411\u041a\u0410"

    .line 1029
    invoke-static {v2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const-string v0, "\u0421\u0422\u041e\u041f \u041f\u041e\u0422\u041e\u041a  isStopNextWordPotok"

    .line 1032
    invoke-static {v2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void

    :cond_4
    const-string v0, "\u0421\u0422\u041e\u041f \u041f\u041e\u0422\u041e\u041a mediaPlayer == null"

    .line 987
    invoke-static {v2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
