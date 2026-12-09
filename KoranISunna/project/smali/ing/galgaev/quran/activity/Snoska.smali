.class public Ling/galgaev/quran/activity/Snoska;
.super Landroidx/fragment/app/FragmentActivity;
.source "Snoska.java"


# instance fields
.field nomerSnoski:I

.field snoski:[Ljava/lang/String;

.field tipSnoski:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 28
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 30
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Snoska;->requestWindowFeature(I)Z

    const v0, 0x7f0c00f6

    .line 31
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Snoska;->setContentView(I)V

    .line 33
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Snoska;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 36
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    const-string v2, "tip"

    invoke-virtual {v1, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/Snoska;->tipSnoski:Ljava/lang/String;

    .line 37
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    const-string v1, "snoska"

    invoke-virtual {v0, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr v0, p1

    iput v0, p0, Ling/galgaev/quran/activity/Snoska;->nomerSnoski:I
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 39
    invoke-virtual {p1}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Snoska: getQueryParameter  - NullPointerException "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myTags"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    :goto_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Snoska;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "snoski_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/activity/Snoska;->tipSnoski:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "array"

    const-string v2, "ing.galgaev.quran"

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 45
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Snoska;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/Snoska;->snoski:[Ljava/lang/String;

    const p1, 0x7f09038f

    .line 62
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Snoska;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 64
    iget-object v0, p0, Ling/galgaev/quran/activity/Snoska;->snoski:[Ljava/lang/String;

    iget v1, p0, Ling/galgaev/quran/activity/Snoska;->nomerSnoski:I

    aget-object v0, v0, v1

    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 66
    new-instance v0, Ling/galgaev/quran/activity/Snoska$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Snoska$1;-><init>(Ling/galgaev/quran/activity/Snoska;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method
