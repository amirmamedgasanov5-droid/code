.class public Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;
.super Landroid/widget/ArrayAdapter;
.source "QuranGroupsSpinnerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ling/galgaev/quran/objects/GroupStarObj;",
        ">;"
    }
.end annotation


# instance fields
.field private isFromView:Z

.field private listState:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/GroupStarObj;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private myAdapter:Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;

.field myClickListner:Ling/galgaev/quran/intrface/MyAdapterClickListner;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/GroupStarObj;",
            ">;)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    const/4 p2, 0x0

    .line 26
    iput-boolean p2, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->isFromView:Z

    .line 32
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->mContext:Landroid/content/Context;

    .line 33
    check-cast p1, Ling/galgaev/quran/intrface/MyAdapterClickListner;

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->myClickListner:Ling/galgaev/quran/intrface/MyAdapterClickListner;

    .line 35
    check-cast p3, Ljava/util/ArrayList;

    iput-object p3, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->listState:Ljava/util/ArrayList;

    .line 36
    iput-object p0, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->myAdapter:Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;

    return-void
.end method

.method static synthetic access$300(Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;)Z
    .locals 0

    .line 22
    iget-boolean p0, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->isFromView:Z

    return p0
.end method

.method static synthetic access$400(Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;)Ljava/util/ArrayList;
    .locals 0

    .line 22
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->listState:Ljava/util/ArrayList;

    return-object p0
.end method


# virtual methods
.method public getCustomView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p2, :cond_0

    .line 59
    iget-object p2, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const p3, 0x7f0c00f7

    const/4 v0, 0x0

    .line 60
    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 61
    new-instance p3, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$ViewHolder;

    invoke-direct {p3, p0, v0}, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$ViewHolder;-><init>(Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$1;)V

    const v0, 0x7f090305

    .line 62
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p3, v0}, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$ViewHolder;->access$102(Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v0, 0x7f0900a9

    .line 63
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    invoke-static {p3, v0}, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$ViewHolder;->access$202(Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$ViewHolder;Landroid/widget/CheckBox;)Landroid/widget/CheckBox;

    .line 64
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 66
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$ViewHolder;

    .line 69
    :goto_0
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->listState:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/GroupStarObj;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/GroupStarObj;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    .line 72
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->isFromView:Z

    .line 73
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$ViewHolder;->access$200(Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$ViewHolder;)Landroid/widget/CheckBox;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->listState:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/GroupStarObj;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/GroupStarObj;->isSelected()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    const/4 v0, 0x0

    .line 74
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->isFromView:Z

    .line 84
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$ViewHolder;->access$200(Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$ViewHolder;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 85
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$ViewHolder;->access$200(Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$ViewHolder;)Landroid/widget/CheckBox;

    move-result-object p1

    new-instance p3, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$1;

    invoke-direct {p3, p0}, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter$1;-><init>(Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;)V

    invoke-virtual {p1, p3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-object p2
.end method

.method public getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 47
    invoke-virtual {p0, p1, p2, p3}, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->getCustomView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 52
    invoke-virtual {p0, p1, p2, p3}, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->getCustomView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public myRefreshAdapter(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/GroupStarObj;",
            ">;)V"
        }
    .end annotation

    .line 40
    check-cast p1, Ljava/util/ArrayList;

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->listState:Ljava/util/ArrayList;

    .line 41
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->notifyDataSetChanged()V

    return-void
.end method
