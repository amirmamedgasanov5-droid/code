.class Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;
.super Ljava/lang/Object;
.source "QuranRightPaneListMiXRecycleAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

.field final synthetic val$itemControl:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListChildViewHolder;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;ILing/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListChildViewHolder;)V
    .locals 0

    .line 142
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    iput p2, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->val$position:I

    iput-object p3, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->val$itemControl:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListChildViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 146
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "recycleRightPanel "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->val$position:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 149
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->val$itemControl:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListChildViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListChildViewHolder;->child_title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 151
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "\u0428\u0440\u0438\u0444\u0442\u044b"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_1

    :sswitch_1
    const-string v1, "\u0414\u0435\u043d\u044c/\u041d\u043e\u0447\u044c"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x6

    goto :goto_1

    :sswitch_2
    const-string v1, "\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0442\u0435\u043c\u0443"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :sswitch_3
    const-string v1, "\u0410\u0443\u0434\u0438\u043e "

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    :sswitch_4
    const-string v1, "\u0418\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto :goto_1

    :sswitch_5
    const-string v1, "\u0412\u0441\u0435 \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x5

    goto :goto_1

    :sswitch_6
    const-string v1, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0444\u043e\u043d"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v1, -0x1

    :goto_1
    const-string v3, "otKogoPrishel"

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_2

    .line 196
    :pswitch_0
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/Q_ListMiX;

    iget-object p1, p1, Ling/galgaev/quran/Q_ListMiX;->fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {p1}, Ling/galgaev/quran/common/ThemeFontsConfig;->dayNightSwitch()V

    goto/16 :goto_2

    .line 191
    :pswitch_1
    new-instance p1, Landroid/content/Intent;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v3, Ling/galgaev/quran/menu/MenuMAIN;

    invoke-direct {p1, v1, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 192
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_2

    .line 186
    :pswitch_2
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {p1}, Ling/galgaev/quran/Q_ListMiX;->showPrefFastFonts()V

    goto/16 :goto_2

    .line 174
    :pswitch_3
    new-instance p1, Landroid/content/Intent;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v3, Ling/galgaev/quran/menu/MenuMAIN;

    invoke-direct {p1, v1, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 175
    const-class v1, Ling/galgaev/quran/menu/MenuF_Theme;

    .line 177
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v3, ":android:show_fragment"

    .line 175
    invoke-virtual {p1, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, ":android:no_headers"

    .line 179
    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 180
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_2

    .line 167
    :pswitch_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    invoke-static {v4}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_preferences"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 168
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v3, Ling/galgaev/quran/activity/PrefFastBack;

    invoke-virtual {p1, v1, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 169
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_2

    .line 161
    :pswitch_5
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v4, Ling/galgaev/quran/activity/PreferThemeList;

    invoke-virtual {p1, v1, v4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "ing.galgaev.quran_preferences"

    .line 162
    invoke-virtual {p1, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 163
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_2

    .line 154
    :pswitch_6
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v4, Ling/galgaev/quran/activity/AudioDlg_Activity;

    invoke-virtual {p1, v1, v4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "audio_nastr"

    .line 155
    invoke-virtual {p1, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 156
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :goto_2
    const-string p1, "^\\D*$"

    .line 203
    invoke-virtual {v0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 205
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/Q_ListMiX;

    iget v0, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->val$position:I

    invoke-virtual {p1, v0, v2}, Ling/galgaev/quran/Q_ListMiX;->someEvent(II)V

    .line 210
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/Q_ListMiX;

    iget-object p1, p1, Ling/galgaev/quran/Q_ListMiX;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/Q_ListMiX;

    iget-object v0, v0, Ling/galgaev/quran/Q_ListMiX;->recyclerview:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawer(Landroid/view/View;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x493d490b -> :sswitch_6
        -0x1efe1215 -> :sswitch_5
        -0x1a7e2b7f -> :sswitch_4
        0x2cb7a9d9 -> :sswitch_3
        0x2ef736fb -> :sswitch_2
        0x3ac7d505 -> :sswitch_1
        0x5583b56d -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
