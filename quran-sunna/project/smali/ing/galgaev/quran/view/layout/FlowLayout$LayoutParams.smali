.class public Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;
.super Landroid/view/ViewGroup$LayoutParams;
.source "FlowLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/view/layout/FlowLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LayoutParams"
.end annotation


# static fields
.field private static NO_SPACING:I = -0x1


# instance fields
.field private horizontalSpacing:I

.field private newLine:Z

.field private verticalSpacing:I

.field private x:I

.field private y:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 251
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 241
    sget p1, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->NO_SPACING:I

    iput p1, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->horizontalSpacing:I

    .line 242
    iput p1, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->verticalSpacing:I

    const/4 p1, 0x0

    .line 243
    iput-boolean p1, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->newLine:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 246
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 241
    sget v0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->NO_SPACING:I

    iput v0, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->horizontalSpacing:I

    .line 242
    iput v0, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->verticalSpacing:I

    const/4 v0, 0x0

    .line 243
    iput-boolean v0, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->newLine:Z

    .line 247
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->readStyleParameters(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    .line 255
    invoke-direct {p0, p1}, Landroid/view/ViewGroup$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    sget p1, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->NO_SPACING:I

    iput p1, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->horizontalSpacing:I

    .line 242
    iput p1, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->verticalSpacing:I

    const/4 p1, 0x0

    .line 243
    iput-boolean p1, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->newLine:Z

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;)I
    .locals 0

    .line 236
    iget p0, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->y:I

    return p0
.end method

.method static synthetic access$002(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;I)I
    .locals 0

    .line 236
    iput p1, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->y:I

    return p1
.end method

.method static synthetic access$100(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;)Z
    .locals 0

    .line 236
    iget-boolean p0, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->newLine:Z

    return p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;)I
    .locals 0

    .line 236
    iget p0, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->verticalSpacing:I

    return p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;)I
    .locals 0

    .line 236
    iget p0, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->horizontalSpacing:I

    return p0
.end method

.method static synthetic access$400(Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;)I
    .locals 0

    .line 236
    iget p0, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->x:I

    return p0
.end method

.method private readStyleParameters(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 272
    sget-object v0, Ling/galgaev/quran/R$styleable;->FlowLayout_LayoutParams:[I

    .line 273
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 275
    :try_start_0
    sget p2, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->NO_SPACING:I

    const/4 v0, 0x0

    .line 276
    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->horizontalSpacing:I

    const/4 p2, 0x2

    .line 278
    sget v1, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->NO_SPACING:I

    .line 279
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->verticalSpacing:I

    const/4 p2, 0x1

    .line 281
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->newLine:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 283
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :catchall_0
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 284
    throw p2
.end method


# virtual methods
.method public horizontalSpacingSpecified()Z
    .locals 2

    .line 259
    iget v0, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->horizontalSpacing:I

    sget v1, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->NO_SPACING:I

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setPosition(II)V
    .locals 0

    .line 267
    iput p1, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->x:I

    .line 268
    iput p2, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->y:I

    return-void
.end method

.method public verticalSpacingSpecified()Z
    .locals 2

    .line 263
    iget v0, p0, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->verticalSpacing:I

    sget v1, Ling/galgaev/quran/view/layout/FlowLayout$LayoutParams;->NO_SPACING:I

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
