.class Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;
.super Landroid/os/AsyncTask;
.source "NamesQuizActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/activity/NamesQuizActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LoadQuestionsTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/Integer;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/NamesQuizActivity;


# direct methods
.method private constructor <init>(Ling/galgaev/quran/activity/NamesQuizActivity;)V
    .locals 0

    .line 140
    iput-object p1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ling/galgaev/quran/activity/NamesQuizActivity;Ling/galgaev/quran/activity/NamesQuizActivity$1;)V
    .locals 0

    .line 140
    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;-><init>(Ling/galgaev/quran/activity/NamesQuizActivity;)V

    return-void
.end method

.method static synthetic access$700(Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;I)V
    .locals 0

    .line 140
    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->displayQuestion(I)V

    return-void
.end method

.method private displayQuestion(I)V
    .locals 5

    .line 242
    iget-object v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    const v1, 0x7f0c00b7

    invoke-virtual {v0, v1}, Ling/galgaev/quran/activity/NamesQuizActivity;->setContentView(I)V

    .line 245
    iget-object v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    const v1, 0x7f090233

    invoke-virtual {v0, v1}, Ling/galgaev/quran/activity/NamesQuizActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 246
    iget-object v1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {v1}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$300(Ling/galgaev/quran/activity/NamesQuizActivity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/activity/NamesQuizQuestion;

    invoke-virtual {v1}, Ling/galgaev/quran/activity/NamesQuizQuestion;->getQuestionType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 253
    iget-object v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    const v1, 0x7f090223

    invoke-virtual {v0, v1}, Ling/galgaev/quran/activity/NamesQuizActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    .line 255
    new-instance v1, Landroid/widget/ArrayAdapter;

    iget-object v2, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {v2}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$300(Ling/galgaev/quran/activity/NamesQuizActivity;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ling/galgaev/quran/activity/NamesQuizQuestion;

    invoke-virtual {v3}, Ling/galgaev/quran/activity/NamesQuizQuestion;->getAnswers()Ljava/util/List;

    move-result-object v3

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    const v4, 0x7f0c00b8

    invoke-direct {v1, v2, v4, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 256
    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 259
    new-instance v1, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask$1;-><init>(Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;I)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 140
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->doInBackground([Ljava/lang/String;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/Void;
    .locals 13

    .line 145
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 146
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 153
    iget-object v1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    iget-object v1, v1, Ling/galgaev/quran/activity/NamesQuizActivity;->namesRussia:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const-string v5, ","

    if-ge v4, v2, :cond_3

    aget-object v6, v1, v4

    .line 154
    invoke-virtual {v6, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 155
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 156
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 159
    :cond_0
    invoke-virtual {v6, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 160
    array-length v6, v5

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_2

    aget-object v8, v5, v7

    .line 161
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1

    .line 162
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 167
    :cond_3
    new-instance v1, Ljava/util/Random;

    iget-object v2, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {v2}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$100(Ling/galgaev/quran/activity/NamesQuizActivity;)J

    move-result-wide v6

    invoke-direct {v1, v6, v7}, Ljava/util/Random;-><init>(J)V

    .line 168
    invoke-static {v0, v1}, Ljava/util/Collections;->shuffle(Ljava/util/List;Ljava/util/Random;)V

    const/4 v2, 0x0

    .line 169
    :goto_3
    iget-object v4, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    iget-object v4, v4, Ling/galgaev/quran/activity/NamesQuizActivity;->namesRussia:[Ljava/lang/String;

    array-length v4, v4

    add-int/lit8 v4, v4, -0x1

    if-ge v2, v4, :cond_a

    .line 170
    iget-object v4, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    iget-object v4, v4, Ling/galgaev/quran/activity/NamesQuizActivity;->namesRussia:[Ljava/lang/String;

    aget-object v4, v4, v2

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v6, 0x3

    if-eqz v4, :cond_6

    .line 171
    iget-object v4, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    iget-object v4, v4, Ling/galgaev/quran/activity/NamesQuizActivity;->namesRussia:[Ljava/lang/String;

    aget-object v4, v4, v2

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 172
    array-length v7, v4

    const/4 v8, 0x0

    :goto_4
    if-ge v8, v7, :cond_9

    aget-object v9, v4, v8

    .line 173
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    iget-object v11, v11, Ling/galgaev/quran/activity/NamesQuizActivity;->namesArabic:[Ljava/lang/String;

    aget-object v11, v11, v2

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    iget-object v11, v11, Ling/galgaev/quran/activity/NamesQuizActivity;->namesArabic:[Ljava/lang/String;

    aget-object v11, v11, v2

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    move-object v10, v9

    const/4 v9, 0x0

    :goto_5
    if-ge v9, v6, :cond_5

    .line 175
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v11

    invoke-virtual {v1, v11}, Ljava/util/Random;->nextInt(I)I

    move-result v11

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 176
    :goto_6
    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_4

    .line 177
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v11

    invoke-virtual {v1, v11}, Ljava/util/Random;->nextInt(I)I

    move-result v11

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    goto :goto_6

    .line 179
    :cond_4
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    .line 181
    :cond_5
    invoke-virtual {p1, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    .line 184
    :cond_6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    iget-object v7, v7, Ling/galgaev/quran/activity/NamesQuizActivity;->namesArabic:[Ljava/lang/String;

    aget-object v7, v7, v2

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    iget-object v7, v7, Ling/galgaev/quran/activity/NamesQuizActivity;->namesArabic:[Ljava/lang/String;

    aget-object v7, v7, v2

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    iget-object v7, v7, Ling/galgaev/quran/activity/NamesQuizActivity;->namesRussia:[Ljava/lang/String;

    aget-object v7, v7, v2

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v7, v4

    const/4 v4, 0x0

    :goto_7
    if-ge v4, v6, :cond_8

    .line 186
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    invoke-virtual {v1, v8}, Ljava/util/Random;->nextInt(I)I

    move-result v8

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 187
    :goto_8
    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 188
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    invoke-virtual {v1, v8}, Ljava/util/Random;->nextInt(I)I

    move-result v8

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    goto :goto_8

    .line 190
    :cond_7
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 192
    :cond_8
    invoke-virtual {p1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_3

    .line 197
    :cond_a
    new-instance v0, Ljava/util/Random;

    iget-object v1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {v1}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$100(Ling/galgaev/quran/activity/NamesQuizActivity;)J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    .line 198
    invoke-static {p1, v0}, Ljava/util/Collections;->shuffle(Ljava/util/List;Ljava/util/Random;)V

    .line 202
    iget-object v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {v0}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$200(Ling/galgaev/quran/activity/NamesQuizActivity;)I

    move-result v0

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const-string v2, "Unable to parse question: "

    const-string v4, "NamesQuizActivity"

    if-ge v0, v1, :cond_b

    .line 204
    iget-object v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, v1}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$302(Ling/galgaev/quran/activity/NamesQuizActivity;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 205
    iget-object v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {v0}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$200(Ling/galgaev/quran/activity/NamesQuizActivity;)I

    move-result v0

    invoke-virtual {p1, v3, v0}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 207
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {v1}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$300(Ling/galgaev/quran/activity/NamesQuizActivity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-static {v0}, Ling/galgaev/quran/activity/NamesQuizQuestion;->parse(Ljava/lang/String;)Ling/galgaev/quran/activity/NamesQuizQuestion;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_9

    .line 210
    :catch_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9

    .line 215
    :cond_b
    iget-object v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, v1}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$302(Ling/galgaev/quran/activity/NamesQuizActivity;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 216
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 218
    :try_start_1
    iget-object v1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {v1}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$300(Ling/galgaev/quran/activity/NamesQuizActivity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-static {v0}, Ling/galgaev/quran/activity/NamesQuizQuestion;->parse(Ljava/lang/String;)Ling/galgaev/quran/activity/NamesQuizQuestion;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_a

    .line 221
    :catch_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a

    :cond_c
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 140
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 0

    .line 233
    iget-object p1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {p1}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$300(Ling/galgaev/quran/activity/NamesQuizActivity;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 235
    iget-object p1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-virtual {p1}, Ling/galgaev/quran/activity/NamesQuizActivity;->finish()V

    goto :goto_0

    .line 237
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->this$0:Ling/galgaev/quran/activity/NamesQuizActivity;

    invoke-static {p1}, Ling/galgaev/quran/activity/NamesQuizActivity;->access$400(Ling/galgaev/quran/activity/NamesQuizActivity;)I

    move-result p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->displayQuestion(I)V

    :goto_0
    return-void
.end method
