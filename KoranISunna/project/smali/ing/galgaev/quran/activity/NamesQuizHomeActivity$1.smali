.class Ling/galgaev/quran/activity/NamesQuizHomeActivity$1;
.super Ljava/lang/Object;
.source "NamesQuizHomeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/NamesQuizHomeActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/NamesQuizHomeActivity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/NamesQuizHomeActivity;)V
    .locals 0

    .line 22
    iput-object p1, p0, Ling/galgaev/quran/activity/NamesQuizHomeActivity$1;->this$0:Ling/galgaev/quran/activity/NamesQuizHomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 26
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Ling/galgaev/quran/activity/NamesQuizHomeActivity$1;->this$0:Ling/galgaev/quran/activity/NamesQuizHomeActivity;

    const-class v1, Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 28
    iget-object v0, p0, Ling/galgaev/quran/activity/NamesQuizHomeActivity$1;->this$0:Ling/galgaev/quran/activity/NamesQuizHomeActivity;

    const v1, 0x7f090118

    invoke-virtual {v0, v1}, Ling/galgaev/quran/activity/NamesQuizHomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    const v1, 0x7f10010e

    const/4 v2, 0x1

    .line 31
    :try_start_0
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-ge v0, v2, :cond_0

    .line 39
    iget-object p1, p0, Ling/galgaev/quran/activity/NamesQuizHomeActivity$1;->this$0:Ling/galgaev/quran/activity/NamesQuizHomeActivity;

    invoke-virtual {p1}, Ling/galgaev/quran/activity/NamesQuizHomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/activity/NamesQuizHomeActivity$1;->this$0:Ling/galgaev/quran/activity/NamesQuizHomeActivity;

    invoke-virtual {v0}, Ling/galgaev/quran/activity/NamesQuizHomeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    const-string v1, "numberOfQuestions"

    .line 44
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 47
    iget-object v0, p0, Ling/galgaev/quran/activity/NamesQuizHomeActivity$1;->this$0:Ling/galgaev/quran/activity/NamesQuizHomeActivity;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/activity/NamesQuizHomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 33
    :catch_0
    iget-object p1, p0, Ling/galgaev/quran/activity/NamesQuizHomeActivity$1;->this$0:Ling/galgaev/quran/activity/NamesQuizHomeActivity;

    invoke-virtual {p1}, Ling/galgaev/quran/activity/NamesQuizHomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/activity/NamesQuizHomeActivity$1;->this$0:Ling/galgaev/quran/activity/NamesQuizHomeActivity;

    invoke-virtual {v0}, Ling/galgaev/quran/activity/NamesQuizHomeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
