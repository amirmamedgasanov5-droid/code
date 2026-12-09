.class Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;
.super Ljava/lang/Object;
.source "Other_Audio_Broadcast_Service.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Potok"
.end annotation


# instance fields
.field indxPotok:I

.field final synthetic this$0:Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;I)V
    .locals 0

    .line 245
    iput-object p1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->this$0:Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    iput p2, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->indxPotok:I

    return-void
.end method

.method private newZagruz()V
    .locals 8

    const-string v0, "status"

    const-string v1, "ing.galgaev.quran.service.Other_Audio_Broadcast_Service"

    .line 259
    iget-object v2, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->this$0:Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    iget v3, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->indxPotok:I

    invoke-static {v2, v3}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->access$200(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;I)Ljava/lang/String;

    move-result-object v2

    .line 261
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->this$0:Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    iget-object v4, v4, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->vaiFolder:Ljava/lang/String;

    invoke-direct {v3, v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "POS \u0433\u0435\u043d\u0435\u0440\u0430\u0446\u0438\u0438 \u0423\u0420\u041b "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->this$0:Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    iget v6, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->indxPotok:I

    invoke-static {v5, v6}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->access$300(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "myLogs"

    invoke-static {v5, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    :try_start_0
    new-instance v4, Ljava/net/URL;

    iget-object v6, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->this$0:Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    iget v7, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->indxPotok:I

    invoke-static {v6, v7}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->access$300(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 268
    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v6

    const/16 v7, 0x2710

    .line 269
    invoke-virtual {v6, v7}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    .line 270
    invoke-virtual {v6}, Ljava/net/URLConnection;->connect()V

    .line 273
    new-instance v6, Ljava/io/BufferedInputStream;

    invoke-virtual {v4}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v6, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 274
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 276
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u043e\u0448\u043b\u0430 "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->indxPotok:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x400

    new-array v2, v2, [B

    .line 281
    :goto_0
    invoke-virtual {v6, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v5, -0x1

    if-eq v3, v5, :cond_0

    const/4 v5, 0x0

    .line 284
    invoke-virtual {v4, v2, v5, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 287
    :cond_0
    invoke-virtual {v4}, Ljava/io/OutputStream;->flush()V

    .line 288
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    .line 290
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 293
    iget-object v2, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->this$0:Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    invoke-static {v2}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->access$408(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;)I

    .line 295
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v3, 0x1bc

    .line 296
    invoke-virtual {v2, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v3, "maxfiles"

    .line 297
    iget-object v4, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->this$0:Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    invoke-static {v4}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->access$500(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;)I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v3, "result"

    .line 298
    iget-object v4, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->this$0:Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    invoke-static {v4}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->access$400(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 299
    iget-object v3, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->this$0:Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    invoke-virtual {v3, v2}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->sendBroadcast(Landroid/content/Intent;)V

    .line 302
    iget-object v2, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->this$0:Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    invoke-static {v2}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->access$400(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;)I

    move-result v2

    iget-object v3, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->this$0:Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    invoke-static {v3}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->access$500(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;)I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-lt v2, v3, :cond_1

    .line 303
    iget-object v2, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->this$0:Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x22b

    invoke-virtual {v3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v2, v0}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->sendBroadcast(Landroid/content/Intent;)V

    .line 304
    iget-object v0, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->this$0:Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 308
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 253
    iget-object v0, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->this$0:Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->access$000(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;)Z

    move-result v0

    iget-object v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->this$0:Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    invoke-static {v1}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->access$100(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 254
    invoke-direct {p0}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;->newZagruz()V

    :cond_0
    return-void
.end method
