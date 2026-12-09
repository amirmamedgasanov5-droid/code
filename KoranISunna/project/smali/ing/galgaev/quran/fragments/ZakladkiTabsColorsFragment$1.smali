.class Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment$1;
.super Ljava/lang/Object;
.source "ZakladkiTabsColorsFragment.java"

# interfaces
.implements Lcom/example/android/common/view/SlidingTabLayoutMyMiX$TabColorizer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;)V
    .locals 0

    .line 137
    iput-object p1, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment$1;->this$0:Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDividerColor(I)I
    .locals 1

    .line 146
    iget-object v0, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment$1;->this$0:Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;

    invoke-static {v0}, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->access$000(Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/ColorPagerItem;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ColorPagerItem;->getDividerColor()I

    move-result p1

    return p1
.end method

.method public getIndicatorColor(I)I
    .locals 1

    .line 141
    iget-object v0, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment$1;->this$0:Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;

    invoke-static {v0}, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->access$000(Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/ColorPagerItem;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ColorPagerItem;->getIndicatorColor()I

    move-result p1

    return p1
.end method
