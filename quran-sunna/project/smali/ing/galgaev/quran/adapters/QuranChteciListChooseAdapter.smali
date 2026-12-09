.class public Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;
.super Landroid/widget/BaseAdapter;
.source "QuranChteciListChooseAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private chteci_BezInterval:I

.field clickImagelistner:Landroid/view/View$OnClickListener;

.field clickStarListner:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field clickTextlistner:Landroid/view/View$OnClickListener;

.field private ctx:Landroid/content/Context;

.field private indx_Cthec:I

.field private isBez_interval:Z

.field private isFromView:Z

.field private isZubriMode:Z

.field lastChtec:Ljava/lang/String;

.field private listState:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/ChtecObj;",
            ">;"
        }
    .end annotation
.end field

.field private posFullChtecEnd:I

.field private prefModeKey:Ljava/lang/String;

.field prishiol_ot:Ljava/lang/String;

.field sPref:Landroid/content/SharedPreferences;

.field stars:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field wordsChteciInx:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/SharedPreferences;ZLjava/util/List;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/SharedPreferences;",
            "Z",
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/ChtecObj;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 51
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    .line 40
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->isFromView:Z

    const/4 v0, 0x0

    .line 46
    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->lastChtec:Ljava/lang/String;

    const/16 v0, 0x384

    .line 49
    iput v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->posFullChtecEnd:I

    .line 203
    new-instance v0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$1;-><init>(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->clickTextlistner:Landroid/view/View$OnClickListener;

    .line 236
    new-instance v0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$2;-><init>(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->clickStarListner:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    .line 272
    new-instance v0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$3;-><init>(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->clickImagelistner:Landroid/view/View$OnClickListener;

    .line 53
    iput-object p5, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->prishiol_ot:Ljava/lang/String;

    .line 54
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->ctx:Landroid/content/Context;

    .line 55
    iput-boolean p3, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->isBez_interval:Z

    .line 56
    iput-object p4, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->listState:Ljava/util/List;

    .line 57
    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->sPref:Landroid/content/SharedPreferences;

    .line 59
    invoke-direct {p0}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->modeFields_sPrefLoad()V

    return-void
.end method

.method static synthetic access$400(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)Z
    .locals 0

    .line 35
    iget-boolean p0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->isBez_interval:Z

    return p0
.end method

.method static synthetic access$500(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)Landroid/content/Context;
    .locals 0

    .line 35
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$600(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)Z
    .locals 0

    .line 35
    iget-boolean p0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->isFromView:Z

    return p0
.end method

.method static synthetic access$700(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)Ljava/lang/String;
    .locals 0

    .line 35
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->prefModeKey:Ljava/lang/String;

    return-object p0
.end method

.method private modeFields_sPrefLoad()V
    .locals 4

    .line 65
    iget-boolean v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->isBez_interval:Z

    const/16 v1, 0x11

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const-string v0, "stars_bez_interval"

    .line 66
    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->prefModeKey:Ljava/lang/String;

    .line 67
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f0334b2

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 69
    array-length v0, v0

    sub-int/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->posFullChtecEnd:I

    .line 71
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "SelectedChtecBezintrvl"

    const-string v3, "nasser_bin_ali_alqatami"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->lastChtec:Ljava/lang/String;

    .line 72
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "Indx_Chtec_Bezintrvl"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->indx_Cthec:I

    goto :goto_0

    .line 74
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->prishiol_ot:Ljava/lang/String;

    const-string v3, "pref_Quran_Zubri"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 75
    invoke-static {}, Ling/galgaev/quran/activity/AudioDlg_Activity;->createWordsChteciList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->wordsChteciInx:Ljava/util/ArrayList;

    .line 76
    iput-boolean v2, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->isZubriMode:Z

    :cond_1
    const-string v0, "stars_interval"

    .line 79
    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->prefModeKey:Ljava/lang/String;

    .line 81
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "SelectedChtecInterval"

    const-string v3, "Alafasy_128kbps"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->lastChtec:Ljava/lang/String;

    .line 82
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "Indx_Chtec_Interval"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->indx_Cthec:I

    .line 85
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->sPref:Landroid/content/SharedPreferences;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->prefModeKey:Ljava/lang/String;

    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->stars:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 106
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->listState:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    if-nez p2, :cond_0

    .line 126
    iget-object p2, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->ctx:Landroid/content/Context;

    const-string p3, "layout_inflater"

    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const p3, 0x7f0c0029

    const/4 v0, 0x0

    .line 127
    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 129
    new-instance p3, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;

    invoke-direct {p3, p0, v0}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;-><init>(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$1;)V

    const v0, 0x7f090305

    .line 130
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p3, v0}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$102(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v0, 0x7f0900a9

    .line 133
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    invoke-static {p3, v0}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$202(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;Landroid/widget/CheckBox;)Landroid/widget/CheckBox;

    const v0, 0x7f090175

    .line 134
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-static {p3, v0}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$302(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 135
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 137
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;

    .line 140
    :goto_0
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->listState:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/ChtecObj;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ChtecObj;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    .line 143
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->isFromView:Z

    const/4 v1, 0x0

    .line 145
    invoke-virtual {p2, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 148
    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->listState:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/ChtecObj;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/ChtecObj;->isSelected()Z

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    .line 149
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$200(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 150
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    const v2, -0xf92ed

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 151
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 152
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v5, 0x40000000    # 2.0f

    const v6, -0x7fcec0ae

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    goto :goto_1

    .line 154
    :cond_1
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$200(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 157
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 158
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v4, v4, v4, v1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 161
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->prishiol_ot:Ljava/lang/String;

    const-string v2, "pref_Quran_VisualPlayer"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 162
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 164
    :cond_2
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 170
    :goto_1
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->listState:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/ChtecObj;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ChtecObj;->getIndxPos()I

    move-result v0

    iget v2, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->indx_Cthec:I

    if-ne v0, v2, :cond_3

    .line 171
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 172
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v0, 0x7f080239

    .line 173
    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 176
    :cond_3
    iget-boolean v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->isZubriMode:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->wordsChteciInx:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 177
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    const v2, -0xffff01

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 181
    :cond_4
    iput-boolean v1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->isFromView:Z

    .line 183
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$200(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 184
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$200(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/CheckBox;

    move-result-object v0

    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->listState:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 185
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$200(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/CheckBox;

    move-result-object v0

    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->clickStarListner:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 187
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->listState:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 188
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->clickTextlistner:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 190
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$300(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 191
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$300(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->listState:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 192
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$300(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->clickImagelistner:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 194
    iget-boolean v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->isBez_interval:Z

    if-eqz v0, :cond_5

    iget v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->posFullChtecEnd:I

    if-ge v0, p1, :cond_5

    .line 195
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$200(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/CheckBox;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 196
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;->access$300(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$ViewHolder;)Landroid/widget/ImageView;

    move-result-object p1

    const/16 p3, 0x8

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_5
    return-object p2
.end method

.method public refreshAdapter(ZLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/ChtecObj;",
            ">;)V"
        }
    .end annotation

    .line 90
    iput-boolean p1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->isBez_interval:Z

    .line 91
    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->listState:Ljava/util/List;

    .line 93
    invoke-direct {p0}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->modeFields_sPrefLoad()V

    .line 95
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->notifyDataSetChanged()V

    return-void
.end method
