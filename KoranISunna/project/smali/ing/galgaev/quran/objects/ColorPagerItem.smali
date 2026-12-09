.class public Ling/galgaev/quran/objects/ColorPagerItem;
.super Ljava/lang/Object;
.source "ColorPagerItem.java"


# instance fields
.field private final mDividerColor:I

.field private final mIndicatorColor:I

.field private final mTitle:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>(Ljava/lang/CharSequence;II)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Ling/galgaev/quran/objects/ColorPagerItem;->mTitle:Ljava/lang/CharSequence;

    .line 16
    iput p2, p0, Ling/galgaev/quran/objects/ColorPagerItem;->mIndicatorColor:I

    .line 17
    iput p3, p0, Ling/galgaev/quran/objects/ColorPagerItem;->mDividerColor:I

    return-void
.end method


# virtual methods
.method public createFragment()Landroidx/fragment/app/Fragment;
    .locals 3

    .line 22
    iget-object v0, p0, Ling/galgaev/quran/objects/ColorPagerItem;->mTitle:Ljava/lang/CharSequence;

    iget v1, p0, Ling/galgaev/quran/objects/ColorPagerItem;->mIndicatorColor:I

    iget v2, p0, Ling/galgaev/quran/objects/ColorPagerItem;->mDividerColor:I

    invoke-static {v0, v1, v2}, Ling/galgaev/quran/fragments/ZakladkiContent;->newInstance(Ljava/lang/CharSequence;II)Ling/galgaev/quran/fragments/ZakladkiContent;

    move-result-object v0

    return-object v0
.end method

.method public getDividerColor()I
    .locals 1

    .line 42
    iget v0, p0, Ling/galgaev/quran/objects/ColorPagerItem;->mDividerColor:I

    return v0
.end method

.method public getIndicatorColor()I
    .locals 1

    .line 37
    iget v0, p0, Ling/galgaev/quran/objects/ColorPagerItem;->mIndicatorColor:I

    return v0
.end method

.method public getTitle()Ljava/lang/CharSequence;
    .locals 1

    .line 32
    iget-object v0, p0, Ling/galgaev/quran/objects/ColorPagerItem;->mTitle:Ljava/lang/CharSequence;

    return-object v0
.end method
