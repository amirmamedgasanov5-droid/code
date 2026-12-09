.class public Ling/galgaev/quran/fragments/HadisNaizustListFragment;
.super Landroidx/fragment/app/Fragment;
.source "HadisNaizustListFragment.java"


# static fields
.field private static final ID_RES:Ljava/lang/String; = "id_res_names"

.field private static final PAGE_NUM:Ljava/lang/String; = "nomer_stranici"


# instance fields
.field hadis:[Ljava/lang/String;

.field hadisLIST:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;"
        }
    .end annotation
.end field

.field itemListener:Landroid/widget/AdapterView$OnItemClickListener;

.field itemLongListener:Landroid/widget/AdapterView$OnItemLongClickListener;

.field pageNum:I

.field play:Ling/galgaev/quran/common/PlayHadis_Zubri;

.field resIntAdress:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 113
    new-instance v0, Ling/galgaev/quran/fragments/HadisNaizustListFragment$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragment$1;-><init>(Ling/galgaev/quran/fragments/HadisNaizustListFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->itemListener:Landroid/widget/AdapterView$OnItemClickListener;

    .line 130
    new-instance v0, Ling/galgaev/quran/fragments/HadisNaizustListFragment$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragment$2;-><init>(Ling/galgaev/quran/fragments/HadisNaizustListFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->itemLongListener:Landroid/widget/AdapterView$OnItemLongClickListener;

    return-void
.end method

.method public static newInstance(II)Ling/galgaev/quran/fragments/HadisNaizustListFragment;
    .locals 2

    .line 36
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "id_res_names"

    .line 38
    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p0, "nomer_stranici"

    .line 39
    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 41
    new-instance p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment;

    invoke-direct {p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragment;-><init>()V

    .line 42
    invoke-virtual {p0, v0}, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c006b

    const/4 v0, 0x0

    .line 51
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 8

    .line 57
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 59
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    if-eqz p2, :cond_1

    const-string v0, "id_res_names"

    .line 64
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->resIntAdress:I

    const-string v0, "nomer_stranici"

    .line 65
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->pageNum:I

    const-string p2, "myLogs"

    const-string v0, "HadisNaizustListFragment \u043b\u0438\u0441\u0442 \u0441\u043e\u0437\u0434\u0430\u043d"

    .line 67
    invoke-static {p2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->resIntAdress:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->hadis:[Ljava/lang/String;

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->hadisLIST:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 76
    :goto_0
    iget-object v1, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->hadis:[Ljava/lang/String;

    array-length v1, v1

    div-int/lit8 v1, v1, 0x3

    if-ge v0, v1, :cond_0

    .line 77
    new-instance v1, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-direct {v1}, Ling/galgaev/quran/objects/Counter_Obj;-><init>()V

    .line 79
    iget-object v2, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->hadisLIST:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const v0, 0x7f0901b2

    .line 82
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    .line 87
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "StarsNamesFragment \u0434\u0430\u043b \u0430\u0434\u0440\u0435\u0441 - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->getTag()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " Pager "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f0900be

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    new-instance p2, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->hadis:[Ljava/lang/String;

    iget-object v3, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->hadisLIST:Ljava/util/ArrayList;

    invoke-direct {p2, v1, v2, v3}, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;-><init>(Landroid/content/Context;[Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 99
    new-instance v1, Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    iget v6, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->pageNum:I

    iget-object v7, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->hadisLIST:Ljava/util/ArrayList;

    move-object v2, v1

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/common/PlayHadis_Zubri;-><init>(Landroidx/fragment/app/FragmentActivity;Landroid/view/View;Landroid/widget/BaseAdapter;ILjava/util/ArrayList;)V

    iput-object v1, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->play:Ling/galgaev/quran/common/PlayHadis_Zubri;

    .line 102
    invoke-virtual {v0, p2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 103
    iget-object p1, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->itemListener:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 104
    iget-object p1, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->itemLongListener:Landroid/widget/AdapterView$OnItemLongClickListener;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    :cond_1
    return-void
.end method
