.class Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder$1;
.super Ljava/lang/Object;
.source "QuranSelecTextAdapteRecyle.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;)V
    .locals 0

    .line 122
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 125
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->getAdapterPosition()I

    move-result v0

    .line 128
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    .line 144
    :sswitch_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 145
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->iFrag:Ling/galgaev/quran/intrface/DownloadTextInterface;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v1, "Text_On_arr"

    invoke-interface {v0, v1, p1}, Ling/galgaev/quran/intrface/DownloadTextInterface;->dowloadTextBegin(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 150
    :sswitch_1
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;

    iget-object p1, p1, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->iFrag:Ling/galgaev/quran/intrface/DownloadTextInterface;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;

    iget-object v1, v1, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;

    iget-object v1, v1, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->textsList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ling/galgaev/quran/intrface/DownloadTextInterface;->deleteDB(Ljava/lang/String;)V

    goto :goto_0

    .line 131
    :sswitch_2
    move-object v0, p1

    check-cast v0, Landroid/widget/CheckBox;

    .line 132
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 134
    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 135
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;

    invoke-static {v0}, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->access$000(Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;)Ljava/util/Set;

    move-result-object v0

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 136
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;

    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->access$100(Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;

    invoke-static {v0}, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->access$000(Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;)Ljava/util/Set;

    move-result-object v0

    invoke-static {p1, v0}, Ling/galgaev/quran/find/QSearchAll;->prefSaveFindInText(Landroid/content/Context;Ljava/util/Set;)V

    goto :goto_0

    .line 138
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;

    invoke-static {v0}, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->access$000(Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;)Ljava/util/Set;

    move-result-object v0

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 139
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;

    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->access$100(Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;

    invoke-static {v0}, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->access$000(Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;)Ljava/util/Set;

    move-result-object v0

    invoke-static {p1, v0}, Ling/galgaev/quran/find/QSearchAll;->prefSaveFindInText(Landroid/content/Context;Ljava/util/Set;)V

    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f0900a7 -> :sswitch_2
        0x7f090174 -> :sswitch_1
        0x7f090175 -> :sswitch_0
    .end sparse-switch
.end method
