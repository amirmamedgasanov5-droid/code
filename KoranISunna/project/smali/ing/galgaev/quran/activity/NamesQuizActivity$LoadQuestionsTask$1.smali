.class Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;
.super Ljava/lang/Object;
.source "NamesQuizActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->displayQuestion(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

.field final synthetic val$questionID:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;I)V
    .locals 0

    .line 259
    iput-object p1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    iput p2, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->val$questionID:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 262
    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 263
    iget-object p2, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    iget-object p2, p2, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {p2}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$300(Ling/galgaev/quran/activity/NamesQuizActivity;)Ljava/util/ArrayList;

    move-result-object p2

    iget p3, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->val$questionID:I

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/activity/NamesQuizQuestion;

    invoke-virtual {p2}, Ling/galgaev/quran/activity/NamesQuizQuestion;->getAnswer()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    .line 264
    iget-object p1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    iget-object p1, p1, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {p1}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$508(Ling/galgaev/quran/activity/NamesQuizActivity;)I

    .line 265
    iget-object p1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    iget-object p1, p1, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-virtual {p1}, Ling/galgaev/quran/activity/NamesQuizActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object p3, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    iget-object p3, p3, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-virtual {p3}, Ling/galgaev/quran/activity/NamesQuizActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const p4, 0x7f1000b5

    invoke-virtual {p3, p4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 267
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    iget-object p1, p1, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {p1}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$608(Ling/galgaev/quran/activity/NamesQuizActivity;)I

    .line 268
    iget-object p1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    iget-object p1, p1, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-virtual {p1}, Ling/galgaev/quran/activity/NamesQuizActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object p3, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    iget-object p3, p3, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-virtual {p3}, Ling/galgaev/quran/activity/NamesQuizActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const p4, 0x7f1000b6

    invoke-virtual {p3, p4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 272
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    iget-object p1, p1, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {p1}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$408(Ling/galgaev/quran/activity/NamesQuizActivity;)I

    .line 274
    iget-object p1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    iget-object p1, p1, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {p1}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$400(Ling/galgaev/quran/activity/NamesQuizActivity;)I

    move-result p1

    iget-object p2, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    iget-object p2, p2, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {p2}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$300(Ling/galgaev/quran/activity/NamesQuizActivity;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    if-gt p1, p2, :cond_1

    .line 275
    iget-object p1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    iget-object p2, p1, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {p2}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$400(Ling/galgaev/quran/activity/NamesQuizActivity;)I

    move-result p2

    invoke-static {p1, p2}, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->access$700(Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;I)V

    goto :goto_1

    .line 278
    :cond_1
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    iget-object p2, p2, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    const-class p3, Ling/galgaev/quran/activity/NamesQuizEndActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 279
    iget-object p2, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    iget-object p2, p2, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {p2}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$500(Ling/galgaev/quran/activity/NamesQuizActivity;)I

    move-result p2

    const-string p3, "correctAnswers"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 280
    iget-object p2, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    iget-object p2, p2, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {p2}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$600(Ling/galgaev/quran/activity/NamesQuizActivity;)I

    move-result p2

    const-string p3, "incorrectAnswers"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 281
    iget-object p2, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    iget-object p2, p2, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/activity/NamesQuizActivity;->startActivity(Landroid/content/Intent;)V

    .line 283
    iget-object p1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;->this$1:Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    iget-object p1, p1, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-virtual {p1}, Ling/galgaev/quran/activity/NamesQuizActivity;->finish()V

    :goto_1
    return-void
.end method
