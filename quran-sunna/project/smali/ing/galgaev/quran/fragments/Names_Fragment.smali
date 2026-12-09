.class public Ling/galgaev/quran/fragments/Names_Fragment;
.super Landroidx/fragment/app/Fragment;
.source "Names_Fragment.java"


# static fields
.field public static final ARABIC:Ljava/lang/String; = "namesAr"

.field public static final DESCRIPTIONS:Ljava/lang/String; = "descriptions"

.field public static final RUSSIAN:Ljava/lang/String; = "namesRu"

.field public static final TOP_IMAGE:Ljava/lang/String; = "top image"

.field public static final TRANSCRIPT:Ljava/lang/String; = "names_tr"

.field public static namesArabic:[Ljava/lang/String;

.field public static namesRussia:[Ljava/lang/String;

.field public static namesTrascript:[Ljava/lang/String;


# instance fields
.field pageNumber:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method private sobiraemSoderjanie(Landroid/view/View;I)V
    .locals 1

    const v0, 0x7f090115

    .line 43
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ""

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0071

    const/4 v0, 0x0

    .line 25
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 27
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/Names_Fragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    if-eqz p2, :cond_0

    const-string p3, "numberOfPage"

    .line 30
    invoke-virtual {p2, p3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/fragments/Names_Fragment;->pageNumber:I

    .line 35
    iget p2, p0, Ling/galgaev/quran/fragments/Names_Fragment;->pageNumber:I

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/fragments/Names_Fragment;->sobiraemSoderjanie(Landroid/view/View;I)V

    :cond_0
    return-object p1
.end method
