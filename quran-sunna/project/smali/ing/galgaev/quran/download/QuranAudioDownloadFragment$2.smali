.class Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;
.super Landroid/content/BroadcastReceiver;
.source "QuranAudioDownloadFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/download/QuranAudioDownloadFragment;->mainConnection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/download/QuranAudioDownloadFragment;)V
    .locals 0

    .line 227
    iput-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 7

    const/4 p1, 0x0

    const-string v0, "status"

    .line 232
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "result"

    .line 233
    invoke-virtual {p2, v1, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "message"

    .line 235
    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 238
    iget-object v3, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-boolean v3, v3, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->keyStaticData:Z

    if-eqz v3, :cond_0

    .line 239
    iget-object v3, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iput-boolean p1, v3, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->keyStaticData:Z

    const-string v3, "staticData"

    .line 240
    invoke-virtual {p2, v3}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object p2

    const-string v3, "\u0418\u0434\u0435\u0442 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0410\u0443\u0434\u0438\u043e \u0444\u0430\u0439\u043b\u043e\u0432"

    .line 243
    iget-object v4, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object v4, v4, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    invoke-virtual {v4, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 244
    iget-object v4, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object v4, v4, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->btSelectSurs:Landroid/widget/Button;

    invoke-virtual {v4, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 246
    iget-object v4, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object v4, v4, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->tvKachaem:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    iget-object v4, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object v4, v4, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->progressALL:Landroid/widget/ProgressBar;

    aget v5, p2, p1

    invoke-virtual {v4, v5}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 248
    iget-object v4, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object v4, v4, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->tv_all:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0412\u0441\u0435\u0433\u043e: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget p1, p2, p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    const-string v3, ""

    :goto_0
    const/16 p1, 0x14d

    if-ne v0, p1, :cond_1

    .line 253
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object p1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->progressFile:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_1
    const/16 p1, 0x1bc

    if-ne v0, p1, :cond_4

    .line 258
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object p1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->progressALL:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 260
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget p1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->fileType:I

    iget-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget p2, p2, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->AYA:I

    if-ne p1, p2, :cond_2

    .line 261
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " \u0410\u044f\u0442"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    .line 262
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget p1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->fileType:I

    iget-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget p2, p2, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->SURA:I

    if-ne p1, p2, :cond_3

    .line 263
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " \u0421\u0443\u0440\u0430"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 265
    :cond_3
    :goto_1
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object p1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->tv_now:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    const/16 p1, 0x22b

    if-ne v0, p1, :cond_5

    .line 270
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object p1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 271
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object p1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->btSelectSurs:Landroid/widget/Button;

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 272
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object p1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->tvKachaem:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    const/16 p1, 0x3e7

    if-ne v0, p1, :cond_6

    .line 277
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object p1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->tv_now:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_6
    const/16 p1, 0x3e8

    if-ne v0, p1, :cond_7

    .line 283
    :try_start_0
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-static {p1, v2}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->access$300(Ling/galgaev/quran/download/QuranAudioDownloadFragment;Ljava/lang/String;)V

    .line 284
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object p1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->tv_log:Landroid/widget/TextView;

    iget-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object p2, p2, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->logBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 288
    :catch_0
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-virtual {p1}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/16 v3, 0x11

    const/16 v4, 0x14

    const/4 v5, 0x0

    const-string v2, "\u041e\u0448\u0438\u0431\u043a\u0430 \u043d\u0435 \u043c\u043e\u0433\u0443 \u0432\u044b\u0432\u0435\u0441\u0442\u0438 \u043b\u043e\u0433 \u0437\u0430\u043a\u0430\u0447\u043a\u0438"

    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    :cond_7
    :goto_2
    return-void
.end method
