.class Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;
.super Ljava/lang/Object;
.source "ZubriRightPanelRecycleAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

.field final synthetic val$itemControl:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListChildViewHolder;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;ILing/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListChildViewHolder;)V
    .locals 0

    .line 152
    iput-object p1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    iput p2, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->val$position:I

    iput-object p3, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->val$itemControl:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListChildViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 156
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "recycleRightPanel "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->val$position:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 159
    iget-object v0, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->val$itemControl:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListChildViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListChildViewHolder;->child_title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 161
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v1, "\u041d\u0430\u0441\u0442\u0440\u043e\u0438\u0442\u044c \u0428\u0440\u0438\u0444\u0442"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x5

    goto :goto_1

    :sswitch_1
    const-string v1, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_1

    :sswitch_2
    const-string v1, "\u0427\u0438\u0442\u0430\u0442\u044c"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto :goto_1

    :sswitch_3
    const-string v1, "\u041f\u043b\u0435\u0435\u0440"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x6

    goto :goto_1

    :sswitch_4
    const-string v1, "\u0414\u0435\u043d\u044c/\u041d\u043e\u0447\u044c"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x9

    goto :goto_1

    :sswitch_5
    const-string v1, "\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0442\u0435\u043c\u0443"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    :sswitch_6
    const-string v1, "C\u0442\u0440\u0430\u043d\u0438\u0446\u0430"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x7

    goto :goto_1

    :sswitch_7
    const-string v1, "\u041f\u0430\u043d\u0435\u043b\u044c \u0441\u043a\u0440\u044b\u0442\u044c/\u043f\u043e\u043a\u0430\u0437\u0430\u0442\u044c"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto :goto_1

    :sswitch_8
    const-string v1, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0444\u043e\u043d"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :sswitch_9
    const-string v1, "\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u043f\u0430\u043d\u0435\u043b\u044c \u043f\u043b\u0435\u0435\u0440\u0430"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v1, -0x1

    :goto_1
    const-string v4, "nomerAya"

    const-string v5, "nomerSuri"

    const-string v6, "pref_Quran_Zubri"

    const-string v7, "otKogoPrishel"

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_2

    .line 235
    :pswitch_0
    iget-object p1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {p1}, Ling/galgaev/quran/common/ThemeFontsConfig;->dayNightSwitch()V

    goto/16 :goto_2

    .line 226
    :pswitch_1
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 227
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/Q_Naizust;

    invoke-virtual {v1}, Ling/galgaev/quran/Q_Naizust;->getSuraNum()I

    move-result v1

    invoke-virtual {p1, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 228
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/Q_Naizust;

    invoke-virtual {v1}, Ling/galgaev/quran/Q_Naizust;->getAyaNum()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {p1, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 229
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_2

    .line 216
    :pswitch_2
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/Q_PaperPage;

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 218
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/Q_Naizust;

    invoke-virtual {v1}, Ling/galgaev/quran/Q_Naizust;->getSuraNum()I

    move-result v1

    invoke-virtual {p1, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 219
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/Q_Naizust;

    invoke-virtual {v1}, Ling/galgaev/quran/Q_Naizust;->getAyaNum()I

    move-result v1

    invoke-virtual {p1, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 220
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_2

    .line 207
    :pswitch_3
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 209
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/Q_Naizust;

    invoke-virtual {v1}, Ling/galgaev/quran/Q_Naizust;->getSuraNum()I

    move-result v1

    invoke-virtual {p1, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 210
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/Q_Naizust;

    invoke-virtual {v1}, Ling/galgaev/quran/Q_Naizust;->getAyaNum()I

    move-result v1

    invoke-virtual {p1, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 211
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_2

    .line 198
    :pswitch_4
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 199
    invoke-virtual {p1, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 200
    sget-object v1, Ling/galgaev/quran/Q_Naizust;->imenaSHORT:[Ljava/lang/String;

    const-string v2, "imenaShort"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 201
    sget-object v1, Ling/galgaev/quran/Q_Naizust;->imenaFULL:[Ljava/lang/String;

    const-string v2, "imenaFull"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 202
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_2

    .line 191
    :pswitch_5
    iget-object p1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 192
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v4, "SecondMPanel"

    invoke-interface {v1, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    xor-int/2addr v1, v3

    invoke-interface {p1, v4, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 193
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_2

    .line 186
    :pswitch_6
    iget-object p1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/Q_Naizust;

    invoke-virtual {p1}, Ling/galgaev/quran/Q_Naizust;->setPanel_Hide_Unhide()V

    goto :goto_2

    .line 180
    :pswitch_7
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/activity/quran_zubri_pref;

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "hide_bottoms"

    .line 181
    invoke-virtual {p1, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 182
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_2

    .line 174
    :pswitch_8
    invoke-virtual {p1, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 175
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/activity/PrefFastBack;

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 176
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_2

    .line 165
    :pswitch_9
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v4, "nightRead"

    invoke-interface {v1, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 167
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    iget-object v1, v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {v1}, Ling/galgaev/quran/common/ThemeFontsConfig;->dayNightSwitch()V

    .line 168
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/activity/PreferThemeList;

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 169
    invoke-virtual {p1, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 170
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :goto_2
    const-string p1, "^\\D*$"

    .line 242
    invoke-virtual {v0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 244
    iget-object p1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/Q_Naizust;

    iget v0, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->val$position:I

    invoke-virtual {p1, v0, v3}, Ling/galgaev/quran/Q_Naizust;->perehodSura(II)V

    .line 249
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/Q_Naizust;

    iget-object p1, p1, Ling/galgaev/quran/Q_Naizust;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v0, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/Q_Naizust;

    iget-object v0, v0, Ling/galgaev/quran/Q_Naizust;->recyclerview:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawer(Landroid/view/View;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x4e0867ef -> :sswitch_9
        -0x493d490b -> :sswitch_8
        -0x2514e62d -> :sswitch_7
        -0x1630516c -> :sswitch_6
        0x2ef736fb -> :sswitch_5
        0x3ac7d505 -> :sswitch_4
        0x3c0f7c24 -> :sswitch_3
        0x53626169 -> :sswitch_2
        0x65aed1e5 -> :sswitch_1
        0x736e61ae -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
