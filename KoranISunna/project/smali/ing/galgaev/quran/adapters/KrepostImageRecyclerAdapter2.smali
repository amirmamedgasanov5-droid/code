.class public Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "KrepostImageRecyclerAdapter2.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private glaviShort:[Ljava/lang/String;

.field private mBackground:I

.field private mContext:Landroid/content/Context;

.field private mInflater:Landroid/view/LayoutInflater;

.field private mThumbIds:[Ljava/lang/Integer;

.field private final mTypedValue:Landroid/util/TypedValue;

.field private obraziCorector:[I

.field final options:Landroid/graphics/BitmapFactory$Options;


# direct methods
.method public constructor <init>(Landroid/content/Context;[I)V
    .locals 2

    .line 30
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 21
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->mTypedValue:Landroid/util/TypedValue;

    .line 28
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->options:Landroid/graphics/BitmapFactory$Options;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Integer;

    .line 91
    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->mThumbIds:[Ljava/lang/Integer;

    .line 31
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->mContext:Landroid/content/Context;

    .line 32
    iput-object p2, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->obraziCorector:[I

    .line 33
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->mInflater:Landroid/view/LayoutInflater;

    .line 34
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0335f8

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->glaviShort:[Ljava/lang/String;

    .line 36
    iget-object p2, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->options:Landroid/graphics/BitmapFactory$Options;

    sget-object v0, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    iput-object v0, p2, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 39
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    iget-object p2, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->mTypedValue:Landroid/util/TypedValue;

    const v0, 0x7f04017d

    const/4 v1, 0x1

    invoke-virtual {p1, v0, p2, v1}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 40
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->mTypedValue:Landroid/util/TypedValue;

    iget p1, p1, Landroid/util/TypedValue;->resourceId:I

    iput p1, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->mBackground:I

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 72
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->mThumbIds:[Ljava/lang/Integer;

    array-length v0, v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 19
    check-cast p1, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2$ViewHolder;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->onBindViewHolder(Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2$ViewHolder;I)V
    .locals 2

    .line 63
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->mThumbIds:[Ljava/lang/Integer;

    aget-object v1, v1, p2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 64
    iget-object v1, p1, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2$ViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 67
    iget-object p1, p1, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2$ViewHolder;->textView:Landroid/widget/TextView;

    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->glaviShort:[Ljava/lang/String;

    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->obraziCorector:[I

    aget p2, v1, p2

    add-int/lit8 p2, p2, -0x1

    aget-object p2, v0, p2

    invoke-static {p2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 19
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2$ViewHolder;
    .locals 2

    .line 50
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c007c

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 52
    iget p2, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;->mBackground:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 54
    new-instance p2, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2$ViewHolder;

    invoke-direct {p2, p0, p1}, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2$ViewHolder;-><init>(Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;Landroid/view/View;)V

    return-object p2
.end method
