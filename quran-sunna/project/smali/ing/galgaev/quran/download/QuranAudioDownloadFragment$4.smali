.class Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;
.super Ljava/lang/Object;
.source "QuranAudioDownloadFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/download/QuranAudioDownloadFragment;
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

    .line 327
    iput-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 331
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object p1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->suriNaZakachku:Ljava/util/ArrayList;

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object p1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->suriNaZakachku:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_0

    .line 332
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-virtual {p1}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-string v1, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0441\u0443\u0440\u044b"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 337
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object p1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    .line 338
    iget-object v1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-virtual {v1}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-static {v2}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->access$400(Ling/galgaev/quran/download/QuranAudioDownloadFragment;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 339
    iget-object v2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    aget-object v1, v1, p1

    iput-object v1, v2, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->chtec:Ljava/lang/String;

    .line 340
    iget-object v1, v2, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->chtec:Ljava/lang/String;

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    iget-object v1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iput-boolean v0, v1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->keyStaticData:Z

    .line 345
    iget v1, v1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->fileType:I

    iget-object v3, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget v3, v3, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->TRANSLATES:I

    if-lt v1, v3, :cond_4

    if-nez p1, :cond_1

    .line 348
    iget-object v1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    const/16 v3, 0x66

    iput v3, v1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->fileType:I

    goto :goto_0

    :cond_1
    if-ne p1, v0, :cond_2

    .line 350
    iget-object v1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    const/16 v3, 0x67

    iput v3, v1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->fileType:I

    goto :goto_0

    :cond_2
    const/4 v1, 0x2

    if-ne p1, v1, :cond_3

    .line 352
    iget-object v1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    const/16 v3, 0x68

    iput v3, v1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->fileType:I

    goto :goto_0

    :cond_3
    const/4 v1, 0x3

    if-ne p1, v1, :cond_4

    .line 356
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    const/16 v1, 0x69

    iput v1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->fileType:I

    .line 357
    new-instance v1, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p1}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const/16 v2, 0x11

    const-string v3, "\u041d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e - \u0412 \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u043a\u0435"

    invoke-direct {v1, p1, v3, v2, v0}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void

    .line 366
    :cond_4
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0417\u0410\u041f\u0423\u0421\u041a \u0421\u0415\u0420\u0412\u0418\u0421\u0410 \u0422\u0438\u043f \u0444\u0430\u043b\u0430"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget v3, v3, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->fileType:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ; \u043f\u043e\u0437\u0438\u0446\u0438\u044f "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ; \u043d\u0430 \u0437\u0430\u0447\u0430\u043a\u0443 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object v3, v3, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->suriNaZakachku:Ljava/util/ArrayList;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 371
    iget-object v1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    new-instance v2, Landroid/content/Intent;

    invoke-virtual {v1}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    const-class v5, Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-direct {v2, v3, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v3, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object v3, v3, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->suriNaZakachku:Ljava/util/ArrayList;

    const-string v5, "sursNums"

    .line 372
    invoke-virtual {v2, v5, v3}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    move-result-object v2

    iget-object v3, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object v3, v3, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->chtec:Ljava/lang/String;

    const-string v5, "chtec"

    .line 373
    invoke-virtual {v2, v5, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    iget-object v3, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget v3, v3, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->fileType:I

    const-string v5, "fileType"

    invoke-virtual {v2, v5, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    iget-object v3, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object v3, v3, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->cbCheckOnLine:Landroid/widget/CheckBox;

    invoke-virtual {v3}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v3

    const-string v5, "onLineCheck"

    invoke-virtual {v2, v5, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v2

    iput-object v2, v1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->intent:Landroid/content/Intent;

    .line 376
    iget-object v1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-virtual {v1}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object v2, v2, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->intent:Landroid/content/Intent;

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 381
    iget-object v1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object v1, v1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "Dynamic_chtec"

    .line 383
    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 385
    iget-object v2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget v2, v2, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->fileType:I

    iget-object v3, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget v3, v3, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->AYA:I

    const-string v5, "Bez_intervalnoe_chtenie"

    if-ne v2, v3, :cond_5

    .line 386
    invoke-interface {v1, v5, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 387
    iget-object v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object v0, v0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->chtec:Ljava/lang/String;

    const-string v2, "SelectedChtecInterval"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v0, "Indx_Chtec_Interval"

    .line 388
    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    .line 389
    :cond_5
    iget-object v2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget v2, v2, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->fileType:I

    iget-object v3, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget v3, v3, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->SURA:I

    if-ne v2, v3, :cond_6

    .line 390
    invoke-interface {v1, v5, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 391
    iget-object v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object v0, v0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->chtec:Ljava/lang/String;

    const-string v2, "SelectedChtecBezintrvl"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v0, "Indx_Chtec_Bezintrvl"

    .line 392
    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 395
    :cond_6
    :goto_1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 396
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object p1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    invoke-virtual {p1, v4}, Landroid/widget/Button;->setEnabled(Z)V

    .line 398
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    iget-object p1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->logBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->setLength(I)V

    return-void
.end method
