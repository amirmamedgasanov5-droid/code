.class public Ling/galgaev/quran/adapters/KrepostImageAdapter;
.super Landroid/widget/BaseAdapter;
.source "KrepostImageAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/KrepostImageAdapter$ViewHolder;
    }
.end annotation


# static fields
.field public static final PIC_TITLES:[I


# instance fields
.field private glaviShort:[Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mInflater:Landroid/view/LayoutInflater;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x3c

    new-array v0, v0, [I

    .line 62
    fill-array-data v0, :array_0

    sput-object v0, Ling/galgaev/quran/adapters/KrepostImageAdapter;->PIC_TITLES:[I

    return-void

    :array_0
    .array-data 4
        0x1b
        0x7f08020c
        0x1
        0x7f08022c
        0x8
        0x7f08021d
        0x45
        0x7f08020f
        0xa
        0x7f080210
        0x5f
        0x7f080229
        0xd
        0x7f080216
        0xf
        0x7f080226
        0x10
        0x7f08021a
        0x19
        0x7f080219
        0x83
        0x7f080227
        0x15
        0x7f08017c
        0xe
        0x7f080217
        0x62
        0x7f080214
        0xb
        0x7f080211
        0x1c
        0x7f080225
        0x81
        0x7f08020a
        0x30
        0x7f08020b
        0x31
        0x7f080223
        0x50
        0x7f08022d
        0x3d
        0x7f08022e
        0x3f
        0x7f080220
        0x1a
        0x7f080212
        0x73
        0x7f080213
        0x44
        0x7f080221
        0x43
        0x7f080215
        0x23
        0x7f08021e
        0x5b
        0x7f08020d
        0x60
        0x7f080222
        0x24
        0x7f08022b
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 19
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 20
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostImageAdapter;->mContext:Landroid/content/Context;

    .line 21
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostImageAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 22
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0335f8

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostImageAdapter;->glaviShort:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 26
    sget-object v0, Ling/galgaev/quran/adapters/KrepostImageAdapter;->PIC_TITLES:[I

    array-length v0, v0

    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    if-nez p2, :cond_0

    .line 41
    new-instance p2, Ling/galgaev/quran/adapters/KrepostImageAdapter$ViewHolder;

    invoke-direct {p2}, Ling/galgaev/quran/adapters/KrepostImageAdapter$ViewHolder;-><init>()V

    .line 42
    iget-object p3, p0, Ling/galgaev/quran/adapters/KrepostImageAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0c007c

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    const v0, 0x7f090186

    .line 43
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p2, Ling/galgaev/quran/adapters/KrepostImageAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    const v0, 0x7f090386

    .line 44
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Ling/galgaev/quran/adapters/KrepostImageAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    .line 46
    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 48
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ling/galgaev/quran/adapters/KrepostImageAdapter$ViewHolder;

    move-object v3, p3

    move-object p3, p2

    move-object p2, v3

    .line 51
    :goto_0
    iget-object v0, p2, Ling/galgaev/quran/adapters/KrepostImageAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    sget-object v1, Ling/galgaev/quran/adapters/KrepostImageAdapter;->PIC_TITLES:[I

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 v2, p1, 0x1

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 52
    iget-object p2, p2, Ling/galgaev/quran/adapters/KrepostImageAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostImageAdapter;->glaviShort:[Ljava/lang/String;

    sget-object v1, Ling/galgaev/quran/adapters/KrepostImageAdapter;->PIC_TITLES:[I

    aget p1, v1, p1

    add-int/lit8 p1, p1, -0x1

    aget-object p1, v0, p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p3
.end method
