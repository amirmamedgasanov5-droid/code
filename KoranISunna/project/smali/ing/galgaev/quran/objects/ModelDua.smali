.class public Ling/galgaev/quran/objects/ModelDua;
.super Ljava/lang/Object;
.source "ModelDua.java"

# interfaces
.implements Ling/galgaev/quran/intrface/ItemDua;


# static fields
.field public static final COLOR_BLUE:I = 0x0

.field public static final COLOR_GREEN:I = 0x1

.field public static final COLOR_RED:I = 0x2

.field public static final PRIORITY_LEVELS:[Ljava/lang/String;

.field public static final STATUS_CURRENT:I = 0x1

.field public static final STATUS_DONE:I = 0x2

.field public static final STATUS_OVERDUE:I


# instance fields
.field private arabic:Ljava/lang/String;

.field private comment:Ljava/lang/String;

.field private date:J

.field private dateStatus:I

.field private perevod:Ljava/lang/String;

.field private priority:I

.field private status:I

.field private timeStamp:J

.field private title:Ljava/lang/String;

.field private transliteration:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u0421\u0438\u043d\u0438\u0439"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\u0417\u0435\u043b\u0435\u043d\u044b\u0439"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "\u041a\u0440\u0430\u0441\u043d\u044b\u0439"

    aput-object v2, v0, v1

    .line 14
    sput-object v0, Ling/galgaev/quran/objects/ModelDua;->PRIORITY_LEVELS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 58
    iput v0, p0, Ling/galgaev/quran/objects/ModelDua;->status:I

    .line 59
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    iput-wide v0, p0, Ling/galgaev/quran/objects/ModelDua;->timeStamp:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIIJ)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Ling/galgaev/quran/objects/ModelDua;->title:Ljava/lang/String;

    .line 34
    iput-object p2, p0, Ling/galgaev/quran/objects/ModelDua;->arabic:Ljava/lang/String;

    .line 35
    iput-object p3, p0, Ling/galgaev/quran/objects/ModelDua;->perevod:Ljava/lang/String;

    .line 36
    iput-object p4, p0, Ling/galgaev/quran/objects/ModelDua;->transliteration:Ljava/lang/String;

    .line 37
    iput-object p5, p0, Ling/galgaev/quran/objects/ModelDua;->comment:Ljava/lang/String;

    .line 38
    iput-wide p6, p0, Ling/galgaev/quran/objects/ModelDua;->date:J

    .line 39
    iput p8, p0, Ling/galgaev/quran/objects/ModelDua;->priority:I

    .line 40
    iput p9, p0, Ling/galgaev/quran/objects/ModelDua;->status:I

    .line 41
    iput-wide p10, p0, Ling/galgaev/quran/objects/ModelDua;->timeStamp:J

    return-void
.end method


# virtual methods
.method public getArabic()Ljava/lang/String;
    .locals 1

    .line 103
    iget-object v0, p0, Ling/galgaev/quran/objects/ModelDua;->arabic:Ljava/lang/String;

    return-object v0
.end method

.method public getComment()Ljava/lang/String;
    .locals 1

    .line 127
    iget-object v0, p0, Ling/galgaev/quran/objects/ModelDua;->comment:Ljava/lang/String;

    return-object v0
.end method

.method public getDate()J
    .locals 2

    .line 139
    iget-wide v0, p0, Ling/galgaev/quran/objects/ModelDua;->date:J

    return-wide v0
.end method

.method public getDateStatus()I
    .locals 1

    .line 47
    iget v0, p0, Ling/galgaev/quran/objects/ModelDua;->dateStatus:I

    return v0
.end method

.method public getPerevod()Ljava/lang/String;
    .locals 1

    .line 111
    iget-object v0, p0, Ling/galgaev/quran/objects/ModelDua;->perevod:Ljava/lang/String;

    return-object v0
.end method

