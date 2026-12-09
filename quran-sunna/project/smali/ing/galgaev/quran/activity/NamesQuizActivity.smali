.class public Ling/galgaev/quran/activity/NamesQuizActivity;
.super Landroid/app/Activity;
.source "NamesQuizActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;
    }
.end annotation


# static fields
.field public static final DEFAULT_NUMBER_OF_QUESTIONS:I = 0x14

.field private static final TAG:Ljava/lang/String; = "NamesQuizActivity"


# instance fields
.field private correctAnswers:I

.field private currentQuestion:I

.field private incorrectAnswers:I

.field namesArabic:[Ljava/lang/String;

.field namesRussia:[Ljava/lang/String;

.field private numberOfQuestions:I

.field private questions:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/activity/NamesQuizQuestion;",
            ">;"
        }
    .end annotation
.end field

.field private seed:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/activity/NamesQuizActivity;)J
    .locals 2

    .line 27
    iget-wide v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->seed:J

    return-wide v0
.end method

.method static synthetic access$200(Ling/galgaev/quran/activity/NamesQuizActivity;)I
    .locals 0

    .line 27
    iget p0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->numberOfQuestions:I

    return p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/activity/NamesQuizActivity;)Ljava/util/ArrayList;
    .locals 0

    .line 27
    iget-object p0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->questions:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$302(Ling/galgaev/quran/activity/NamesQuizActivity;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 0

    .line 27
    iput-object p1, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->questions:Ljava/util/ArrayList;

    return-object p1
.end method

.method static synthetic access$400(Ling/galgaev/quran/activity/NamesQuizActivity;)I
    .locals 0

    .line 27
    iget p0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->currentQuestion:I

    return p0
.end method

.method static synthetic access$408(Ling/galgaev/quran/activity/NamesQuizActivity;)I
    .locals 2

    .line 27
    iget v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->currentQuestion:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->currentQuestion:I

    return v0
.end method

.method static synthetic access$500(Ling/galgaev/quran/activity/NamesQuizActivity;)I
    .locals 0

    .line 27
    iget p0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->correctAnswers:I

    return p0
.end method

.method static synthetic access$508(Ling/galgaev/quran/activity/NamesQuizActivity;)I
    .locals 2

    .line 27
    iget v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->correctAnswers:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->correctAnswers:I

    return v0
.end method

.method static synthetic access$600(Ling/galgaev/quran/activity/NamesQuizActivity;)I
    .locals 0

    .line 27
    iget p0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->incorrectAnswers:I

    return p0
.end method

.method static synthetic access$608(Ling/galgaev/quran/activity/NamesQuizActivity;)I
    .locals 2

    .line 27
    iget v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->incorrectAnswers:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->incorrectAnswers:I

    return v0
.end method

.method private loadQuestions(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 117
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 120
    :try_start_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/NamesQuizActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 121
    invoke-virtual {p0}, Ling/galgaev/quran/activity/NamesQuizActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    .line 122
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-direct {v6, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 126
    :cond_0
    :goto_1
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    const-string v6, "//"

    .line 128
    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_0

    .line 129
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    :cond_2
    return-object v0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 49
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->questions:Ljava/util/ArrayList;

    .line 53
    invoke-virtual {p0}, Ling/galgaev/quran/activity/NamesQuizActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0339b2

    .line 54
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->namesArabic:[Ljava/lang/String;

    const v1, 0x7f0339b3

    .line 55
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->namesRussia:[Ljava/lang/String;

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    const-string v1, "seed"

    .line 59
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 60
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->seed:J

    goto :goto_0

    .line 62
    :cond_0
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    invoke-virtual {v1}, Ljava/util/Random;->nextLong()J

    move-result-wide v1

    iput-wide v1, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->seed:J

    :goto_0
    const-string v1, "currentQuestion"

    .line 65
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 66
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->currentQuestion:I

    goto :goto_1

    .line 68
    :cond_1
    iput v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->currentQuestion:I

    :goto_1
    const-string v1, "correctAnswers"

    .line 71
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 72
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->correctAnswers:I

    goto :goto_2

    .line 74
    :cond_2
    iput v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->correctAnswers:I

    :goto_2
    const-string v1, "incorrectAnswers"

    .line 77
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 78
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->incorrectAnswers:I

    goto :goto_3

    .line 80
    :cond_3
    iput v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->incorrectAnswers:I

    goto :goto_3

    .line 84
    :cond_4
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    invoke-virtual {v1}, Ljava/util/Random;->nextLong()J

    move-result-wide v1

    iput-wide v1, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->seed:J

    .line 85
    iput v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->currentQuestion:I

    .line 86
    iput v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->correctAnswers:I

    .line 87
    iput v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->incorrectAnswers:I

    :goto_3
    const-string v1, "numberOfQuestions"

    if-eqz p1, :cond_5

    .line 91
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 92
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->numberOfQuestions:I

    goto :goto_4

    .line 93
    :cond_5
    invoke-virtual {p0}, Ling/galgaev/quran/activity/NamesQuizActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Ling/galgaev/quran/activity/NamesQuizActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 94
    invoke-virtual {p0}, Ling/galgaev/quran/activity/NamesQuizActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->numberOfQuestions:I

    .line 97
    :cond_6
    :goto_4
    new-instance p1, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;

    const/4 v1, 0x0

    invoke-direct {p1, p0, v1}, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;-><init>(Ling/galgaev/quran/activity/NamesQuizActivity;Ling/galgaev/quran/activity/NamesQuizActivity$1;)V

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "questions"

    aput-object v2, v1, v0

    invoke-virtual {p1, v1}, Ling/galgaev/quran/activity/NamesQuizActivity$LoadQuestionsTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 3

    .line 102
    iget-wide v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->seed:J

    const-string v2, "seed"

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 103
    iget v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->currentQuestion:I

    const-string v1, "currentQuestion"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 104
    iget v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->correctAnswers:I

    const-string v1, "correctAnswers"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 105
    iget v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->incorrectAnswers:I

    const-string v1, "incorrectAnswers"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 106
    iget v0, p0, Ling/galgaev/quran/activity/NamesQuizActivity;->numberOfQuestions:I

    const-string v1, "numberOfQuestions"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 107
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method
