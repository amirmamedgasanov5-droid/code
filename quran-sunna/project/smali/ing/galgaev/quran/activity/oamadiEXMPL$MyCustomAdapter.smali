.class Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;
.super Landroid/widget/ArrayAdapter;
.source "oamadiEXMPL.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/activity/oamadiEXMPL;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyCustomAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ling/galgaev/quran/objects/pref_cb;",
        ">;"
    }
.end annotation


# instance fields
.field private countryList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/pref_cb;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Ling/galgaev/quran/activity/oamadiEXMPL;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/activity/oamadiEXMPL;Landroid/content/Context;ILjava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/pref_cb;",
            ">;)V"
        }
    .end annotation

    .line 87
    iput-object p1, p0, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;->this$0:Ling/galgaev/quran/activity/oamadiEXMPL;

    .line 88
    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 89
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;->countryList:Ljava/util/ArrayList;

    .line 90
    iget-object p1, p0, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;->countryList:Ljava/util/ArrayList;

    invoke-virtual {p1, p4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    .line 102
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    const-string v0, "myLogs"

    invoke-static {v0, p3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p2, :cond_0

    .line 105
    iget-object p2, p0, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;->this$0:Ling/galgaev/quran/activity/oamadiEXMPL;

    const-string p3, "layout_inflater"

    invoke-virtual {p2, p3}, Ling/galgaev/quran/activity/oamadiEXMPL;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const p3, 0x7f0c00b5

    const/4 v0, 0x0

    .line 107
    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 109
    new-instance p3, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter$ViewHolder;

    invoke-direct {p3, p0, v0}, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter$ViewHolder;-><init>(Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;Ling/galgaev/quran/activity/oamadiEXMPL$1;)V

    const v0, 0x7f09021c

    .line 110
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter$ViewHolder;->tvOpisanie:Landroid/widget/TextView;

    const v0, 0x7f09021b

    .line 111
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p3, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter$ViewHolder;->cbGalka:Landroid/widget/CheckBox;

    .line 112
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 114
    iget-object v0, p3, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter$ViewHolder;->cbGalka:Landroid/widget/CheckBox;

    new-instance v1, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter$1;-><init>(Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 127
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter$ViewHolder;

    .line 130
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;->countryList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/pref_cb;

    .line 131
    iget-object v0, p3, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter$ViewHolder;->tvOpisanie:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/pref_cb;->getCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 132
    iget-object v0, p3, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter$ViewHolder;->cbGalka:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/pref_cb;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 133
    iget-object v0, p3, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter$ViewHolder;->cbGalka:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/pref_cb;->isSelected()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 134
    iget-object p3, p3, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter$ViewHolder;->cbGalka:Landroid/widget/CheckBox;

    invoke-virtual {p3, p1}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    return-object p2
.end method
