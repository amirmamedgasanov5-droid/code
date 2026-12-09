.class public Ling/galgaev/quran/activity/NamesQuizEndActivity;
.super Landroid/app/Activity;
.source "NamesQuizEndActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "NamesQuizEndActivity"


# instance fields
.field private correctAnswers:I

.field private incorrectAnswers:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 24
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "incorrectAnswers"

    const-string v1, "correctAnswers"

    if-eqz p1, :cond_0

    .line 27
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 28
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/activity/NamesQuizEndActivity;->correctAnswers:I

    .line 29
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/activity/NamesQuizEndActivity;->incorrectAnswers:I

    goto :goto_0

    .line 30
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/NamesQuizEndActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Ling/galgaev/quran/activity/NamesQuizEndActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Ling/galgaev/quran/activity/NamesQuizEndActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 31
    invoke-virtual {p0}, Ling/galgaev/quran/activity/NamesQuizEndActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/activity/NamesQuizEndActivity;->correctAnswers:I

    .line 32
    invoke-virtual {p0}, Ling/galgaev/quran/activity/NamesQuizEndActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/activity/NamesQuizEndActivity;->incorrectAnswers:I

    goto :goto_0

    :cond_1
    const-string p1, "NamesQuizEndActivity"

    const-string v0, "Data for the number of correct/incorrect answers was not provided. This indicates that this Activity was started incorrectly."

    .line 34
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 35
    iput p1, p0, Ling/galgaev/quran/activity/NamesQuizEndActivity;->correctAnswers:I

    .line 36
    iput p1, p0, Ling/galgaev/quran/activity/NamesQuizEndActivity;->incorrectAnswers:I

    :goto_0
    const p1, 0x7f0c00b9

    .line 40
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/NamesQuizEndActivity;->setContentView(I)V

    const p1, 0x7f090228

    .line 43
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/NamesQuizEndActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 44
    iget v0, p0, Ling/galgaev/quran/activity/NamesQuizEndActivity;->correctAnswers:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f09022b

    .line 46
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/NamesQuizEndActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 47
    iget v0, p0, Ling/galgaev/quran/activity/NamesQuizEndActivity;->incorrectAnswers:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f090225

    .line 50
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/NamesQuizEndActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 51
    new-instance v0, Ling/galgaev/quran/activity/NamesQuizEndActivity$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/NamesQuizEndActivity$1;-><init>(Ling/galgaev/quran/activity/NamesQuizEndActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 61
    iget v0, p0, Ling/galgaev/quran/activity/NamesQuizEndActivity;->correctAnswers:I

    const-string v1, "correctAnswers"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 62
    iget v0, p0, Ling/galgaev/quran/activity/NamesQuizEndActivity;->incorrectAnswers:I

    const-string v1, "incorrectAnswers"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 63
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method
