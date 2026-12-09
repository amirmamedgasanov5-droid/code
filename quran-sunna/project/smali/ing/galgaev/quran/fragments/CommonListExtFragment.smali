.class public Ling/galgaev/quran/fragments/CommonListExtFragment;
.super Landroidx/fragment/app/Fragment;
.source "CommonListExtFragment.java"


# static fields
.field private static final EXlist_RES_Names:Ljava/lang/String; = "EXlist_res"

.field public static final GLAVI_NAMES:Ljava/lang/String; = "glavi"

.field public static final ID_CONT_RES_NAMES:Ljava/lang/String; = "id_res_names"

.field public static final PAGE_POS:Ljava/lang/String; = "page"


# instance fields
.field adapter:Ling/galgaev/quran/adapters/CommontListExpAdapter;

.field childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

.field groupClick:Landroid/widget/ExpandableListView$OnGroupClickListener;

.field pageCorector:[I

.field resExListResID:I

.field resIntAdress:I

.field res_names:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 100
    new-instance v0, Ling/galgaev/quran/fragments/CommonListExtFragment$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/CommonListExtFragment$1;-><init>(Ling/galgaev/quran/fragments/CommonListExtFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/CommonListExtFragment;->groupClick:Landroid/widget/ExpandableListView$OnGroupClickListener;

    .line 118
    new-instance v0, Ling/galgaev/quran/fragments/CommonListExtFragment$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/CommonListExtFragment$2;-><init>(Ling/galgaev/quran/fragments/CommonListExtFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/CommonListExtFragment;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/fragments/CommonListExtFragment;II)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/fragments/CommonListExtFragment;->openCommonBook(II)V

    return-void
.end method

.method private myGetChaptersFromResNames(I)I
    .locals 1

    add-int/lit8 p1, p1, 0x1

    mul-int/lit8 p1, p1, 0x2

    .line 185
    iget-object v0, p0, Ling/galgaev/quran/fragments/CommonListExtFragment;->res_names:[Ljava/lang/String;

    aget-object p1, v0, p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/fragments/CommonListExtFragment;->getID_byName(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private myGetIDFromResNames(I)I
    .locals 1

    add-int/lit8 p1, p1, 0x1

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x1

    .line 174
    iget-object v0, p0, Ling/galgaev/quran/fragments/CommonListExtFragment;->res_names:[Ljava/lang/String;

    aget-object p1, v0, p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/fragments/CommonListExtFragment;->getID_byName(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public static newInstance(I)Ling/galgaev/quran/fragments/CommonListExtFragment;
    .locals 2

    .line 45
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "EXlist_res"

    .line 46
    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 49
    new-instance p0, Ling/galgaev/quran/fragments/CommonListExtFragment;

    invoke-direct {p0}, Ling/galgaev/quran/fragments/CommonListExtFragment;-><init>()V

    .line 50
    invoke-virtual {p0, v0}, Ling/galgaev/quran/fragments/CommonListExtFragment;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method

.method private openCommonBook(II)V
    .locals 3

    .line 146
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 147
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/CommonListExtFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/activity/Common_Page_Activity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "page"

    .line 149
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 151
    invoke-direct {p0, p1}, Ling/galgaev/quran/fragments/CommonListExtFragment;->myGetChaptersFromResNames(I)I

    move-result p2

    const-string v1, "glavi"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 154
    invoke-direct {p0, p1}, Ling/galgaev/quran/fragments/CommonListExtFragment;->myGetIDFromResNames(I)I

    move-result p1

    const-string p2, "id_res_names"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 156
    invoke-virtual {p0, v0}, Ling/galgaev/quran/fragments/CommonListExtFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method getID_byName(Ljava/lang/String;)I
    .locals 3

    .line 192
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/CommonListExtFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "array"

    const-string v2, "ing.galgaev.quran"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const p3, 0x7f0c002d

    const/4 v0, 0x0

    .line 60
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 63
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/CommonListExtFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    if-eqz p2, :cond_0

    const-string p3, "EXlist_res"

    .line 67
    invoke-virtual {p2, p3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/fragments/CommonListExtFragment;->resExListResID:I

    .line 70
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/CommonListExtFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iget p3, p0, Ling/galgaev/quran/fragments/CommonListExtFragment;->resExListResID:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/fragments/CommonListExtFragment;->res_names:[Ljava/lang/String;

    const p2, 0x7f0901aa

    .line 76
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ExpandableListView;

    .line 80
    new-instance p3, Ling/galgaev/quran/adapters/CommontListExpAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/CommonListExtFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/fragments/CommonListExtFragment;->res_names:[Ljava/lang/String;

    invoke-direct {p3, v0, v1}, Ling/galgaev/quran/adapters/CommontListExpAdapter;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    iput-object p3, p0, Ling/galgaev/quran/fragments/CommonListExtFragment;->adapter:Ling/galgaev/quran/adapters/CommontListExpAdapter;

    .line 82
    iget-object p3, p0, Ling/galgaev/quran/fragments/CommonListExtFragment;->adapter:Ling/galgaev/quran/adapters/CommontListExpAdapter;

    invoke-virtual {p2, p3}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 83
    iget-object p3, p0, Ling/galgaev/quran/fragments/CommonListExtFragment;->groupClick:Landroid/widget/ExpandableListView$OnGroupClickListener;

    invoke-virtual {p2, p3}, Landroid/widget/ExpandableListView;->setOnGroupClickListener(Landroid/widget/ExpandableListView$OnGroupClickListener;)V

    .line 84
    iget-object p3, p0, Ling/galgaev/quran/fragments/CommonListExtFragment;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    invoke-virtual {p2, p3}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    const/4 p3, 0x0

    .line 86
    invoke-virtual {p2, p3}, Landroid/widget/ExpandableListView;->setGroupIndicator(Landroid/graphics/drawable/Drawable;)V

    .line 88
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p3, v0, :cond_0

    const/4 p3, 0x1

    .line 89
    invoke-virtual {p2, p3}, Landroid/widget/ExpandableListView;->setNestedScrollingEnabled(Z)V

    :cond_0
    return-object p1
.end method

.method public showToast(Landroid/view/View;I)V
    .locals 1

    .line 198
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/CommonListExtFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/fragments/CommonListExtFragment;->res_names:[Ljava/lang/String;

    aget-object p2, v0, p2

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    const/4 p2, 0x0

    const/16 v0, 0x11

    .line 200
    invoke-virtual {p1, v0, p2, p2}, Landroid/widget/Toast;->setGravity(III)V

    .line 206
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
