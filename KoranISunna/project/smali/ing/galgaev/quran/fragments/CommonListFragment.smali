.class public Ling/galgaev/quran/fragments/CommonListFragment;
.super Landroidx/fragment/app/Fragment;
.source "CommonListFragment.java"

# interfaces
.implements Ling/galgaev/quran/intrface/MyAdapterClickListner;


# static fields
.field public static final GLAVI_NAMES:Ljava/lang/String; = "glavi"

.field public static final ID_RES:Ljava/lang/String; = "id_res_names"


# instance fields
.field glavi:[Ljava/lang/String;

.field itemListener:Landroid/widget/AdapterView$OnItemClickListener;

.field itemlonglistner:Landroid/widget/AdapterView$OnItemLongClickListener;

.field resIntAdress:I

.field resNamesGlavi:I

.field rv:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 111
    new-instance v0, Ling/galgaev/quran/fragments/CommonListFragment$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/CommonListFragment$1;-><init>(Ling/galgaev/quran/fragments/CommonListFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/CommonListFragment;->itemListener:Landroid/widget/AdapterView$OnItemClickListener;

    .line 133
    new-instance v0, Ling/galgaev/quran/fragments/CommonListFragment$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/CommonListFragment$2;-><init>(Ling/galgaev/quran/fragments/CommonListFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/CommonListFragment;->itemlonglistner:Landroid/widget/AdapterView$OnItemLongClickListener;

    return-void
.end method

.method public static newInstance(II)Ling/galgaev/quran/fragments/CommonListFragment;
    .locals 2

    .line 43
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "glavi"

    .line 44
    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p0, "id_res_names"

    .line 45
    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 47
    new-instance p0, Ling/galgaev/quran/fragments/CommonListFragment;

    invoke-direct {p0}, Ling/galgaev/quran/fragments/CommonListFragment;-><init>()V

    .line 48
    invoke-virtual {p0, v0}, Ling/galgaev/quran/fragments/CommonListFragment;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method


# virtual methods
.method public longClick(ILandroid/view/View;)V
    .locals 0

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0036

    const/4 v0, 0x0

    .line 58
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 2

    .line 64
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 66
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/CommonListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    if-eqz p2, :cond_0

    const-string v0, "glavi"

    .line 71
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/fragments/CommonListFragment;->resNamesGlavi:I

    const-string v0, "id_res_names"

    .line 72
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/fragments/CommonListFragment;->resIntAdress:I

    .line 75
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/CommonListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iget v0, p0, Ling/galgaev/quran/fragments/CommonListFragment;->resNamesGlavi:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/fragments/CommonListFragment;->glavi:[Ljava/lang/String;

    .line 76
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 79
    new-instance p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 80
    new-instance p2, Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/CommonListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/fragments/CommonListFragment;->glavi:[Ljava/lang/String;

    invoke-direct {p2, v0, v1, p0}, Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter;-><init>(Landroid/content/Context;[Ljava/lang/String;Ling/galgaev/quran/intrface/MyAdapterClickListner;)V

    .line 81
    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    :cond_0
    return-void
.end method

.method public showToast(Landroid/view/View;I)V
    .locals 1

    .line 146
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/CommonListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/fragments/CommonListFragment;->glavi:[Ljava/lang/String;

    aget-object p2, v0, p2

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    const/4 p2, 0x0

    const/16 v0, 0x11

    .line 147
    invoke-virtual {p1, v0, p2, p2}, Landroid/widget/Toast;->setGravity(III)V

    .line 153
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public simpleClick(ILandroid/view/View;)V
    .locals 2

    .line 159
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 160
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/CommonListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Ling/galgaev/quran/activity/Common_Page_Activity;

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v0, "page"

    .line 162
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 163
    iget p1, p0, Ling/galgaev/quran/fragments/CommonListFragment;->resIntAdress:I

    const-string v0, "id_res_names"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 164
    iget p1, p0, Ling/galgaev/quran/fragments/CommonListFragment;->resNamesGlavi:I

    const-string v0, "glavi"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 165
    invoke-virtual {p0, p2}, Ling/galgaev/quran/fragments/CommonListFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
