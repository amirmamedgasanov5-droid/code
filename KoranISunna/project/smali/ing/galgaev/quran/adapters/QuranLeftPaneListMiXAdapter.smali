.class public Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;
.super Landroid/widget/BaseAdapter;
.source "QuranLeftPaneListMiXAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;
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

.field private final sPrefAudio:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 37
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 186
    new-instance v0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$1;-><init>(Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->cb_click_listner:Landroid/view/View$OnClickListener;

    .line 40
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 41
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->ctx:Landroid/content/Context;

    .line 42
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->ctx:Landroid/content/Context;

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->sPref:Landroid/content/SharedPreferences;

    .line 43
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->ctx:Landroid/content/Context;

    const-string v0, "audio_nastr"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->sPrefAudio:Landroid/content/SharedPreferences;

    .line 45
    new-instance p1, Ling/galgaev/quran/objects/Panel_Construction;

    invoke-direct {p1}, Ling/galgaev/quran/objects/Panel_Construction;-><init>()V

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Construction;->getPanel_ObjsList()Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->panel_ObjList:Ljava/util/ArrayList;

    .line 46
    invoke-direct {p0}, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->getFromRes()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;Ljava/lang/String;Z)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->otkluchitTextVnastroikah(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;Ljava/lang/String;Z)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->otkluchitAudioVnastroikah(Ljava/lang/String;Z)V

    return-void
.end method

.method private getFromRes()V
    .locals 2

    .line 183
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f033896

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->itemNames:[Ljava/lang/String;

    return-void
.end method

.method private otkluchitAudioVnastroikah(Ljava/lang/String;Z)V
    .locals 4

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 212
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->sPrefAudio:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 213
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 214
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void

    :cond_0
    const-string v1, "Audio_Quran"

    .line 219
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "Audio_Translate"

    if-eqz v2, :cond_1

    .line 220
    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->sPrefAudio:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 223
    :cond_1
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 224
    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->sPrefAudio:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 228
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->sPrefAudio:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 229
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 230
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 233
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private otkluchitTextVnastroikah(Ljava/lang/String;Z)V
    .locals 4

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 241
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 242
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 243
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void

    :cond_0
    const-string v1, "ArabVisibilityChb"

    .line 249
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "PerevodVisibilityChb"

    if-eqz v2, :cond_1

    .line 250
    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 253
    :cond_1
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 254
    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 258
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 259
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 260
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 263
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private readPref(Ljava/lang/String;)Z
    .locals 3

    const-string v0, "Audio"

    .line 167
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    .line 168
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->sPrefAudio:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1

    .line 170
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 52
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->panel_ObjList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 58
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

    .line 100
    iget-object p2, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->mInflater:Landroid/view/LayoutInflater;

    const p3, 0x7f0c008b

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 101
    new-instance p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;

    invoke-direct {p3}, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;-><init>()V

    const v0, 0x7f090109

    .line 103
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->icon:Landroid/widget/ImageView;

    const v0, 0x7f090352

    .line 104
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->tv_itemName:Landroid/widget/TextView;

    const v0, 0x7f09019a

    .line 105
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->group_views:Landroid/widget/LinearLayout;

    const v0, 0x7f090262

    .line 108
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->item_views:Landroid/widget/RelativeLayout;

    const v0, 0x7f09034a

    .line 109
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->tv_GroupName:Landroid/widget/TextView;

    const v0, 0x7f09009a

    .line 110
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    .line 112
    iget-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->cb_click_listner:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 118
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;

    .line 122
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->panel_ObjList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Panel_Obj;

    .line 125
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Obj;->isGroup()Z

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_1

    .line 127
    iget-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->item_views:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 128
    iget-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->group_views:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 129
    iget-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->tv_GroupName:Landroid/widget/TextView;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Obj;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    iget-object p1, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->tv_itemName:Landroid/widget/TextView;

    const-string p3, "NE_ZAKRIVAI"

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 132
    :cond_1
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Obj;->isSelectable()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 134
    iget-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->group_views:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 136
    iget-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->item_views:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 137
    iget-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 140
    iget-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->tv_itemName:Landroid/widget/TextView;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Obj;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 141
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Obj;->getPrefName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->readPref(Ljava/lang/String;)Z

    move-result v0

    .line 142
    iget-object v1, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 144
    iget-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 145
    iget-object p3, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->icon:Landroid/widget/ImageView;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Obj;->getIconId()I

    move-result p1

    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 148
    :cond_2
    iget-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->group_views:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 149
    iget-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 151
    iget-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->item_views:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 153
    iget-object v0, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->icon:Landroid/widget/ImageView;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Obj;->getIconId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 154
    iget-object p3, p3, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$ViewHolder;->tv_itemName:Landroid/widget/TextView;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Panel_Obj;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-object p2
.end method
