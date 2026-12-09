.class public Ling/galgaev/quran/activity/NamesQuizHomeActivity;
.super Landroid/app/Activity;
.source "NamesQuizHomeActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 18
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0070

    .line 19
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/NamesQuizHomeActivity;->setContentView(I)V

    const p1, 0x7f090081

    .line 21
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/NamesQuizHomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 22
    new-instance v0, Ling/galgaev/quran/activity/NamesQuizHomeActivity$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/NamesQuizHomeActivity$1;-><init>(Ling/galgaev/quran/activity/NamesQuizHomeActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
