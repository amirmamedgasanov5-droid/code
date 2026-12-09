.class Ling/galgaev/quran/activity/Show_other_pref$1;
.super Ljava/lang/Object;
.source "Show_other_pref.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/activity/Show_other_pref;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/Show_other_pref;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/Show_other_pref;)V
    .locals 0

    .line 88
    iput-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref$1;->this$0:Ling/galgaev/quran/activity/Show_other_pref;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 92
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 93
    iget-object v1, p0, Ling/galgaev/quran/activity/Show_other_pref$1;->this$0:Ling/galgaev/quran/activity/Show_other_pref;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Ling/galgaev/quran/activity/Show_other_pref;->access$002(Ling/galgaev/quran/activity/Show_other_pref;Z)Z

    .line 94
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v1, "shower_pref"

    const-string v2, "otKogoPrishel"

    const/4 v3, 0x0

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_0

    .line 133
    :pswitch_1
    iget-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref$1;->this$0:Ling/galgaev/quran/activity/Show_other_pref;

    iget-object p1, p1, Ling/galgaev/quran/activity/Show_other_pref;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 134
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 135
    invoke-static {p1}, Ling/galgaev/quran/activity/ShowOther;->setDefaultPrefsValue(Landroid/content/SharedPreferences$Editor;)V

    goto :goto_0

    .line 97
    :pswitch_2
    iget-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref$1;->this$0:Ling/galgaev/quran/activity/Show_other_pref;

    const-class v4, Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-virtual {v0, p1, v4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 98
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 99
    sget-object p1, Ling/galgaev/quran/activity/Show_other_pref;->imenaSHORT:[Ljava/lang/String;

    const-string v1, "imenaShort"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 100
    sget-object p1, Ling/galgaev/quran/Q_ListMiX;->imenaFULL:[Ljava/lang/String;

    const-string v1, "imenaFull"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 101
    iget-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref$1;->this$0:Ling/galgaev/quran/activity/Show_other_pref;

    invoke-virtual {p1, v0}, Ling/galgaev/quran/activity/Show_other_pref;->startActivity(Landroid/content/Intent;)V

    .line 102
    iget-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref$1;->this$0:Ling/galgaev/quran/activity/Show_other_pref;

    invoke-static {p1, v3}, Ling/galgaev/quran/activity/Show_other_pref;->access$002(Ling/galgaev/quran/activity/Show_other_pref;Z)Z

    .line 103
    iget-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref$1;->this$0:Ling/galgaev/quran/activity/Show_other_pref;

    invoke-virtual {p1}, Ling/galgaev/quran/activity/Show_other_pref;->finish()V

    goto :goto_0

    .line 130
    :pswitch_3
    iget-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref$1;->this$0:Ling/galgaev/quran/activity/Show_other_pref;

    invoke-static {p1}, Ling/galgaev/quran/activity/Show_other_pref;->access$100(Ling/galgaev/quran/activity/Show_other_pref;)Ling/galgaev/quran/common/ThemeFontsConfig;

    move-result-object p1

    invoke-virtual {p1, v3}, Ling/galgaev/quran/common/ThemeFontsConfig;->dayNightSwitch(Z)V

    goto :goto_0

    .line 122
    :pswitch_4
    iget-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref$1;->this$0:Ling/galgaev/quran/activity/Show_other_pref;

    const-string v0, "Choose_Perevod"

    invoke-virtual {p1, v0}, Ling/galgaev/quran/activity/Show_other_pref;->showDialogMushaf(Ljava/lang/String;)V

    goto :goto_0

    .line 126
    :pswitch_5
    iget-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref$1;->this$0:Ling/galgaev/quran/activity/Show_other_pref;

    const-string v0, "Choose_Tafsir"

    invoke-virtual {p1, v0}, Ling/galgaev/quran/activity/Show_other_pref;->showDialogMushaf(Ljava/lang/String;)V

    goto :goto_0

    .line 117
    :pswitch_6
    iget-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref$1;->this$0:Ling/galgaev/quran/activity/Show_other_pref;

    const-string v0, "Choose_Quran_text"

    invoke-virtual {p1, v0}, Ling/galgaev/quran/activity/Show_other_pref;->showDialogMushaf(Ljava/lang/String;)V

    goto :goto_0

    .line 107
    :pswitch_7
    iget-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref$1;->this$0:Ling/galgaev/quran/activity/Show_other_pref;

    const-class v4, Ling/galgaev/quran/activity/PrefColorChoose;

    invoke-virtual {v0, p1, v4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 108
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "newColorView"

    const-string v1, "fon_listmix"

    .line 109
    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 110
    iget-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref$1;->this$0:Ling/galgaev/quran/activity/Show_other_pref;

    invoke-virtual {p1, v0}, Ling/galgaev/quran/activity/Show_other_pref;->startActivity(Landroid/content/Intent;)V

    .line 111
    iget-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref$1;->this$0:Ling/galgaev/quran/activity/Show_other_pref;

    invoke-static {p1, v3}, Ling/galgaev/quran/activity/Show_other_pref;->access$002(Ling/galgaev/quran/activity/Show_other_pref;Z)Z

    .line 112
    iget-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref$1;->this$0:Ling/galgaev/quran/activity/Show_other_pref;

    invoke-virtual {p1}, Ling/galgaev/quran/activity/Show_other_pref;->finish()V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f090057
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_0
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
