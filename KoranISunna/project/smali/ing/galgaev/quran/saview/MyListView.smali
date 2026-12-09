.class public Ling/galgaev/quran/saview/MyListView;
.super Landroid/widget/ListView;
.source "MyListView.java"


# instance fields
.field private background:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 19
    invoke-virtual {p0}, Ling/galgaev/quran/saview/MyListView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0800f5

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/saview/MyListView;->background:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 25
    invoke-virtual {p0}, Ling/galgaev/quran/saview/MyListView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 26
    invoke-virtual {p0, v1}, Ling/galgaev/quran/saview/MyListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 27
    :goto_0
    iget-object v2, p0, Ling/galgaev/quran/saview/MyListView;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    .line 28
    iget-object v3, p0, Ling/galgaev/quran/saview/MyListView;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 29
    invoke-virtual {p0}, Ling/galgaev/quran/saview/MyListView;->getWidth()I

    move-result v4

    .line 30
    invoke-virtual {p0}, Ling/galgaev/quran/saview/MyListView;->getHeight()I

    move-result v5

    :goto_1
    if-ge v0, v5, :cond_2

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v4, :cond_1

    .line 36
    iget-object v7, p0, Ling/galgaev/quran/saview/MyListView;->background:Landroid/graphics/Bitmap;

    int-to-float v8, v6

    int-to-float v9, v0

    const/4 v10, 0x0

    invoke-virtual {p1, v7, v8, v9, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    add-int/2addr v6, v2

    goto :goto_2

    :cond_1
    add-int/2addr v0, v3

    goto :goto_1

    .line 39
    :cond_2
    invoke-super {p0, p1}, Landroid/widget/ListView;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method
