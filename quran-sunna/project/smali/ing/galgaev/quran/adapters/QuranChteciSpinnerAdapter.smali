.class public Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;
.super Landroid/widget/ArrayAdapter;
.source "QuranChteciSpinnerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ling/galgaev/quran/objects/ChtecObj;",
        ">;"
    }
.end annotation


# instance fields
.field private bez_interval:Z

.field clickStarListner:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field clickTextlistner:Landroid/view/View$OnClickListener;

.field private isFromView:Z

.field private listState:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/ChtecObj;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private myAdapter:Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;

.field private prefKey:Ljava/lang/String;

.field sPref:Landroid/content/SharedPreferences;

.field spinner:Landroid/widget/Spinner;

.field stars:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/SharedPreferences;ZLjava/util/List;Landroid/widget/Spinner;)V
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
            "Landroid/widget/Spinner;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 41
    invoke-direct {p0, p1, v0, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 31
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->isFromView:Z

    .line 126
    new-instance v0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$1;-><init>(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->clickTextlistner:Landroid/view/View$OnClickListener;

    .line 144
    new-instance v0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$2;-><init>(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->clickStarListner:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    .line 43
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->mContext:Landroid/content/Context;

    .line 45
    iput-boolean p3, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->bez_interval:Z

    .line 46
    check-cast p4, Ljava/util/ArrayList;

    iput-object p4, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->listState:Ljava/util/ArrayList;

    .line 47
    iput-object p0, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->myAdapter:Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;

    .line 48
    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->sPref:Landroid/content/SharedPreferences;

    .line 49
    iput-object p5, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->spinner:Landroid/widget/Spinner;

    if-eqz p3, :cond_0

    const-string p1, "stars_bez_interval"

    .line 51
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->prefKey:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p1, "stars_interval"

    .line 53
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->prefKey:Ljava/lang/String;

    .line 56
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->prefKey:Ljava/lang/String;

    new-instance p3, Ljava/util/LinkedHashSet;

    invoke-direct {p3}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-interface {p2, p1, p3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->stars:Ljava/util/Set;

    return-void
.end method

.method static synthetic access$300(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->isFromView:Z

    return p0
.end method

.method static synthetic access$400(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;)Ljava/util/ArrayList;
    .locals 0

    .line 27
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->listState:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$500(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;)Ljava/lang/String;
    .locals 0

    .line 27
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->prefKey:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public getCustomView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    .line 83
    iget-object p2, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const p3, 0x7f0c00fc

    const/4 v0, 0x0

    .line 84
    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 85
    new-instance p3, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;

    invoke-direct {p3, p0, v0}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;-><init>(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$1;)V

    const v0, 0x7f090305

    .line 86
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p3, v0}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;->access$102(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v0, 0x7f0900a9

    .line 87
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    invoke-static {p3, v0}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;->access$202(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;Landroid/widget/CheckBox;)Landroid/widget/CheckBox;

    .line 88
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 90
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;

    .line 94
    :goto_0
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->listState:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/ChtecObj;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ChtecObj;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    .line 97
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->isFromView:Z

    .line 99
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->listState:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/ChtecObj;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ChtecObj;->isSelected()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 100
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;->access$200(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;)Landroid/widget/CheckBox;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 101
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    const v1, -0xf92ed

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 102
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_1

    .line 104
    :cond_1
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;->access$200(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 105
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 106
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 109
    :goto_1
    iput-boolean v2, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->isFromView:Z

    .line 118
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;->access$200(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 119
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;->access$200(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;)Landroid/widget/CheckBox;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->clickStarListner:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 120
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 121
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p3, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->clickTextlistner:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2
.end method

.method public getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 69
    invoke-virtual {p0, p1, p2, p3}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->getCustomView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 76
    invoke-virtual {p0, p1, p2, p3}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->getCustomView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public myRefreshAdapter(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/ChtecObj;",
            ">;)V"
        }
    .end annotation

    .line 61
    check-cast p1, Ljava/util/ArrayList;

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->listState:Ljava/util/ArrayList;

    .line 62
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->notifyDataSetChanged()V

    return-void
.end method