.method public getPriority()I
    .locals 1

    .line 147
    iget v0, p0, Ling/galgaev/quran/objects/ModelDua;->priority:I

    return v0
.end method

.method public getPriorityColor()I
    .locals 3

    .line 66
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelDua;->getPriority()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    if-eq v0, v1, :cond_3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    const/4 v0, 0x0

    return v0

    .line 69
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelDua;->getStatus()I

    move-result v0

    if-eq v0, v1, :cond_2

    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelDua;->getStatus()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const v0, 0x7f0600d4

    return v0

    :cond_2
    :goto_0
    const v0, 0x7f0600d3

    return v0

    .line 75
    :cond_3
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelDua;->getStatus()I

    move-result v0

    if-eq v0, v1, :cond_5

    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelDua;->getStatus()I

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    :cond_4
    const v0, 0x7f0600d8

    return v0

    :cond_5
    :goto_1
    const v0, 0x7f0600d7

    return v0

    .line 81
    :cond_6
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelDua;->getStatus()I

    move-result v0

    if-eq v0, v1, :cond_8

    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelDua;->getStatus()I

    move-result v0

    if-nez v0, :cond_7

    goto :goto_2

    :cond_7
    const v0, 0x7f0600d6

    return v0

    :cond_8
    :goto_2
    const v0, 0x7f0600d5

    return v0
.end method

.method public getStatus()I
    .locals 1

    .line 155
    iget v0, p0, Ling/galgaev/quran/objects/ModelDua;->status:I

    return v0
.end method

.method public getTimeStamp()J
    .locals 2

    .line 163
    iget-wide v0, p0, Ling/galgaev/quran/objects/ModelDua;->timeStamp:J

    return-wide v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Ling/galgaev/quran/objects/ModelDua;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getTransliteration()Ljava/lang/String;
    .locals 1

    .line 119
    iget-object v0, p0, Ling/galgaev/quran/objects/ModelDua;->transliteration:Ljava/lang/String;

    return-object v0
.end method

.method public isDua()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public setArabic(Ljava/lang/String;)V
    .locals 0

    .line 107
    iput-object p1, p0, Ling/galgaev/quran/objects/ModelDua;->arabic:Ljava/lang/String;

    return-void
.end method

.method public setComment(Ljava/lang/String;)V
    .locals 0

    .line 131
    iput-object p1, p0, Ling/galgaev/quran/objects/ModelDua;->comment:Ljava/lang/String;

    return-void
.end method

.method public setDate(J)V
    .locals 0

    .line 143
    iput-wide p1, p0, Ling/galgaev/quran/objects/ModelDua;->date:J

    return-void
.end method

.method public setDateStatus(I)V
    .locals 0

    .line 51
    iput p1, p0, Ling/galgaev/quran/objects/ModelDua;->dateStatus:I

    return-void
.end method

.method public setPerevod(Ljava/lang/String;)V
    .locals 0

    .line 115
    iput-object p1, p0, Ling/galgaev/quran/objects/ModelDua;->perevod:Ljava/lang/String;

    return-void
.end method

.method public setPriority(I)V
    .locals 0

    .line 151
    iput p1, p0, Ling/galgaev/quran/objects/ModelDua;->priority:I

    return-void
.end method

.method public setStatus(I)V
    .locals 0

    .line 159
    iput p1, p0, Ling/galgaev/quran/objects/ModelDua;->status:I

    return-void
.end method

.method public setTimeStamp(J)V
    .locals 0

    .line 167
    iput-wide p1, p0, Ling/galgaev/quran/objects/ModelDua;->timeStamp:J

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 135
    iput-object p1, p0, Ling/galgaev/quran/objects/ModelDua;->title:Ljava/lang/String;

    return-void
.end method

.method public setTransliteration(Ljava/lang/String;)V
    .locals 0

    .line 123
    iput-object p1, p0, Ling/galgaev/quran/objects/ModelDua;->transliteration:Ljava/lang/String;

    return-void
.end method
