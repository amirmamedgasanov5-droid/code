.class public Ling/galgaev/quran/dialog/DialogChooseDownloadSura;
.super Landroid/app/DialogFragment;
.source "DialogChooseDownloadSura.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field adapter:Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;

.field downloadListExport:Ling/galgaev/quran/intrface/СhoiceAyaNumbers;

.field firstPush:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    const/4 v0, 0x1

    .line 27
    iput-boolean v0, p0, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->firstPush:Z

    return-void
.end method

.method private izmenitCheckBt(Z)V
    .locals 3

    .line 128
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->adapter:Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;->loadsurList:Ljava/util/ArrayList;

    const/4 v1, 0x0

    .line 129
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 130
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/SelectableRow_Obj;

    .line 131
    invoke-virtual {v2, p1}, Ling/galgaev/quran/objects/SelectableRow_Obj;->setSelected(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public onAttach(Landroid/app/Activity;)V
    .locals 0

    .line 39
    invoke-super {p0, p1}, Landroid/app/DialogFragment;->onAttach(Landroid/app/Activity;)V

    .line 41
    check-cast p1, Ling/galgaev/quran/intrface/СhoiceAyaNumbers;

    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->downloadListExport:Ling/galgaev/quran/intrface/СhoiceAyaNumbers;

    return-void
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 142
    invoke-super {p0, p1}, Landroid/app/DialogFragment;->onCancel(Landroid/content/DialogInterface;)V

    const-string p1, "myLogs"

    const-string v0, "Dialog 1: onCancel"

    .line 143
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 80
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f090051

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p1, v0, :cond_3

    const v0, 0x7f090055

    if-eq p1, v0, :cond_0

    goto :goto_2

    .line 95
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 97
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->adapter:Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;->loadsurList:Ljava/util/ArrayList;

    .line 98
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_2

    .line 99
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ling/galgaev/quran/objects/SelectableRow_Obj;

    .line 100
    invoke-virtual {v3}, Ling/galgaev/quran/objects/SelectableRow_Obj;->isSelected()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 102
    invoke-virtual {v3}, Ling/galgaev/quran/objects/SelectableRow_Obj;->getPos()I

    move-result v3

    add-int/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 105
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->downloadListExport:Ling/galgaev/quran/intrface/СhoiceAyaNumbers;

    invoke-interface {v0, p1}, Ling/galgaev/quran/intrface/СhoiceAyaNumbers;->suraNumsInterface(Ljava/util/ArrayList;)V

    .line 107
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->dismiss()V

    goto :goto_2

    .line 112
    :cond_3
    iget-boolean p1, p0, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->firstPush:Z

    if-eqz p1, :cond_4

    .line 113
    invoke-direct {p0, v2}, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->izmenitCheckBt(Z)V

    .line 114
    iput-boolean v1, p0, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->firstPush:Z

    goto :goto_1

    .line 116
    :cond_4
    invoke-direct {p0, v1}, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->izmenitCheckBt(Z)V

    .line 117
    iput-boolean v2, p0, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->firstPush:Z

    .line 120
    :goto_1
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->adapter:Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;->notifyDataSetChanged()V

    :goto_2
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 4

    .line 46
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->getDialog()Landroid/app/Dialog;

    move-result-object p3

    const-string v0, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0441\u0443\u0440\u044b"

    invoke-virtual {p3, v0}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    const/4 p3, 0x0

    const v0, 0x7f0c00c3

    .line 48
    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 52
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x72

    if-ge v0, v1, :cond_0

    .line 56
    new-instance v1, Ling/galgaev/quran/objects/SelectableRow_Obj;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->getActivity()Landroid/app/Activity;

    move-result-object v3

    invoke-static {v3}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v3

    .line 57
    invoke-virtual {v3}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->getActivity()Landroid/app/Activity;

    move-result-object v3

    invoke-static {v3}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v3

    .line 58
    invoke-virtual {v3}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Perevod()[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2, p3}, Ling/galgaev/quran/objects/SelectableRow_Obj;-><init>(ILjava/lang/String;Z)V

    .line 61
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 64
    :cond_0
    new-instance p3, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const v1, 0x7f0c00bf

    invoke-direct {p3, v0, v1, p2}, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;-><init>(Landroid/content/Context;ILjava/util/ArrayList;)V

    iput-object p3, p0, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->adapter:Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;

    const p2, 0x7f0901b5

    .line 66
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ListView;

    .line 67
    iget-object p3, p0, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;->adapter:Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;

    invoke-virtual {p2, p3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const p2, 0x7f090055

    .line 69
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090051

    .line 71
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    .line 72
    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 137
    invoke-super {p0, p1}, Landroid/app/DialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    return-void
.end method
