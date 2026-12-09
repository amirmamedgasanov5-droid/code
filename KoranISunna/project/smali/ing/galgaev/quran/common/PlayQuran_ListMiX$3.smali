.class Ling/galgaev/quran/common/PlayQuran_ListMiX$3;
.super Landroid/content/BroadcastReceiver;
.source "PlayQuran_ListMiX.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_ListMiX;->broadcast_Connection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V
    .locals 0

    .line 256
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 9

    const/4 p1, 0x0

    const-string v0, "status"

    .line 260
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "result"

    .line 261
    invoke-virtual {p2, v1, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    const-string v3, "myLogs"

    if-ne v0, v2, :cond_0

    const-string v4, "ListMiX MP_STATE_PLAYING"

    .line 265
    invoke-static {v3, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-static {v4}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->access$300(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V

    :cond_0
    const/4 v4, 0x2

    if-ne v0, v4, :cond_1

    const-string v4, "ListMiX MP_STATE_PAUSING"

    .line 270
    invoke-static {v3, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-static {v4}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->access$400(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V

    :cond_1
    const/16 v4, 0x9

    const-string v5, "result_2"

    if-ne v0, v4, :cond_2

    const-string v4, "ListMiX MP_STATE_END"

    .line 275
    invoke-static {v3, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-static {v4}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->access$400(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V

    .line 277
    invoke-virtual {p2, v5, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 278
    iget-object v6, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget-object v6, v6, Ling/galgaev/quran/common/PlayQuran_ListMiX;->link_UI:Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;

    iget-object v7, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget v7, v7, Ling/galgaev/quran/common/PlayQuran_ListMiX;->nomerAyaPlayer:I

    invoke-interface {v6, v4, v7}, Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;->audioStop(II)V

    :cond_2
    const/4 v4, 0x4

    if-ne v0, v4, :cond_3

    .line 283
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget-object v4, v4, Ling/galgaev/quran/common/PlayQuran_ListMiX;->link_UI:Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;

    invoke-interface {v4, v1}, Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;->audioBottom_Next(I)V

    :cond_3
    const/16 v4, 0x15

    if-ne v0, v4, :cond_4

    .line 287
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget-object v4, v4, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v4

    instance-of v4, v4, Ling/galgaev/quran/MyApp;

    if-eqz v4, :cond_4

    .line 288
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget-object v4, v4, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v4

    check-cast v4, Ling/galgaev/quran/MyApp;

    iget-object v4, v4, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    if-eqz v4, :cond_4

    .line 289
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget-object v4, v4, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v4

    check-cast v4, Ling/galgaev/quran/MyApp;

    iget-object v4, v4, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {v4, v1, v2}, Ling/galgaev/quran/Q_ListMiX;->someEvent(II)V

    :cond_4
    const/4 v4, 0x5

    if-ne v0, v4, :cond_5

    .line 293
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget-object v4, v4, Ling/galgaev/quran/common/PlayQuran_ListMiX;->link_UI:Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;

    invoke-interface {v4, v1}, Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;->audioBottom_Previous(I)V

    :cond_5
    const/4 v4, 0x6

    const/16 v6, 0x8

    if-ne v0, v4, :cond_6

    const-string v4, "ListMiX MP_PUSH_STOP"

    .line 298
    invoke-static {v3, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 300
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-virtual {v4}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->unBindService()V

    .line 301
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget-object v4, v4, Ling/galgaev/quran/common/PlayQuran_ListMiX;->player_panel:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 302
    invoke-virtual {p2, v5, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 303
    iget-object v7, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget-object v7, v7, Ling/galgaev/quran/common/PlayQuran_ListMiX;->link_UI:Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;

    iget-object v8, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget v8, v8, Ling/galgaev/quran/common/PlayQuran_ListMiX;->nomerAyaPlayer:I

    invoke-interface {v7, v4, v8}, Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;->audioStop(II)V

    .line 304
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-static {v4}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->access$500(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V

    :cond_6
    const/16 v4, 0x16

    if-ne v0, v4, :cond_7

    .line 310
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget-object v4, v4, Ling/galgaev/quran/common/PlayQuran_ListMiX;->link_UI:Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;

    invoke-interface {v4, p1}, Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;->audioError(I)V

    :cond_7
    const/16 v4, 0xc

    if-ne v0, v4, :cond_8

    const-string v4, "ListMiX MP_UI_HIDE_PLAY_PANEL"

    .line 316
    invoke-static {v3, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 317
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget-object v4, v4, Ling/galgaev/quran/common/PlayQuran_ListMiX;->player_panel:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_8
    const/16 v4, 0xb

    if-ne v0, v4, :cond_9

    const-string v4, "ListMiX MP_UI_NEXT_STEP"

    .line 321
    invoke-static {v3, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "MP_TEXT_PLAYING"

    .line 323
    invoke-virtual {p2, v4, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 324
    invoke-virtual {p2, v5, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 325
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget-object v4, v4, Ling/galgaev/quran/common/PlayQuran_ListMiX;->link_UI:Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;

    invoke-interface {v4, v2, p1, v1}, Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;->audioNextStep(III)V

    :cond_9
    const/16 p1, 0x2bc

    if-ne v0, p1, :cond_a

    .line 330
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    const-string v2, "message"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->loadingPanelInit(Ljava/lang/String;)V

    :cond_a
    const/16 p1, 0x2bd

    if-ne v0, p1, :cond_b

    .line 333
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->access$600(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V

    .line 335
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, " UI set Progress Result - "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->access$700(Ling/galgaev/quran/common/PlayQuran_ListMiX;)Landroid/widget/ProgressBar;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_b
    const/16 p1, 0x2be

    if-ne v0, p1, :cond_c

    .line 340
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;->this$0:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->access$500(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V

    :cond_c
    return-void
.end method
