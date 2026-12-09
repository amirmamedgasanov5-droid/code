.class public Ling/galgaev/quran/fragments/ShirkFragment;
.super Landroidx/fragment/app/ListFragment;
.source "ShirkFragment.java"


# instance fields
.field glavi:[Ljava/lang/String;

.field itemListener:Landroid/widget/AdapterView$OnItemClickListener;

.field itemlonglistner:Landroid/widget/AdapterView$OnItemLongClickListener;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Landroidx/fragment/app/ListFragment;-><init>()V

    .line 41
    new-instance v0, Ling/galgaev/quran/fragments/ShirkFragment$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/ShirkFragment$1;-><init>(Ling/galgaev/quran/fragments/ShirkFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/ShirkFragment;->itemListener:Landroid/widget/AdapterView$OnItemClickListener;

    .line 60
    new-instance v0, Ling/galgaev/quran/fragments/ShirkFragment$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/ShirkFragment$2;-><init>(Ling/galgaev/quran/fragments/ShirkFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/ShirkFragment;->itemlonglistner:Landroid/widget/AdapterView$OnItemLongClickListener;

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 2

    .line 26
    invoke-super {p0, p1}, Landroidx/fragment/app/ListFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 30
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ShirkFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f033c93

    .line 31
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/fragments/ShirkFragment;->glavi:[Ljava/lang/String;

    .line 33
    new-instance p1, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ShirkFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/fragments/ShirkFragment;->glavi:[Ljava/lang/String;

    invoke-direct {p1, v0, v1}, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    .line 34
    invoke-virtual {p0, p1}, Ling/galgaev/quran/fragments/ShirkFragment;->setListAdapter(Landroid/widget/ListAdapter;)V

    .line 35
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ShirkFragment;->getListView()Landroid/widget/ListView;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/fragments/ShirkFragment;->itemListener:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 36
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ShirkFragment;->getListView()Landroid/widget/ListView;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/fragments/ShirkFragment;->itemlonglistner:Landroid/widget/AdapterView$OnItemLongClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    return-void
.end method

.method public showToast(Landroid/view/View;I)V
    .locals 1

    .line 74
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ShirkFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/fragments/ShirkFragment;->glavi:[Ljava/lang/String;

    aget-object p2, v0, p2

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    const/4 p2, 0x0

    const/16 v0, 0x11

    .line 76
    invoke-virtual {p1, v0, p2, p2}, Landroid/widget/Toast;->setGravity(III)V

    .line 81
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
