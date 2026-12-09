.class public Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;
.super Landroid/widget/BaseAdapter;
.source "ZubriLeftPaneAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field cb_click_listner:Landroid/view/View$OnClickListener;

.field ctx:Landroid/content/Context;

.field private itemNames:[Ljava/lang/String;

.field private mInflater:Landroid/view/LayoutInflater;

.field private panel_ObjList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Panel_Obj;",
            ">;"
        }
    .end annotation
.end field

.field private final sPref:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 35
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 185
    new-instance v0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$1;-><init>(Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->cb_click_listner:Landroid/view/View$OnClickListener;

    .line 38
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 39
    iput-object p1, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->ctx:Landroid/content/Context;

    .line 40
    iget-object p1, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->ctx:Landroid/content/Context;

    const-string v0, "pref_Quran_Zubri"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->sPref:Landroid/content/SharedPreferences;

    .line 44
    new-instance p1, Ling/galgaev/quran/objects/Panel_Construction;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Ling/galgaev/quran/objects/Panel_Construction;-><init>(I)V

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Construction;->getPanel_ObjsList()Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->panel_ObjList:Ljava/util/ArrayList;

    .line 45
    invoke-direct {p0}, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->getFromRes()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;Ljava/lang/String;Z)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->otkluchitTextVnastroikah(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;Ljava/lang/String;Z)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->otkluchitAudioVnastroikah(Ljava/lang/String;Z)V

    return-void
.end method

.method private getFromRes()V
    .locals 2

    .line 182
    iget-object v0, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f033896

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->itemNames:[Ljava/lang/String;

    return-void
.end method

.method private otkluchitAudioVnastroikah(Ljava/lang/String;Z)V
    .locals 0

    return-void
.end method

.method private otkluchitTextVnastroikah(Ljava/lang/String;Z)V
    .locals 4

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 240
    iget-object v0, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 241
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 242
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void

    :cond_0
    const-string v1, "ArabVisibilityChb"

    .line 248
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "PerevodVisibilityChb"

    if-eqz v2, :cond_1

    .line 249
    iget-object v2, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 252
    :cond_1
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 253
    iget-object v2, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 257
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 258
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 259
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 262
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private readPref(Ljava/lang/String;)Z
    .locals 2

    .line 169
    iget-object v0, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 51
    iget-object v0, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->panel_ObjList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 57
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    .line 99
    iget-object p2, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->mInflater:Landroid/view/LayoutInflater;

    const p3, 0x7f0c008b

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 100
    new-instance p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;

    invoke-direct {p3}, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;-><init>()V

    const v0, 0x7f090109

    .line 102
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->icon:Landroid/widget/ImageView;

    const v0, 0x7f090352

    .line 103
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->tv_itemName:Landroid/widget/TextView;

    const v0, 0x7f09019a

    .line 104
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->group_views:Landroid/widget/LinearLayout;

    const v0, 0x7f090262

    .line 107
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->item_views:Landroid/widget/RelativeLayout;

    const v0, 0x7f09034a

    .line 108
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->tv_GroupName:Landroid/widget/TextView;

    const v0, 0x7f09009a

    .line 109
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    .line 111
    iget-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->cb_click_listner:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 117
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;

    .line 121
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->panel_ObjList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Panel_Obj;

    .line 124
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Obj;->isGroup()Z

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_1

    .line 126
    iget-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->item_views:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 127
    iget-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->group_views:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 128
    iget-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->tv_GroupName:Landroid/widget/TextView;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Obj;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 130
    iget-object p1, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->tv_itemName:Landroid/widget/TextView;

    const-string p3, "NE_ZAKRIVAI"

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 131
    :cond_1
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Obj;->isSelectable()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 133
    iget-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->group_views:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 135
    iget-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->item_views:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 136
    iget-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 139
    iget-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->tv_itemName:Landroid/widget/TextView;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Obj;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 140
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Obj;->getPrefName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->readPref(Ljava/lang/String;)Z

    move-result v0

    .line 141
    iget-object v1, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 143
    iget-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 144
    iget-object p3, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->icon:Landroid/widget/ImageView;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Obj;->getIconId()I

    move-result p1

    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 147
    :cond_2
    iget-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->group_views:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 148
    iget-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 150
    iget-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->item_views:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 152
    iget-object v0, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->icon:Landroid/widget/ImageView;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Obj;->getIconId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 153
    iget-object p3, p3, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$ViewHolder;->tv_itemName:Landroid/widget/TextView;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Obj;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-object p2
.end method
