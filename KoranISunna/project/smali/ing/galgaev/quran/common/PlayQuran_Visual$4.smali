.class Ling/galgaev/quran/common/PlayQuran_Visual$4;
.super Ljava/lang/Object;
.source "PlayQuran_Visual.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_Visual;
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

    .line 496
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 499
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0421\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u043f\u0440\u043e\u0438\u0433\u0440\u044b\u0432\u0430\u0442\u0435\u043b\u044f "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget v1, v1, Ling/galgaev/quran/common/PlayQuran_Visual;->mediaPlayerState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 500
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v0, "\u0417\u0430\u043f\u0438\u0441\u044c \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430 "

    const v2, 0x7f0801e7

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_1

    .line 591
    :sswitch_0
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$000(Ling/galgaev/quran/common/PlayQuran_Visual;)Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "pref_Quran_Visual"

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 592
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "ChooseFont_Perevod"

    const-string v2, "lastFontPrefChoose"

    .line 594
    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "ChooseFont_Arab"

    .line 596
    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 598
    :cond_0
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 600
    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_1

    .line 547
    :sswitch_1
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    const/4 v3, 0x6

    invoke-static {p1, v3}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$1400(Ling/galgaev/quran/common/PlayQuran_Visual;I)V

    .line 548
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$100(Ling/galgaev/quran/common/PlayQuran_Visual;)Ling/galgaev/quran/service/RecordService;

    move-result-object p1

    invoke-virtual {p1}, Ling/galgaev/quran/service/RecordService;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 549
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$100(Ling/galgaev/quran/common/PlayQuran_Visual;)Ling/galgaev/quran/service/RecordService;

    move-result-object p1

    invoke-virtual {p1}, Ling/galgaev/quran/service/RecordService;->stopRecord()V

    .line 550
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual;->btRecord:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 552
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 583
    :sswitch_2
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 584
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$000(Ling/galgaev/quran/common/PlayQuran_Visual;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Ling/galgaev/quran/activity/AudioDlg_Activity;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v0, "otKogoPrishel"

    const-string v1, "pref_Quran_VisualPlayer"

    .line 585
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 586
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$000(Ling/galgaev/quran/common/PlayQuran_Visual;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_1

    .line 504
    :sswitch_3
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$100(Ling/galgaev/quran/common/PlayQuran_Visual;)Ling/galgaev/quran/service/RecordService;

    move-result-object p1

    invoke-virtual {p1}, Ling/galgaev/quran/service/RecordService;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 505
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$100(Ling/galgaev/quran/common/PlayQuran_Visual;)Ling/galgaev/quran/service/RecordService;

    move-result-object p1

    invoke-virtual {p1}, Ling/galgaev/quran/service/RecordService;->stopRecord()V

    .line 506
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual;->btRecord:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 509
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 513
    :cond_1
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$000(Ling/galgaev/quran/common/PlayQuran_Visual;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\u0412\u0438\u0434\u0435\u043e\u0437\u0430\u043f\u0438\u0441\u044c"

    .line 514
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u0417\u0430\u043f\u0438\u0441\u0430\u0442\u044c \u0432\u0438\u0434\u0435\u043e \u0441 \u044d\u043a\u0440\u0430\u043d\u0430?"

    .line 515
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x7f1001ee

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Visual$4$2;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Visual$4$2;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual$4;)V

    .line 516
    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x7f1000bd

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Visual$4$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Visual$4$1;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual$4;)V

    .line 533
    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x1080027

    .line 539
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setIcon(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 540
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    goto :goto_1

    .line 560
    :sswitch_4
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual;->mediaPlayerState:I

    if-nez p1, :cond_3

    .line 562
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget-boolean p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual;->isBoundPlayService:Z

    if-nez p1, :cond_2

    .line 564
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$1500(Ling/galgaev/quran/common/PlayQuran_Visual;)V

    .line 565
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$1600(Ling/galgaev/quran/common/PlayQuran_Visual;)V

    .line 567
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$1000(Ling/galgaev/quran/common/PlayQuran_Visual;)I

    move-result v0

    invoke-virtual {p1, v0}, Ling/galgaev/quran/common/PlayQuran_Visual;->playAyaNow(I)V

    goto :goto_1

    .line 570
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    const/4 v0, 0x7

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$1400(Ling/galgaev/quran/common/PlayQuran_Visual;I)V

    goto :goto_1

    .line 575
    :sswitch_5
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    const/4 v0, 0x4

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$1400(Ling/galgaev/quran/common/PlayQuran_Visual;I)V

    goto :goto_1

    .line 579
    :sswitch_6
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    const/4 v0, 0x5

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$1400(Ling/galgaev/quran/common/PlayQuran_Visual;I)V

    :cond_4
    :goto_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f0901d4 -> :sswitch_6
        0x7f0901de -> :sswitch_5
        0x7f0901e0 -> :sswitch_4
        0x7f0901e6 -> :sswitch_3
        0x7f0901e8 -> :sswitch_2
        0x7f0901eb -> :sswitch_1
        0x7f090315 -> :sswitch_0
    .end sparse-switch
.end method
