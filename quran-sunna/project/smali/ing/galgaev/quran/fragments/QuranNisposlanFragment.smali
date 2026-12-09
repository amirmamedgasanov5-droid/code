.class public Ling/galgaev/quran/fragments/QuranNisposlanFragment;
.super Landroidx/fragment/app/Fragment;
.source "QuranNisposlanFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ling/galgaev/quran/intrface/MyAdapterClickListner;


# instance fields
.field final PLACE_ALL:I

.field final PLACE_MEDINA:I

.field final PLACE_MEKKA:I

.field final SORT_CHRONOLOGY:I

.field final SORT_COLOR:I

.field final SORT_NONE:I

.field adapter:Ling/galgaev/quran/adapters/QuranChapterAdapter;

.field private btChronos:Landroid/widget/Button;

.field private btMedin:Landroid/widget/Button;

.field private btMekka:Landroid/widget/Button;

.field defualtStyle:I

.field dlgExtendedJuze:Landroid/app/DialogFragment;

.field dlgGoToAya:Landroidx/appcompat/app/AppCompatDialogFragment;

.field private isChronology:Z

.field private isMekkanSurs:Z

.field lvMainChapter:Landroidx/recyclerview/widget/RecyclerView;

.field nisPOSlan:[I

.field pushedBtColor:I

.field quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

.field private statePlace:I

.field private stateSort:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 25
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput v0, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->stateSort:I

    .line 39
    iput v0, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->SORT_NONE:I

    const/4 v1, 0x1

    iput v1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->SORT_CHRONOLOGY:I

    const/4 v2, 0x2

    iput v2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->SORT_COLOR:I

    .line 41
    iput v0, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->statePlace:I

    .line 42
    iput v0, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->PLACE_ALL:I

    iput v1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->PLACE_MEKKA:I

    iput v2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->PLACE_MEDINA:I

    const v0, 0x7f08028d

    .line 88
    iput v0, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->pushedBtColor:I

    const v0, 0x7f080233

    .line 173
    iput v0, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->defualtStyle:I

    return-void
.end method

.method private refreshAdapter()V
    .locals 2

    .line 169
    iget-object v0, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->adapter:Ling/galgaev/quran/adapters/QuranChapterAdapter;

    iget-object v1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/adapters/QuranChapterAdapter;->setNewSorting(Ling/galgaev/quran/objects/QuranSort_Objs;)V

    return-void
.end method

.method private setButtomData(Landroid/widget/Button;)V
    .locals 0

    .line 81
    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private styleRESET(Landroid/widget/Button;)V
    .locals 1

    .line 176
    iget v0, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->defualtStyle:I

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method


# virtual methods
.method public longClick(ILandroid/view/View;)V
    .locals 1

    .line 211
    iget-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/QuranSort_Objs;->isPlaceALL()Z

    move-result p2

    if-nez p2, :cond_0

    .line 212
    iget-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/objects/QuranSort_Objs;->getPlacePos(I)I

    move-result p1

    .line 214
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/QuranSort_Objs;->isSortChrono()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 215
    iget-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/objects/QuranSort_Objs;->getPoryadokPos(I)I

    move-result p1

    .line 218
    :cond_1
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    const-string v0, "SuraNumber"

    .line 219
    invoke-virtual {p2, v0, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 220
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->dlgGoToAya:Landroidx/appcompat/app/AppCompatDialogFragment;

    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AppCompatDialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 222
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->dlgGoToAya:Landroidx/appcompat/app/AppCompatDialogFragment;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    const-string v0, "dlgGoToAya"

    invoke-virtual {p1, p2, v0}, Landroidx/appcompat/app/AppCompatDialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 95
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_3

    .line 118
    :sswitch_0
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/QuranSort_Objs;->isPlaceMekka()Z

    move-result p1

    if-nez p1, :cond_0

    .line 119
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/QuranSort_Objs;->setPlaceMekka()V

    .line 122
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btMekka:Landroid/widget/Button;

    iget v0, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->pushedBtColor:I

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 123
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btMedin:Landroid/widget/Button;

    invoke-direct {p0, p1}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->styleRESET(Landroid/widget/Button;)V

    goto :goto_0

    .line 125
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/QuranSort_Objs;->setPlaceALL()V

    .line 126
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btMekka:Landroid/widget/Button;

    invoke-direct {p0, p1}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->styleRESET(Landroid/widget/Button;)V

    .line 130
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/QuranSort_Objs;->setSortNone()V

    .line 131
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btChronos:Landroid/widget/Button;

    invoke-direct {p0, p1}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->styleRESET(Landroid/widget/Button;)V

    .line 133
    invoke-direct {p0}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->refreshAdapter()V

    goto :goto_3

    .line 138
    :sswitch_1
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/QuranSort_Objs;->isPlaceMedina()Z

    move-result p1

    if-nez p1, :cond_1

    .line 139
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/QuranSort_Objs;->setPlaceMedina()V

    .line 142
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btMedin:Landroid/widget/Button;

    iget v0, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->pushedBtColor:I

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 143
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btMekka:Landroid/widget/Button;

    invoke-direct {p0, p1}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->styleRESET(Landroid/widget/Button;)V

    goto :goto_1

    .line 145
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/QuranSort_Objs;->setPlaceALL()V

    .line 146
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btMedin:Landroid/widget/Button;

    invoke-direct {p0, p1}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->styleRESET(Landroid/widget/Button;)V

    .line 151
    :goto_1
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/QuranSort_Objs;->setSortNone()V

    .line 152
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btChronos:Landroid/widget/Button;

    invoke-direct {p0, p1}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->styleRESET(Landroid/widget/Button;)V

    .line 154
    invoke-direct {p0}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->refreshAdapter()V

    goto :goto_3

    .line 99
    :sswitch_2
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/QuranSort_Objs;->isSortChrono()Z

    move-result p1

    if-nez p1, :cond_2

    .line 100
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/QuranSort_Objs;->setSortChrono()V

    .line 101
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btChronos:Landroid/widget/Button;

    iget v0, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->pushedBtColor:I

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    goto :goto_2

    .line 103
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/QuranSort_Objs;->setSortNone()V

    .line 104
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btChronos:Landroid/widget/Button;

    invoke-direct {p0, p1}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->styleRESET(Landroid/widget/Button;)V

    .line 108
    :goto_2
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/QuranSort_Objs;->setPlaceALL()V

    .line 109
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btMekka:Landroid/widget/Button;

    invoke-direct {p0, p1}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->styleRESET(Landroid/widget/Button;)V

    .line 110
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btMedin:Landroid/widget/Button;

    invoke-direct {p0, p1}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->styleRESET(Landroid/widget/Button;)V

    .line 112
    invoke-direct {p0}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->refreshAdapter()V

    :goto_3
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f09006a -> :sswitch_2
        0x7f090070 -> :sswitch_1
        0x7f090071 -> :sswitch_0
    .end sparse-switch
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c00ce

    const/4 v0, 0x0

    .line 47
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f09006a

    .line 49
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btChronos:Landroid/widget/Button;

    .line 50
    iget-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btChronos:Landroid/widget/Button;

    invoke-direct {p0, p2}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->setButtomData(Landroid/widget/Button;)V

    const p2, 0x7f090071

    .line 51
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btMekka:Landroid/widget/Button;

    .line 52
    iget-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btMekka:Landroid/widget/Button;

    invoke-direct {p0, p2}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->setButtomData(Landroid/widget/Button;)V

    const p2, 0x7f090070

    .line 53
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btMedin:Landroid/widget/Button;

    .line 54
    iget-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->btMedin:Landroid/widget/Button;

    invoke-direct {p0, p2}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->setButtomData(Landroid/widget/Button;)V

    .line 57
    new-instance p2, Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-direct {p2}, Ling/galgaev/quran/objects/QuranSort_Objs;-><init>()V

    iput-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    const p2, 0x7f090235

    .line 59
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->lvMainChapter:Landroidx/recyclerview/widget/RecyclerView;

    .line 60
    iget-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->lvMainChapter:Landroidx/recyclerview/widget/RecyclerView;

    new-instance p3, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p3, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 61
    new-instance p2, Ling/galgaev/quran/adapters/QuranChapterAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    iget-object v0, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-direct {p2, p3, v0, p0}, Ling/galgaev/quran/adapters/QuranChapterAdapter;-><init>(Landroid/content/Context;Ling/galgaev/quran/objects/QuranSort_Objs;Ling/galgaev/quran/intrface/MyAdapterClickListner;)V

    iput-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->adapter:Ling/galgaev/quran/adapters/QuranChapterAdapter;

    .line 62
    iget-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->lvMainChapter:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p3, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->adapter:Ling/galgaev/quran/adapters/QuranChapterAdapter;

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 65
    new-instance p2, Ling/galgaev/quran/dialog/DialogGoToAya;

    invoke-direct {p2}, Ling/galgaev/quran/dialog/DialogGoToAya;-><init>()V

    iput-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->dlgGoToAya:Landroidx/appcompat/app/AppCompatDialogFragment;

    .line 66
    new-instance p2, Ling/galgaev/quran/dialog/DialogExtendedJuze;

    invoke-direct {p2}, Ling/galgaev/quran/dialog/DialogExtendedJuze;-><init>()V

    iput-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->dlgExtendedJuze:Landroid/app/DialogFragment;

    .line 67
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f033a18

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->nisPOSlan:[I

    return-object p1
.end method

.method public simpleClick(ILandroid/view/View;)V
    .locals 2

    .line 183
    iget-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/QuranSort_Objs;->isPlaceALL()Z

    move-result p2

    if-nez p2, :cond_0

    .line 184
    iget-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/objects/QuranSort_Objs;->getPlacePos(I)I

    move-result p1

    .line 186
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/QuranSort_Objs;->isSortChrono()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 187
    iget-object p2, p0, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->quranSortingObject:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/objects/QuranSort_Objs;->getPoryadokPos(I)I

    move-result p1

    .line 193
    :cond_1
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getApplication()Landroid/app/Application;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/MyApp;

    iget-object p2, p2, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    if-eqz p2, :cond_2

    .line 194
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getApplication()Landroid/app/Application;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/MyApp;

    iget-object p2, p2, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Ling/galgaev/quran/Q_ListMiX;->someEvent(II)V

    .line 195
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->finish()V

    goto :goto_0

    .line 198
    :cond_2
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 199
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    add-int/lit8 p1, p1, 0x1

    const-string v0, "nomerSuri"

    .line 200
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 201
    invoke-virtual {p0, p2}, Ling/galgaev/quran/fragments/QuranNisposlanFragment;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method
