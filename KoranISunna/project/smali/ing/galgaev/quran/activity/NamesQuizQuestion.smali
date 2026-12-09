.class final Ling/galgaev/quran/activity/NamesQuizQuestion;
.super Ljava/lang/Object;
.source "NamesQuizQuestion.java"


# instance fields
.field private final answers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final question:Ljava/lang/String;

.field private final questionType:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Ling/galgaev/quran/activity/NamesQuizQuestion;->questionType:Ljava/lang/String;

    .line 15
    iput-object p2, p0, Ling/galgaev/quran/activity/NamesQuizQuestion;->question:Ljava/lang/String;

    .line 16
    iput-object p3, p0, Ling/galgaev/quran/activity/NamesQuizQuestion;->answers:Ljava/util/ArrayList;

    return-void
.end method

.method public static parse(Ljava/lang/String;)Ling/galgaev/quran/activity/NamesQuizQuestion;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_2

    const-string v1, ","

    .line 35
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x4

    .line 41
    array-length v2, p0

    if-ge v1, v2, :cond_1

    const/4 v1, 0x0

    .line 42
    aget-object v1, p0, v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    .line 43
    aget-object v2, p0, v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    .line 45
    :goto_0
    array-length v4, p0

    if-ge v3, v4, :cond_0

    .line 46
    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 54
    :cond_0
    new-instance p0, Ling/galgaev/quran/activity/NamesQuizQuestion;

    invoke-direct {p0, v1, v2, v0}, Ling/galgaev/quran/activity/NamesQuizQuestion;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    return-object p0

    .line 50
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "NamesQuizQuestion had insufficient parts. Note that at least two answers are required."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 37
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "NamesQuizQuestion to be parsed was null."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method


# virtual methods
.method public final getAnswer()Ljava/lang/String;
    .locals 2

    .line 94
    iget-object v0, p0, Ling/galgaev/quran/activity/NamesQuizQuestion;->answers:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final getAnswers()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/activity/NamesQuizQuestion;->answers:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 84
    invoke-static {v0}, Ljava/util/Collections;->shuffle(Ljava/util/List;)V

    return-object v0
.end method

.method public final getQuestion()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Ling/galgaev/quran/activity/NamesQuizQuestion;->question:Ljava/lang/String;

    return-object v0
.end method

.method public final getQuestionType()Ljava/lang/String;
    .locals 1

    .line 64
    iget-object v0, p0, Ling/galgaev/quran/activity/NamesQuizQuestion;->questionType:Ljava/lang/String;

    return-object v0
.end method
