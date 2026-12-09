.class Ling/galgaev/quran/activity/quran_zubri_pref$1;
.super Ljava/lang/Object;
.source "quran_zubri_pref.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/activity/quran_zubri_pref;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/quran_zubri_pref;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/quran_zubri_pref;)V
    .locals 0

    .line 277
    iput-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$1;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 282
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref$1;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    iget-object v0, v0, Ling/galgaev/quran/activity/quran_zubri_pref;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 284
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_0

    .line 292
    :pswitch_1
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$1;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    iget-object p1, p1, Ling/galgaev/quran/activity/quran_zubri_pref;->checkWordsTadjweed:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    const-string v1, "WordsTajweedChb"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 297
    :pswitch_2
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$1;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    iget-object p1, p1, Ling/galgaev/quran/activity/quran_zubri_pref;->checkTxtFormating:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    const-string v1, "ArabReshapeChb"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 313
    :pswitch_3
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$1;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    iget-object p1, p1, Ling/galgaev/quran/activity/quran_zubri_pref;->checkPwrOffline:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    const-string v1, "offlineDecode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 332
    :pswitch_4
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$1;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    iget-object p1, p1, Ling/galgaev/quran/activity/quran_zubri_pref;->checkSuperpower:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    const-string v1, "PWR_Player_ON"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 333
    new-instance p1, Ling/galgaev/quran/saview/VaiToast;

    iget-object v1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$1;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    const/16 v2, 0x11

    const/4 v3, 0x0

    const-string v4, "\u0412\u044b\u0439\u0434\u0438\u0442\u0435 \u0438 \u0432\u043e\u0439\u0434\u0438\u0442\u0435 \u0432\u043d\u043e\u0432\u044c \u0432 \u0440\u0435\u0436\u0438\u043c \u0417\u0430\u0443\u0447\u0438\u0442\u044c "

    invoke-direct {p1, v1, v4, v2, v3}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    goto :goto_0

    .line 287
    :pswitch_5
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$1;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    iget-object p1, p1, Ling/galgaev/quran/activity/quran_zubri_pref;->checkMark:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    const-string v1, "Podkrashivat_za_chtecom"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 324
    :pswitch_6
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$1;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    invoke-static {p1}, Ling/galgaev/quran/activity/quran_zubri_pref;->access$000(Ling/galgaev/quran/activity/quran_zubri_pref;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    const-string v1, "karetkaAyaTime"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 301
    :pswitch_7
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$1;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    iget-object p1, p1, Ling/galgaev/quran/activity/quran_zubri_pref;->checkFollow:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    const-string v1, "Sledovat_chtec"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 319
    :pswitch_8
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$1;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    iget-object p1, p1, Ling/galgaev/quran/activity/quran_zubri_pref;->checkDisplay:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    const-string v1, "ScreenOnAlways"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 328
    :pswitch_9
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$1;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    iget-object p1, p1, Ling/galgaev/quran/activity/quran_zubri_pref;->checkClickWord:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    const-string v1, "Clickable_Word"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 305
    :pswitch_a
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$1;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    iget-object p1, p1, Ling/galgaev/quran/activity/quran_zubri_pref;->checkCentre:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    const-string v1, "ArabCentre"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 339
    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void

    :pswitch_data_0
    .packed-switch 0x7f090092
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
