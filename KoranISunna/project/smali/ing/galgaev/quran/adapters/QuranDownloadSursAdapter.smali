.class public Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;
.super Landroid/widget/ArrayAdapter;
.source "QuranDownloadSursAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/QuranDownloadSursAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ling/galgaev/quran/objects/SelectableRow_Obj;",
        ">;"
    }
.end annotation


# instance fields
.field cb_click_listner:Landroid/view/View$OnClickListener;

.field private ctx:Landroid/content/Context;

.field public loadsurList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/SelectableRow_Obj;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/SelectableRow_Obj;",
            ">;)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 70
    new-instance p2, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter$1;

    invoke-direct {p2, p0}, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter$1;-><init>(Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;)V

    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;->cb_click_listner:Landroid/view/View$OnClickListener;

    .line 25
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;->ctx:Landroid/content/Context;

    .line 26
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;->loadsurList:Ljava/util/ArrayList;

    .line 27
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;->loadsurList:Ljava/util/ArrayList;

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    .line 42
    iget-object p2, p0, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;->ctx:Landroid/content/Context;

    const-string p3, "layout_inflater"

    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const p3, 0x7f0c00bf

    const/4 v0, 0x0

    .line 44
    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 46
    new-instance p3, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter$ViewHolder;

    invoke-direct {p3, p0, v0}, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter$ViewHolder;-><init>(Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;Ling/galgaev/quran/adapters/QuranDownloadSursAdapter$1;)V

    const v0, 0x7f0900a8

    .line 48
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p3, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter$ViewHolder;->cb_name:Landroid/widget/CheckBox;

    .line 49
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 51
    iget-object v0, p3, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter$ViewHolder;->cb_name:Landroid/widget/CheckBox;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;->cb_click_listner:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 55
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter$ViewHolder;

    .line 58
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter;->loadsurList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/SelectableRow_Obj;

    .line 60
    iget-object v0, p3, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter$ViewHolder;->cb_name:Landroid/widget/CheckBox;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ling/galgaev/quran/objects/SelectableRow_Obj;->getPos()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/SelectableRow_Obj;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 61
    iget-object v0, p3, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter$ViewHolder;->cb_name:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/SelectableRow_Obj;->isSelected()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 63
    iget-object p3, p3, Ling/galgaev/quran/adapters/QuranDownloadSursAdapter$ViewHolder;->cb_name:Landroid/widget/CheckBox;

    invoke-virtual {p3, p1}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    return-object p2
.end method
