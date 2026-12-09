.class public Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;
.super Landroidx/fragment/app/ListFragment;
.source "HadisNaizustListFragmentOLD.java"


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

.field pageNum:I

.field play:Ling/galgaev/quran/common/PlayHadis_Zubri;

.field resIntAdress:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Landroidx/fragment/app/ListFragment;-><init>()V

    .line 94
    new-instance v0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD$1;-><init>(Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->itemListener:Landroid/widget/AdapterView$OnItemClickListener;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;I)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->audioHadisStart(I)V

    return-void
.end method

.method private audioHadisStart(I)V
    .locals 2

    .line 111
    iget-object v0, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->play:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget v1, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->pageNum:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1, p1}, Ling/galgaev/quran/common/PlayHadis_Zubri;->listItemClicked(II)V

    return-void
.end method

.method public static newInstance(II)Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;
    .locals 2

    .line 34
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "id_res_names"

    .line 36
    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p0, "nomer_stranici"

    .line 37
    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 39
    new-instance p0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;

    invoke-direct {p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;-><init>()V

    .line 40
    invoke-virtual {p0, v0}, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 7

    .line 47
    invoke-super {p0, p1}, Landroidx/fragment/app/ListFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 49
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string v0, "id_res_names"

    .line 54
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->resIntAdress:I

    const-string v0, "nomer_stranici"

    .line 55
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->pageNum:I

    const-string p1, "myLogs"

    const-string v0, "HadisNaizustListFragment \u043b\u0438\u0441\u0442 \u0441\u043e\u0437\u0434\u0430\u043d"

    .line 57
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->resIntAdress:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->hadis:[Ljava/lang/String;

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->hadisLIST:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 66
    :goto_0
    iget-object v1, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->hadis:[Ljava/lang/String;

    array-length v1, v1

    div-int/lit8 v1, v1, 0x3

    if-ge v0, v1, :cond_0

    .line 67
    new-instance v1, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-direct {v1}, Ling/galgaev/quran/objects/Counter_Obj;-><init>()V

    .line 69
    iget-object v2, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->hadisLIST:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 75
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ListFragment \u0434\u0430\u043b \u0430\u0434\u0440\u0435\u0441 - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->getTag()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " Pager "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v1, 0x7f0900be

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    new-instance p1, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;

    .line 83
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->hadis:[Ljava/lang/String;

    iget-object v2, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->hadisLIST:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1, v2}, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;-><init>(Landroid/content/Context;[Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 84
    new-instance v0, Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->getListView()Landroid/widget/ListView;

    move-result-object v3

    iget v5, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->pageNum:I

    iget-object v6, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->hadisLIST:Ljava/util/ArrayList;

    move-object v1, v0

    move-object v4, p1

    invoke-direct/range {v1 .. v6}, Ling/galgaev/quran/common/PlayHadis_Zubri;-><init>(Landroidx/fragment/app/FragmentActivity;Landroid/view/View;Landroid/widget/BaseAdapter;ILjava/util/ArrayList;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->play:Ling/galgaev/quran/common/PlayHadis_Zubri;

    .line 85
    invoke-virtual {p0, p1}, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->setListAdapter(Landroid/widget/ListAdapter;)V

    .line 86
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->getListView()Landroid/widget/ListView;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragmentOLD;->itemListener:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    :cond_1
    return-void
.end method
