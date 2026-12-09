.class public Ling/galgaev/quran/activity/ShowInZagolovokCommon;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "ShowInZagolovokCommon.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field masShare:[Ljava/lang/String;

.field nomerStranici:I

.field prishol_Ot:Ljava/lang/String;

.field private razdel:[Ljava/lang/String;

.field private razdel_Names:[Ljava/lang/String;

.field tv_fullName:Landroid/widget/TextView;

.field zagolovok:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 75
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 76
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v1, "otKogoPrishel"

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 99
    :sswitch_0
    new-instance p1, Ling/galgaev/quran/common/PrefStarsCommon;

    iget-object v0, p0, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->prishol_Ot:Ljava/lang/String;

    invoke-direct {p1, p0, v0}, Ling/galgaev/quran/common/PrefStarsCommon;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 100
    iget v0, p0, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->nomerStranici:I

    invoke-virtual {p1, v0}, Ling/galgaev/quran/common/PrefStarsCommon;->addOrRemoveStar(I)V

    goto :goto_0

    .line 79
    :sswitch_1
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->masShare:[Ljava/lang/String;

    const/4 v0, 0x0

    aget-object v0, p1, v0

    const/4 v1, 0x1

    aget-object v1, p1, v1

    const/4 v2, 0x2

    aget-object p1, p1, v2

    invoke-static {p0, v0, v1, p1}, Ling/galgaev/quran/common/SharingCommon;->share(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 84
    :sswitch_2
    const-class p1, Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 85
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->prishol_Ot:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 86
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->razdel:[Ljava/lang/String;

    const-string v1, "imenaShort"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 87
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->razdel_Names:[Ljava/lang/String;

    const-string v1, "imenaFull"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 88
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 92
    :sswitch_3
    const-class p1, Ling/galgaev/quran/activity/PrefFastBack;

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 93
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->prishol_Ot:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 94
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->startActivity(Landroid/content/Intent;)V

    .line 106
    :goto_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->finish()V

    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f09005a -> :sswitch_3
        0x7f09005b -> :sswitch_2
        0x7f09005e -> :sswitch_1
        0x7f090061 -> :sswitch_0
    .end sparse-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 29
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 31
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->requestWindowFeature(I)Z

    const p1, 0x7f0c0037

    .line 32
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->setContentView(I)V

    const p1, 0x7f09005e

    .line 35
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 37
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09005a

    .line 39
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 41
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09005b

    .line 43
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 45
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090061

    .line 47
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 49
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090384

    .line 51
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->tv_fullName:Landroid/widget/TextView;

    .line 54
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "otKogoPrishel"

    .line 57
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->prishol_Ot:Ljava/lang/String;

    const-string v0, "imenaShort"

    .line 58
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->razdel:[Ljava/lang/String;

    const-string v0, "imenaFull"

    .line 59
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->razdel_Names:[Ljava/lang/String;

    const-string v0, "zagolovok"

    .line 61
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->zagolovok:Ljava/lang/String;

    const-string v0, "nomerStranici"

    const/4 v1, 0x0

    .line 64
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->nomerStranici:I

    const-string v0, "shara"

    .line 66
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->masShare:[Ljava/lang/String;

    .line 69
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->tv_fullName:Landroid/widget/TextView;

    iget-object v0, p0, Ling/galgaev/quran/activity/ShowInZagolovokCommon;->zagolovok:Ljava/lang/String;

    .line 70
    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
