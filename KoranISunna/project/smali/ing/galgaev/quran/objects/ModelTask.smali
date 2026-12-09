.class public Ling/galgaev/quran/objects/ModelTask;
.super Ljava/lang/Object;
.source "ModelTask.java"

# interfaces
.implements Ling/galgaev/quran/intrface/ItemReminder;


# static fields
.field public static final ACTION_ACTIVITY:I = 0x1

.field public static final ACTION_NOTIFICATION:I = 0x0

.field public static final COLOR_BIRCH:I = 0x5

.field public static final COLOR_BLUE:I = 0x0

.field public static final COLOR_BOX:[Ljava/lang/String;

.field public static final COLOR_GREEN:I = 0x1

.field public static final COLOR_PINK:I = 0x4

.field public static final COLOR_RED:I = 0x2

.field public static final COLOR_YELOW:I = 0x3

.field public static final IMPORTANCE_HIGH:I = 0x4

.field public static final IMPORTANCE_LEVELS:[Ljava/lang/String;

.field public static final IMPORTANCE_LOW:I = 0x2

.field public static final IMPORTANCE_MAX:I = 0x5

.field public static final IMPORTANCE_MIN:I = 0x1

.field public static final IMPORTANCE_NONE:I = 0x0

.field public static final IMPORTANCE_NORMAL:I = 0x3

.field public static final LINK_RANDOM:Ljava/lang/String; = "random"

.field public static final REMINDER_TYPS:[Ljava/lang/String;

.field public static final REPEAT_DAYOFWEEK:I = 0x1

.field public static final REPEAT_EVERYDAY:I = 0x0

.field public static final REPEAT_MODE:[Ljava/lang/String;

.field public static final REPEAT_ONETIME:I = 0x2

.field public static final STATUS_CURRENT:I = 0x1

.field public static final STATUS_DONE:I = 0x2

.field public static final STATUS_OVERDUE:I = 0x0

.field public static final TYPE_AZKAR:I = 0x1

.field public static final TYPE_HADIS:I = 0x3

.field public static final TYPE_NAMES:I = 0x2

.field public static final TYPE_QURAN:I


# instance fields
.field private action:I

.field private buffDay:I

.field private date:J

.field private dateStatus:I

.field private daysInWeek:I

.field private link:Ljava/lang/String;

.field private minutesPlus:I

.field private preferences:I

.field private priority:I

.field private repeatMode:I

.field private status:I

.field private timeStamp:J

.field private title:Ljava/lang/String;

.field private type:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    const/4 v0, 0x6

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "\u0421\u0438\u043d\u0438\u0439"

    aput-object v3, v1, v2

    const/4 v3, 0x1

    const-string v4, "\u0417\u0435\u043b\u0435\u043d\u044b\u0439"

    aput-object v4, v1, v3

    const/4 v4, 0x2

    const-string v5, "\u041a\u0440\u0430\u0441\u043d\u044b\u0439"

    aput-object v5, v1, v4

    const/4 v5, 0x3

    const-string v6, "\u0416\u0435\u043b\u0442\u044b\u0439"

    aput-object v6, v1, v5

    const/4 v6, 0x4

    const-string v7, "\u0420\u043e\u0437\u043e\u0432\u044b\u0439"

    aput-object v7, v1, v6

    const/4 v7, 0x5

    const-string v8, "\u0411\u0435\u0440\u0435\u0437\u043e\u0432\u044b\u0439"

    aput-object v8, v1, v7

    .line 14
    sput-object v1, Ling/galgaev/quran/objects/ModelTask;->COLOR_BOX:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u041d\u0435\u0442"

    aput-object v1, v0, v2

    const-string v1, "\u041c\u0438\u043d\u0438\u043c\u0430\u043b\u044c\u043d\u043e\u0435"

    aput-object v1, v0, v3

    const-string v1, "\u041d\u0438\u0437\u043a\u043e\u0435"

    aput-object v1, v0, v4

    const-string v1, "\u0421\u0440\u0435\u0434\u043d\u0435\u0435"

    aput-object v1, v0, v5

    const-string v1, "\u0412\u044b\u0441\u043e\u043a\u043e\u0435"

    aput-object v1, v0, v6

    const-string v1, "\u041c\u0430\u043a\u0441\u0438\u043c\u0430\u043b\u044c\u043d\u043e\u0435"

    aput-object v1, v0, v7

    .line 23
    sput-object v0, Ling/galgaev/quran/objects/ModelTask;->IMPORTANCE_LEVELS:[Ljava/lang/String;

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0415\u0436\u0435\u0434\u043d\u0435\u0432\u043d\u043e"

    aput-object v1, v0, v2

    const-string v1, "\u0414\u043d\u0438 \u043d\u0435\u0434\u0435\u043b\u0438"

    aput-object v1, v0, v3

    const-string v1, "\u0415\u0434\u0438\u043d\u0438\u0447\u043d\u043e"

    aput-object v1, v0, v4

    .line 35
    sput-object v0, Ling/galgaev/quran/objects/ModelTask;->REPEAT_MODE:[Ljava/lang/String;

    new-array v0, v6, [Ljava/lang/String;

    const-string v1, "Quran"

    aput-object v1, v0, v2

    const-string v1, "Azkar"

    aput-object v1, v0, v3

    const-string v1, "Names"

    aput-object v1, v0, v4

    const-string v1, "Hadith"

    aput-object v1, v0, v5

    .line 45
    sput-object v0, Ling/galgaev/quran/objects/ModelTask;->REMINDER_TYPS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 63
    iput v0, p0, Ling/galgaev/quran/objects/ModelTask;->buffDay:I

    .line 78
    iput v0, p0, Ling/galgaev/quran/objects/ModelTask;->status:I

    .line 79
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    iput-wide v0, p0, Ling/galgaev/quran/objects/ModelTask;->timeStamp:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIIIJIIJLjava/lang/String;I)V
    .locals 1

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 63
    iput v0, p0, Ling/galgaev/quran/objects/ModelTask;->buffDay:I

    .line 83
    iput-object p1, p0, Ling/galgaev/quran/objects/ModelTask;->title:Ljava/lang/String;

    .line 84
    iput p2, p0, Ling/galgaev/quran/objects/ModelTask;->type:I

    .line 85
    iput p3, p0, Ling/galgaev/quran/objects/ModelTask;->action:I

    .line 86
    iput p4, p0, Ling/galgaev/quran/objects/ModelTask;->repeatMode:I

    .line 87
    iput p5, p0, Ling/galgaev/quran/objects/ModelTask;->minutesPlus:I

    .line 88
    iput p6, p0, Ling/galgaev/quran/objects/ModelTask;->daysInWeek:I

    .line 89
    iput-wide p7, p0, Ling/galgaev/quran/objects/ModelTask;->date:J

    .line 90
    iput p9, p0, Ling/galgaev/quran/objects/ModelTask;->priority:I

    .line 91
    iput p10, p0, Ling/galgaev/quran/objects/ModelTask;->status:I

    .line 92
    iput-wide p11, p0, Ling/galgaev/quran/objects/ModelTask;->timeStamp:J

    .line 93
    iput-object p13, p0, Ling/galgaev/quran/objects/ModelTask;->link:Ljava/lang/String;

    .line 94
    iput p14, p0, Ling/galgaev/quran/objects/ModelTask;->preferences:I

    return-void
.end method

.method private timeDescription(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 151
    iget-wide v0, p0, Ling/galgaev/quran/objects/ModelTask;->date:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    return-object p1

    :cond_0
    const-string p1, " ..."

    return-object p1
.end method

.method private typeDescription()Ljava/lang/String;
    .locals 2

    .line 159
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getType()I

    move-result v0

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    const-string v0, "hadith "

    return-object v0

    :cond_1
    const-string v0, "Names "

    return-object v0

    :cond_2
    const-string v0, "azkar "

    return-object v0

    :cond_3
    const-string v0, "Quran "

    return-object v0
.end method

.method private weekDaysDescription(Landroid/content/res/Resources;)Ljava/lang/String;
    .locals 4

    .line 136
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getBoolArrWeekDays()[Z

    move-result-object v0

    const-string v1, ""

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x7

    if-ge v2, v3, :cond_1

    .line 139
    aget-boolean v3, v0, v2

    if-eqz v3, :cond_0

    .line 141
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ling/galgaev/quran/common/UtilsTime;->WEEK:[I

    aget v1, v1, v2

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 144
    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_2

    const-string v1, "... "

    .line 147
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " - "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Ling/galgaev/quran/objects/ModelTask;->date:J

    invoke-static {v0, v1}, Ling/galgaev/quran/common/UtilsTime;->getTime(J)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ling/galgaev/quran/objects/ModelTask;->timeDescription(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public convert_setWeekBoolArrToInt([Z)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x7

    if-ge v0, v2, :cond_1

    .line 351
    aget-boolean v2, p1, v0

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    shl-int/2addr v2, v0

    or-int/2addr v1, v2

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 354
    :cond_1
    invoke-virtual {p0, v1}, Ling/galgaev/quran/objects/ModelTask;->setIntDaysWeek(I)V

    return-void
.end method

.method public getAction()I
    .locals 1

    .line 243
    iget v0, p0, Ling/galgaev/quran/objects/ModelTask;->action:I

    return v0
.end method

.method public getBoolArrWeekDays()[Z
    .locals 7

    .line 335
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getIntDaysWeek()I

    move-result v0

    .line 336
    sget-object v1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Convert int "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x7

    new-array v2, v1, [Z

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_1

    const/4 v5, 0x1

    shl-int v6, v5, v4

    and-int/2addr v6, v0

    if-eqz v6, :cond_0

    goto :goto_1

    :cond_0
    const/4 v5, 0x0

    .line 342
    :goto_1
    aput-boolean v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-object v2
.end method

.method public getBuffWeekDay()I
    .locals 1

    .line 310
    iget v0, p0, Ling/galgaev/quran/objects/ModelTask;->buffDay:I

    return v0
.end method

.method public getDataArchiveDescription(Landroid/content/res/Resources;)Ljava/lang/String;
    .locals 3

    .line 99
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v0

    const-string v1, " - "

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 102
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f1001ad

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ling/galgaev/quran/objects/ModelTask;->typeDescription()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ling/galgaev/quran/objects/ModelTask;->date:J

    invoke-static {v1, v2}, Ling/galgaev/quran/common/UtilsTime;->getFullDate(J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/objects/ModelTask;->timeDescription(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 108
    :cond_1
    invoke-direct {p0, p1}, Ling/galgaev/quran/objects/ModelTask;->weekDaysDescription(Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 105
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f1001ab

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ling/galgaev/quran/objects/ModelTask;->date:J

    invoke-static {v1, v2}, Ling/galgaev/quran/common/UtilsTime;->getTime(J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/objects/ModelTask;->timeDescription(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getDataDescription(Landroid/content/res/Resources;)Ljava/lang/String;
    .locals 2

    .line 117
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 p1, 0x2

    if-eq v0, p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 120
    :cond_0
    iget-wide v0, p0, Ling/galgaev/quran/objects/ModelTask;->date:J

    invoke-static {v0, v1}, Ling/galgaev/quran/common/UtilsTime;->getFullDate(J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/objects/ModelTask;->timeDescription(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 126
    :cond_1
    invoke-direct {p0, p1}, Ling/galgaev/quran/objects/ModelTask;->weekDaysDescription(Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 123
    :cond_2
    iget-wide v0, p0, Ling/galgaev/quran/objects/ModelTask;->date:J

    invoke-static {v0, v1}, Ling/galgaev/quran/common/UtilsTime;->getTime(J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/objects/ModelTask;->timeDescription(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getDate()J
    .locals 2

    .line 251
    iget-wide v0, p0, Ling/galgaev/quran/objects/ModelTask;->date:J

    return-wide v0
.end method

.method public getDateStatus()I
    .locals 1

    .line 67
    iget v0, p0, Ling/galgaev/quran/objects/ModelTask;->dateStatus:I

    return v0
.end method

.method public getIntDaysWeek()I
    .locals 1

    .line 299
    iget v0, p0, Ling/galgaev/quran/objects/ModelTask;->daysInWeek:I

    return v0
.end method

.method public getLink()Ljava/lang/String;
    .locals 1

    .line 291
    iget-object v0, p0, Ling/galgaev/quran/objects/ModelTask;->link:Ljava/lang/String;

    return-object v0
.end method

.method public getMinutesPlus()I
    .locals 1

    .line 326
    iget v0, p0, Ling/galgaev/quran/objects/ModelTask;->minutesPlus:I

    return v0
.end method

.method public getPreferences()I
    .locals 1

    .line 318
    iget v0, p0, Ling/galgaev/quran/objects/ModelTask;->preferences:I

    return v0
.end method

.method public getPriority()I
    .locals 1

    .line 267
    iget v0, p0, Ling/galgaev/quran/objects/ModelTask;->priority:I

    return v0
.end method

.method public getPriorityColor()I
    .locals 3

    .line 177
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getPriority()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_f

    if-eq v0, v1, :cond_c

    const/4 v2, 0x2

    if-eq v0, v2, :cond_9

    const/4 v2, 0x3

    if-eq v0, v2, :cond_6

    const/4 v2, 0x4

    if-eq v0, v2, :cond_3

    const/4 v2, 0x5

    if-eq v0, v2, :cond_0

    const/4 v0, 0x0

    return v0

    .line 204
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getStatus()I

    move-result v0

    if-eq v0, v1, :cond_2

    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getStatus()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const v0, 0x7f0600d2

    return v0

    :cond_2
    :goto_0
    const v0, 0x7f0600d1

    return v0

    .line 210
    :cond_3
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getStatus()I

    move-result v0

    if-eq v0, v1, :cond_5

    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getStatus()I

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    :cond_4
    const v0, 0x7f0600da

    return v0

    :cond_5
    :goto_1
    const v0, 0x7f0600d9

    return v0

    .line 198
    :cond_6
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getStatus()I

    move-result v0

    if-eq v0, v1, :cond_8

    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getStatus()I

    move-result v0

    if-nez v0, :cond_7

    goto :goto_2

    :cond_7
    const v0, 0x7f0600dc

    return v0

    :cond_8
    :goto_2
    const v0, 0x7f0600db

    return v0

    .line 180
    :cond_9
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getStatus()I

    move-result v0

    if-eq v0, v1, :cond_b

    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getStatus()I

    move-result v0

    if-nez v0, :cond_a

    goto :goto_3

    :cond_a
    const v0, 0x7f0600d4

    return v0

    :cond_b
    :goto_3
    const v0, 0x7f0600d3

    return v0

    .line 186
    :cond_c
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getStatus()I

    move-result v0

    if-eq v0, v1, :cond_e

    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getStatus()I

    move-result v0

    if-nez v0, :cond_d

    goto :goto_4

    :cond_d
    const v0, 0x7f0600d8

    return v0

    :cond_e
    :goto_4
    const v0, 0x7f0600d7

    return v0

    .line 192
    :cond_f
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getStatus()I

    move-result v0

    if-eq v0, v1, :cond_11

    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getStatus()I

    move-result v0

    if-nez v0, :cond_10

    goto :goto_5

    :cond_10
    const v0, 0x7f0600d6

    return v0

    :cond_11
    :goto_5
    const v0, 0x7f0600d5

    return v0
.end method

.method public getRepeatMode()I
    .locals 1

    .line 259
    iget v0, p0, Ling/galgaev/quran/objects/ModelTask;->repeatMode:I

    return v0
.end method

.method public getStatus()I
    .locals 1

    .line 275
    iget v0, p0, Ling/galgaev/quran/objects/ModelTask;->status:I

    return v0
.end method

.method public getTimeStamp()J
    .locals 2

    .line 283
    iget-wide v0, p0, Ling/galgaev/quran/objects/ModelTask;->timeStamp:J

    return-wide v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 227
    iget-object v0, p0, Ling/galgaev/quran/objects/ModelTask;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 235
    iget v0, p0, Ling/galgaev/quran/objects/ModelTask;->type:I

    return v0
.end method

.method public isTask()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public setAction(I)V
    .locals 0

    .line 247
    iput p1, p0, Ling/galgaev/quran/objects/ModelTask;->action:I

    return-void
.end method

.method public setBuffWeekDay(I)V
    .locals 0

    .line 314
    iput p1, p0, Ling/galgaev/quran/objects/ModelTask;->buffDay:I

    return-void
.end method

.method public setDate(J)V
    .locals 0

    .line 255
    iput-wide p1, p0, Ling/galgaev/quran/objects/ModelTask;->date:J

    return-void
.end method

.method public setDateStatus(I)V
    .locals 0

    .line 71
    iput p1, p0, Ling/galgaev/quran/objects/ModelTask;->dateStatus:I

    return-void
.end method

.method public setIntDaysWeek(I)V
    .locals 3

    .line 303
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d int \u043d\u0435\u0434\u0435\u043b\u0438 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 305
    iput p1, p0, Ling/galgaev/quran/objects/ModelTask;->daysInWeek:I

    return-void
.end method

.method public setLink(Ljava/lang/String;)V
    .locals 0

    .line 295
    iput-object p1, p0, Ling/galgaev/quran/objects/ModelTask;->link:Ljava/lang/String;

    return-void
.end method

.method public setMinutesPlus(I)V
    .locals 0

    .line 330
    iput p1, p0, Ling/galgaev/quran/objects/ModelTask;->minutesPlus:I

    return-void
.end method

.method public setPreferences(I)V
    .locals 0

    .line 322
    iput p1, p0, Ling/galgaev/quran/objects/ModelTask;->preferences:I

    return-void
.end method

.method public setPriority(I)V
    .locals 0

    .line 271
    iput p1, p0, Ling/galgaev/quran/objects/ModelTask;->priority:I

    return-void
.end method

.method public setRepeatMode(I)V
    .locals 0

    .line 263
    iput p1, p0, Ling/galgaev/quran/objects/ModelTask;->repeatMode:I

    return-void
.end method

.method public setStatus(I)V
    .locals 0

    .line 279
    iput p1, p0, Ling/galgaev/quran/objects/ModelTask;->status:I

    return-void
.end method

.method public setTimeStamp(J)V
    .locals 0

    .line 287
    iput-wide p1, p0, Ling/galgaev/quran/objects/ModelTask;->timeStamp:J

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 231
    iput-object p1, p0, Ling/galgaev/quran/objects/ModelTask;->title:Ljava/lang/String;

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 239
    iput p1, p0, Ling/galgaev/quran/objects/ModelTask;->type:I

    return-void
.end method
