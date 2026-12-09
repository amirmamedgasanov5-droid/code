.class Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment$SampleFragmentPagerAdapter;
.super Landroidx/fragment/app/FragmentPagerAdapter;
.source "ZakladkiTabsColorsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SampleFragmentPagerAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;Landroidx/fragment/app/FragmentManager;)V
    .locals 0

    .line 170
    iput-object p1, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment$SampleFragmentPagerAdapter;->this$0:Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;

    .line 171
    invoke-direct {p0, p2}, Landroidx/fragment/app/FragmentPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 243
    iget-object v0, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment$SampleFragmentPagerAdapter;->this$0:Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;

    invoke-static {v0}, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->access$000(Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .locals 1

    const/16 v0, 0x9

    if-ne p1, v0, :cond_0

    const p1, 0x7f0339c8

    const v0, 0x7f0339c9

    .line 188
    invoke-static {p1, v0}, Ling/galgaev/quran/fragments/CommonListFragment;->newInstance(II)Ling/galgaev/quran/fragments/CommonListFragment;

    move-result-object p1

    return-object p1

    :cond_0
    const/16 v0, 0x8

    if-ne p1, v0, :cond_1

    const p1, 0x7f033cb5

    .line 195
    invoke-static {p1}, Ling/galgaev/quran/fragments/CommonListExtFragment;->newInstance(I)Ling/galgaev/quran/fragments/CommonListExtFragment;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 v0, 0x7

    if-ne p1, v0, :cond_2

    const p1, 0x7f0339c0

    const v0, 0x7f0339c6

    .line 198
    invoke-static {p1, v0}, Ling/galgaev/quran/fragments/CommonListFragment;->newInstance(II)Ling/galgaev/quran/fragments/CommonListFragment;

    move-result-object p1

    return-object p1

    :cond_2
    const/4 v0, 0x6

    if-ne p1, v0, :cond_3

    const p1, 0x7f033cb2

    .line 201
    invoke-static {p1}, Ling/galgaev/quran/fragments/CommonListExtFragment;->newInstance(I)Ling/galgaev/quran/fragments/CommonListExtFragment;

    move-result-object p1

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    const p1, 0x7f033c89

    const v0, 0x7f033c92

    .line 207
    invoke-static {p1, v0}, Ling/galgaev/quran/fragments/CommonListFragment;->newInstance(II)Ling/galgaev/quran/fragments/CommonListFragment;

    move-result-object p1

    return-object p1

    :cond_4
    const/4 v0, 0x4

    if-ne p1, v0, :cond_5

    const p1, 0x7f0335dc

    const v0, 0x7f0335e5

    .line 216
    invoke-static {p1, v0}, Ling/galgaev/quran/fragments/CommonListFragment;->newInstance(II)Ling/galgaev/quran/fragments/CommonListFragment;

    move-result-object p1

    return-object p1

    :cond_5
    const/4 v0, 0x3

    if-ne p1, v0, :cond_6

    const p1, 0x7f0334d0

    .line 222
    invoke-static {p1}, Ling/galgaev/quran/fragments/CommonListExtFragment;->newInstance(I)Ling/galgaev/quran/fragments/CommonListExtFragment;

    move-result-object p1

    return-object p1

    :cond_6
    const/4 v0, 0x2

    if-ne p1, v0, :cond_7

    const p1, 0x7f033f2c

    const v0, 0x7f033f2d

    .line 225
    invoke-static {p1, v0}, Ling/galgaev/quran/fragments/CommonListFragment;->newInstance(II)Ling/galgaev/quran/fragments/CommonListFragment;

    move-result-object p1

    return-object p1

    :cond_7
    const/4 v0, 0x1

    if-ne p1, v0, :cond_8

    .line 228
    new-instance p1, Ling/galgaev/quran/fragments/JuzeFragment;

    invoke-direct {p1}, Ling/galgaev/quran/fragments/JuzeFragment;-><init>()V

    return-object p1

    :cond_8
    if-nez p1, :cond_9

    const p1, 0x7f033cbf

    const v0, 0x7f033f1c

    .line 231
    invoke-static {p1, v0}, Ling/galgaev/quran/fragments/CommonListFragment;->newInstance(II)Ling/galgaev/quran/fragments/CommonListFragment;

    move-result-object p1

    return-object p1

    .line 238
    :cond_9
    iget-object v0, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment$SampleFragmentPagerAdapter;->this$0:Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;

    invoke-static {v0}, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->access$000(Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/ColorPagerItem;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ColorPagerItem;->createFragment()Landroidx/fragment/app/Fragment;

    move-result-object p1

    return-object p1
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .locals 1

    .line 256
    iget-object v0, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment$SampleFragmentPagerAdapter;->this$0:Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;

    invoke-static {v0}, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->access$000(Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/ColorPagerItem;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ColorPagerItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method
