.class Ling/galgaev/quran/common/PlayQuran_Visual$3;
.super Landroid/content/BroadcastReceiver;
.source "PlayQuran_Visual.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Visual;->broadcast_Connection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Visual;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Visual;)V
    .locals 0

    .line 242
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6

    const/4 p1, 0x0

    const-string v0, "status"

    .line 246
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "result"

    .line 247
    invoke-virtual {p2, v1, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 249
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "broadcast_Connection - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x9

    const/4 v3, 0x1

    const/16 v4, 0x1f4

    if-ne v0, v4, :cond_2

    const-string v4, "\u041f\u041b\u0415\u0415\u0415\u0420 - "

    .line 252
    invoke-static {v2, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-ne p1, v3, :cond_0

    const-string v4, "\u041f\u041b\u0415\u0415\u0415\u0420 - MP_STATE_PLAYING"

    .line 254
    invoke-static {v2, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-ne p1, v1, :cond_1

    const-string v4, "\u041f\u041b\u0415\u0415\u0415\u0420 - MP_STATE_END"

    .line 257
    invoke-static {v2, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget-object v4, v4, Ling/galgaev/quran/common/PlayQuran_Visual;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    if-eqz v4, :cond_1

    .line 260
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget-object v4, v4, Ling/galgaev/quran/common/PlayQuran_Visual;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    iget-boolean v4, v4, Ling/galgaev/quran/Q_VisualAya;->isActivityResumed:Z

    iget-object v5, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {v5}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$200(Ling/galgaev/quran/common/PlayQuran_Visual;)Z

    move-result v5

    xor-int/2addr v5, v3

    or-int/2addr v4, v5

    if-eqz v4, :cond_1

    .line 261
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget-object v4, v4, Ling/galgaev/quran/common/PlayQuran_Visual;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v4}, Ling/galgaev/quran/Q_VisualAya;->hideUi()V

    .line 262
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget-object v4, v4, Ling/galgaev/quran/common/PlayQuran_Visual;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v4}, Ling/galgaev/quran/Q_VisualAya;->playerEnd()V

    :cond_1
    const/16 v4, 0x65

    if-ne p1, v4, :cond_2

    const-string v4, "\u041f\u041b\u0415\u0415\u0415\u0420 - MP_TURN_OFF"

    .line 267
    invoke-static {v2, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 269
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget-object v4, v4, Ling/galgaev/quran/common/PlayQuran_Visual;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    if-eqz v4, :cond_2

    .line 270
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget-object v4, v4, Ling/galgaev/quran/common/PlayQuran_Visual;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v4}, Ling/galgaev/quran/Q_VisualAya;->finish()V

    :cond_2
    if-ne v0, v3, :cond_3

    .line 277
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {v4}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$300(Ling/galgaev/quran/common/PlayQuran_Visual;)V

    :cond_3
    const/4 v4, 0x2

    if-ne v0, v4, :cond_4

    .line 281
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {v4}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$400(Ling/galgaev/quran/common/PlayQuran_Visual;)V

    :cond_4
    if-ne v0, v1, :cond_5

    .line 285
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$500(Ling/galgaev/quran/common/PlayQuran_Visual;)V

    :cond_5
    const/16 v1, 0x15

    if-ne v0, v1, :cond_6

    .line 293
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {v1, p1}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$602(Ling/galgaev/quran/common/PlayQuran_Visual;I)I

    .line 294
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget-object v1, v1, Ling/galgaev/quran/common/PlayQuran_Visual;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v1, p1, v3}, Ling/galgaev/quran/Q_VisualAya;->changeVisaulAya(II)V

    :cond_6
    const/4 v1, 0x6

    if-ne v0, v1, :cond_7

    .line 304
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$700(Ling/galgaev/quran/common/PlayQuran_Visual;)V

    .line 305
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$800(Ling/galgaev/quran/common/PlayQuran_Visual;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 306
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$900(Ling/galgaev/quran/common/PlayQuran_Visual;)V

    :cond_7
    const/16 v1, 0xb

    if-ne v0, v1, :cond_8

    const-string v1, "PlayQuran_Visual MP_UI_NEXT_STEP()"

    .line 314
    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 316
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {v1, p1}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$1002(Ling/galgaev/quran/common/PlayQuran_Visual;I)I

    .line 317
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$1100(Ling/galgaev/quran/common/PlayQuran_Visual;)V

    :cond_8
    const/16 v1, 0x2bc

    if-ne v0, v1, :cond_9

    .line 322
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    const-string v2, "message"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ling/galgaev/quran/common/PlayQuran_Visual;->loadingPanelInit(Ljava/lang/String;)V

    :cond_9
    const/16 p2, 0x2bd

    if-ne v0, p2, :cond_a

    .line 325
    iget-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {p2}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$1200(Ling/galgaev/quran/common/PlayQuran_Visual;)V

    .line 326
    iget-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget-object p2, p2, Ling/galgaev/quran/common/PlayQuran_Visual;->myProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p2, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_a
    const/16 p1, 0x2be

    if-ne v0, p1, :cond_b

    .line 331
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual;->loading_panel:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_b

    .line 332
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual;->loading_panel:Landroid/widget/LinearLayout;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_b
    const p1, 0x18a92

    if-ne v0, p1, :cond_c

    .line 336
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual;->btRecord:Landroid/widget/ImageView;

    const p2, 0x7f0801e7

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_c
    return-void
.end method
