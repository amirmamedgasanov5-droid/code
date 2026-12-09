.class Ling/galgaev/quran/service/Quran_Audio_Service$3;
.super Ljava/lang/Object;
.source "Quran_Audio_Service.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/service/Quran_Audio_Service;->playSURA()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/Quran_Audio_Service;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V
    .locals 0

    .line 1114
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$3;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1119
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$3;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$3;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$300(Ling/galgaev/quran/service/Quran_Audio_Service;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$400(Ling/galgaev/quran/service/Quran_Audio_Service;I)I

    move-result v0

    const/16 v1, 0x64

    .line 1124
    :cond_0
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$3;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$500(Ling/galgaev/quran/service/Quran_Audio_Service;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 1127
    :cond_1
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$3;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget-object v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2, v0}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 1129
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$3;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget-object v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_2

    .line 1130
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$3;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget-object v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->start()V

    .line 1133
    :cond_2
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    int-to-long v3, v1

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/TimeUnit;->sleep(J)V

    add-int/lit8 v1, v1, 0x64

    const/16 v2, 0x640

    if-ne v1, v2, :cond_3

    .line 1137
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$3;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$3;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$600(Ling/galgaev/quran/service/Quran_Audio_Service;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " - \u043d\u0435 \u043c\u043e\u0433\u0443 \u0432\u043e\u0441\u043f\u0440\u043e\u0438\u0437\u0432\u0435\u0441\u0442\u0438 \u0410\u044f\u0442, \u0432\u043e\u0437\u043c\u0436\u043d\u043e \u0431\u0438\u0442\u044b\u0439 \u0444\u0430\u0439\u043b"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$700(Ling/galgaev/quran/service/Quran_Audio_Service;Ljava/lang/String;)V

    .line 1146
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$3;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->killPlayer()V

    goto :goto_0

    .line 1155
    :cond_3
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$3;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget-object v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_4

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$3;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget-object v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v2

    if-le v2, v0, :cond_0

    .line 1158
    :cond_4
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$3;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$800(Ling/galgaev/quran/service/Quran_Audio_Service;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 1162
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    return-void
.end method
