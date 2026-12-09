.class public Ling/galgaev/quran/activity/oamadiEXMPL;
.super Landroidx/fragment/app/FragmentActivity;
.source "oamadiEXMPL.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;
    }
.end annotation


# instance fields
.field private dataAdapter:Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    return-void
.end method

.method private checkButtonClick()V
    .locals 0

    return-void
.end method

.method private displayListView()V
    .locals 6

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 46
    new-instance v1, Ling/galgaev/quran/objects/pref_cb;

    const/4 v2, 0x0

    const-string v3, "AFG"

    const-string v4, "Afghanistan"

    invoke-direct {v1, v3, v4, v2}, Ling/galgaev/quran/objects/pref_cb;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 47
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 48
    new-instance v1, Ling/galgaev/quran/objects/pref_cb;

    const/4 v3, 0x1

    const-string v4, "ALB"

    const-string v5, "Albania"

    invoke-direct {v1, v4, v5, v3}, Ling/galgaev/quran/objects/pref_cb;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 49
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 50
    new-instance v1, Ling/galgaev/quran/objects/pref_cb;

    const-string v4, "DZA"

    const-string v5, "Algeria"

    invoke-direct {v1, v4, v5, v2}, Ling/galgaev/quran/objects/pref_cb;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 51
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 52
    new-instance v1, Ling/galgaev/quran/objects/pref_cb;

    const-string v4, "ASM"

    const-string v5, "American Samoa"

    invoke-direct {v1, v4, v5, v3}, Ling/galgaev/quran/objects/pref_cb;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 53
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 54
    new-instance v1, Ling/galgaev/quran/objects/pref_cb;

    const-string v4, "AND"

    const-string v5, "Andorra"

    invoke-direct {v1, v4, v5, v3}, Ling/galgaev/quran/objects/pref_cb;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 55
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 56
    new-instance v1, Ling/galgaev/quran/objects/pref_cb;

    const-string v3, "AGO"

    const-string v4, "Angola"

    invoke-direct {v1, v3, v4, v2}, Ling/galgaev/quran/objects/pref_cb;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 57
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 58
    new-instance v1, Ling/galgaev/quran/objects/pref_cb;

    const-string v3, "AIA"

    const-string v4, "Anguilla"

    invoke-direct {v1, v3, v4, v2}, Ling/galgaev/quran/objects/pref_cb;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 59
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 62
    new-instance v1, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;

    const v2, 0x7f0c00b5

    invoke-direct {v1, p0, p0, v2, v0}, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;-><init>(Ling/galgaev/quran/activity/oamadiEXMPL;Landroid/content/Context;ILjava/util/ArrayList;)V

    iput-object v1, p0, Ling/galgaev/quran/activity/oamadiEXMPL;->dataAdapter:Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;

    const v0, 0x7f0901b3

    .line 64
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/oamadiEXMPL;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    .line 66
    iget-object v1, p0, Ling/galgaev/quran/activity/oamadiEXMPL;->dataAdapter:Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 69
    new-instance v1, Ling/galgaev/quran/activity/oamadiEXMPL$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/oamadiEXMPL$1;-><init>(Ling/galgaev/quran/activity/oamadiEXMPL;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 31
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c00b6

    .line 32
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/oamadiEXMPL;->setContentView(I)V

    .line 36
    invoke-direct {p0}, Ling/galgaev/quran/activity/oamadiEXMPL;->displayListView()V

    .line 38
    invoke-direct {p0}, Ling/galgaev/quran/activity/oamadiEXMPL;->checkButtonClick()V

    return-void
.end method
