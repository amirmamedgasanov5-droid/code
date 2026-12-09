.class public Ling/galgaev/quran/adapters/WordsGridAdapter;
.super Landroid/widget/BaseAdapter;
.source "WordsGridAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/WordsGridAdapter$ViewHolder;
    }
.end annotation


# static fields
.field static final ARRAY:Ljava/lang/String; = "array"

.field static final PACKAGE:Ljava/lang/String; = "ing.galgaev.quran"

.field public static final RES_WORDS:Ljava/lang/String; = "s"

.field static final RES_WORDS_TJVD:Ljava/lang/String; = "st"

.field static final STRING_EMPTY:Ljava/lang/String; = ""

.field public static final STRING_H_TAB:Ljava/lang/String; = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"

.field public static final STRING_TAB:Ljava/lang/String; = "    "

.field public static final UNDERSCORE:Ljava/lang/String; = "_"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mInflater:Landroid/view/LayoutInflater;

.field wordsAya:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 2

    .line 29
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 31
    iput-object p1, p0, Ling/galgaev/quran/adapters/WordsGridAdapter;->mContext:Landroid/content/Context;

    .line 32
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/WordsGridAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 34
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "_"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "array"

    const-string v0, "ing.galgaev.quran"

    invoke-virtual {p1, p2, p3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 36
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/WordsGridAdapter;->wordsAya:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 41
    iget-object v0, p0, Ling/galgaev/quran/adapters/WordsGridAdapter;->wordsAya:[Ljava/lang/String;

    array-length v0, v0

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
    .locals 3

    if-nez p2, :cond_0

    .line 57
    new-instance p2, Ling/galgaev/quran/adapters/WordsGridAdapter$ViewHolder;

    invoke-direct {p2}, Ling/galgaev/quran/adapters/WordsGridAdapter$ViewHolder;-><init>()V

    .line 58
    iget-object p3, p0, Ling/galgaev/quran/adapters/WordsGridAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0c00b2

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    const v0, 0x7f09037c

    .line 60
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Ling/galgaev/quran/adapters/WordsGridAdapter$ViewHolder;->ar:Landroid/widget/TextView;

    const v0, 0x7f090392

    .line 61
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Ling/galgaev/quran/adapters/WordsGridAdapter$ViewHolder;->ru:Landroid/widget/TextView;

    .line 62
    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 64
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ling/galgaev/quran/adapters/WordsGridAdapter$ViewHolder;

    move-object v2, p3

    move-object p3, p2

    move-object p2, v2

    .line 66
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_____________ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/adapters/WordsGridAdapter;->wordsAya:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    iget-object v0, p2, Ling/galgaev/quran/adapters/WordsGridAdapter$ViewHolder;->ar:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/WordsGridAdapter;->wordsAya:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 68
    iget-object p1, p2, Ling/galgaev/quran/adapters/WordsGridAdapter$ViewHolder;->ar:Landroid/widget/TextView;

    const-string p2, " \u0411\u0411\u0411\u0411\u0411\u0411\u0411\u0411\u0411\u0411 "

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p3
.end method
