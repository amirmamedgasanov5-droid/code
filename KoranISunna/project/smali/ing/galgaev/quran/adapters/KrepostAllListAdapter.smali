.class public Ling/galgaev/quran/adapters/KrepostAllListAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "KrepostAllListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field ctx:Landroid/content/Context;

.field private glavi:[Ljava/lang/String;

.field private glaviFullName:[Ljava/lang/String;

.field private final isAddDuaList:Z

.field krepArrIDs:[I

.field krepArrIDs_More:[I

.field private mBackground:I

.field private final mTypedValue:Landroid/util/TypedValue;

.field pageCorector:[I

.field private final set:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final starsPref:Ling/galgaev/quran/common/PrefStarsCommon;

.field tf:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 55
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 38
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->mTypedValue:Landroid/util/TypedValue;

    const/4 v0, 0x3

    new-array v1, v0, [I

    .line 41
    fill-array-data v1, :array_0

    iput-object v1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->krepArrIDs:[I

    new-array v0, v0, [I

    .line 43
    fill-array-data v0, :array_1

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->krepArrIDs_More:[I

    .line 56
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->ctx:Landroid/content/Context;

    const-string v0, "pref_addua"

    .line 58
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    iput-boolean v1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->isAddDuaList:Z

    .line 60
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    .line 61
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->krepArrIDs_More:[I

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->krepArrIDs:[I

    .line 62
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->krepArrIDs:[I

    aget v1, v2, v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->strArrayToIntArray([Ljava/lang/String;)[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->pageCorector:[I

    goto :goto_0

    .line 64
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->krepArrIDs:[I

    aget v1, v2, v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->pageCorector:[I

    .line 68
    :goto_0
    new-instance v0, Ling/galgaev/quran/common/PrefStarsCommon;

    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1, p2}, Ling/galgaev/quran/common/PrefStarsCommon;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->starsPref:Ling/galgaev/quran/common/PrefStarsCommon;

    .line 69
    iget-object p2, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->starsPref:Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {p2}, Ling/galgaev/quran/common/PrefStarsCommon;->getStarsPagesSet()Ljava/util/Set;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->set:Ljava/util/Set;

    .line 70
    iget-object p2, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->krepArrIDs:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->glaviFullName:[Ljava/lang/String;

    .line 71
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->krepArrIDs:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->glavi:[Ljava/lang/String;

    .line 74
    iget-object p2, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    sget-object v0, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_6:Ljava/lang/String;

    invoke-static {p2, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->tf:Landroid/graphics/Typeface;

    .line 76
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    const p2, 0x7f04017d

    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->mTypedValue:Landroid/util/TypedValue;

    invoke-virtual {p1, p2, v0, v1}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 77
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->mTypedValue:Landroid/util/TypedValue;

    iget p1, p1, Landroid/util/TypedValue;->resourceId:I

    iput p1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->mBackground:I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f0335f7
        0x7f0335f8
        0x7f0337ad
    .end array-data

    :array_1
    .array-data 4
        0x7f033763
        0x7f033763
        0x7f033763
    .end array-data
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/KrepostAllListAdapter;)[Ljava/lang/String;
    .locals 0

    .line 29
    iget-object p0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->glavi:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/adapters/KrepostAllListAdapter;)[Ljava/lang/String;
    .locals 0

    .line 29
    iget-object p0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->glaviFullName:[Ljava/lang/String;

    return-object p0
.end method

.method public static strArrayToIntArray([Ljava/lang/String;)[I
    .locals 3

    .line 47
    array-length v0, p0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 48
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 49
    aget-object v2, p0, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 111
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->glavi:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 29
    check-cast p1, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->onBindViewHolder(Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;I)V
    .locals 2

    .line 99
    iget-object v0, p1, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->textChapShort:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->glavi:[Ljava/lang/String;

    aget-object v1, v1, p2

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 100
    iget-boolean v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->isAddDuaList:Z

    if-eqz v0, :cond_1

    .line 101
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->set:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 102
    iget-object v0, p1, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    const v1, 0x7f080230

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    .line 103
    :cond_0
    iget-object v0, p1, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    const v1, 0x7f08022f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 105
    :cond_1
    :goto_0
    iget-object p1, p1, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ""

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 29
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;
    .locals 2

    .line 87
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c0076

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 89
    iget p2, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->mBackground:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 91
    new-instance p2, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;

    invoke-direct {p2, p0, p1}, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;-><init>(Ling/galgaev/quran/adapters/KrepostAllListAdapter;Landroid/view/View;)V

    return-object p2
.end method
