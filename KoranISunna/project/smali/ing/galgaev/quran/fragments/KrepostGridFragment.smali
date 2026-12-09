.class public Ling/galgaev/quran/fragments/KrepostGridFragment;
.super Landroidx/fragment/app/Fragment;
.source "KrepostGridFragment.java"


# instance fields
.field adapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field glaviFullName:[Ljava/lang/String;

.field gridview:Landroid/widget/GridView;

.field itemListener:Landroid/widget/AdapterView$OnItemClickListener;

.field longClick:Landroid/widget/AdapterView$OnItemLongClickListener;

.field pageOpenCorector:[I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 59
    new-instance v0, Ling/galgaev/quran/fragments/KrepostGridFragment$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/KrepostGridFragment$1;-><init>(Ling/galgaev/quran/fragments/KrepostGridFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/KrepostGridFragment;->itemListener:Landroid/widget/AdapterView$OnItemClickListener;

    .line 73
    new-instance v0, Ling/galgaev/quran/fragments/KrepostGridFragment$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/KrepostGridFragment$2;-><init>(Ling/galgaev/quran/fragments/KrepostGridFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/KrepostGridFragment;->longClick:Landroid/widget/AdapterView$OnItemLongClickListener;

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c007b

    const/4 v0, 0x0

    .line 35
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 36
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/KrepostGridFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f0337ad

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/fragments/KrepostGridFragment;->pageOpenCorector:[I

    .line 38
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/KrepostGridFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f0335f7

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/fragments/KrepostGridFragment;->glaviFullName:[Ljava/lang/String;

    const p2, 0x7f0900f7

    .line 39
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/GridView;

    iput-object p2, p0, Ling/galgaev/quran/fragments/KrepostGridFragment;->gridview:Landroid/widget/GridView;

    .line 40
    iget-object p2, p0, Ling/galgaev/quran/fragments/KrepostGridFragment;->gridview:Landroid/widget/GridView;

    new-instance p3, Ling/galgaev/quran/adapters/KrepostImageAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/KrepostGridFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p3, v0}, Ling/galgaev/quran/adapters/KrepostImageAdapter;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p3}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 42
    iget-object p2, p0, Ling/galgaev/quran/fragments/KrepostGridFragment;->gridview:Landroid/widget/GridView;

    iget-object p3, p0, Ling/galgaev/quran/fragments/KrepostGridFragment;->longClick:Landroid/widget/AdapterView$OnItemLongClickListener;

    invoke-virtual {p2, p3}, Landroid/widget/GridView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 43
    iget-object p2, p0, Ling/galgaev/quran/fragments/KrepostGridFragment;->gridview:Landroid/widget/GridView;

    iget-object p3, p0, Ling/galgaev/quran/fragments/KrepostGridFragment;->itemListener:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {p2, p3}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 46
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x15

    if-lt p2, p3, :cond_0

    .line 47
    iget-object p2, p0, Ling/galgaev/quran/fragments/KrepostGridFragment;->gridview:Landroid/widget/GridView;

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/GridView;->setNestedScrollingEnabled(Z)V

    :cond_0
    return-object p1
.end method

.method public showToast(Landroid/view/View;I)V
    .locals 3

    .line 83
    new-instance p1, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/KrepostGridFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/fragments/KrepostGridFragment;->glaviFullName:[Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/adapters/KrepostImageAdapter;->PIC_TITLES:[I

    mul-int/lit8 p2, p2, 0x2

    aget p2, v2, p2

    add-int/lit8 p2, p2, -0x1

    aget-object p2, v1, p2

    const/16 v1, 0x30

    const/16 v2, 0x64

    invoke-direct {p1, v0, p2, v1, v2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void
.end method
