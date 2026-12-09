.class public Ling/galgaev/quran/saview/SaTextView;
.super Landroid/widget/TextView;
.source "SaTextView.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 1

    .line 36
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onMeasure(II)V

    .line 38
    invoke-virtual {p0}, Ling/galgaev/quran/saview/SaTextView;->getMeasuredWidth()I

    move-result p1

    int-to-float p2, p1

    const v0, 0x3dcccccd    # 0.1f

    mul-float p2, p2, v0

    float-to-int p2, p2

    add-int/2addr p1, p2

    .line 42
    invoke-virtual {p0}, Ling/galgaev/quran/saview/SaTextView;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/saview/SaTextView;->setMeasuredDimension(II)V

    return-void
.end method
