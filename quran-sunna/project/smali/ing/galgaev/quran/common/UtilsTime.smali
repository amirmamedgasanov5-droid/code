.class public Ling/galgaev/quran/common/UtilsTime;
.super Ljava/lang/Object;
.source "UtilsTime.java"


# static fields
.field public static final PROBEL:Ljava/lang/String; = " "

.field public static final WEEK:[I

.field public static final WEEKFULL:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x7

    new-array v1, v0, [I

    .line 87
    fill-array-data v1, :array_0

    sput-object v1, Ling/galgaev/quran/common/UtilsTime;->WEEK:[I

    new-array v0, v0, [I

    .line 88
    fill-array-data v0, :array_1

    sput-object v0, Ling/galgaev/quran/common/UtilsTime;->WEEKFULL:[I

    return-void

    :array_0
    .array-data 4
        0x7f1001e6
        0x7f1001e2
        0x7f1001ea
        0x7f1001ec
        0x7f1001e8
        0x7f1001e0
        0x7f1001e4
    .end array-data

    :array_1
    .array-data 4
        0x7f1001e7
        0x7f1001e3
        0x7f1001eb
        0x7f1001e5
        0x7f1001e9
        0x7f1001e1
        0x7f1001e5
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDate(J)Ljava/lang/String;
    .locals 2

    .line 20
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "dd.MM.yy"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 21
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getDateHijraDMY(III)Ljava/lang/String;
    .locals 0

    .line 57
    invoke-static {p0, p1, p2}, Ling/galgaev/quran/common/UtilsTime;->getHijraDate(III)Ljava/util/Calendar;

    move-result-object p0

    .line 58
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 p2, 0x5

    invoke-virtual {p0, p2}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p2, 0x2

    invoke-virtual {p0, p2}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-static {p2}, Ling/galgaev/quran/common/UtilsTime;->getMonthNameRu(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Ljava/util/Calendar;->get(I)I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u0433.\u0445."

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getDateHijraDMY(J)Ljava/lang/String;
    .locals 1

    const-string v0, "line.separator"

    .line 37
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Ling/galgaev/quran/common/UtilsTime;->getDateHijraDMY(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getDateHijraDMY(JLjava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 44
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 45
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 p0, 0x5

    .line 47
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p1

    const/4 v1, 0x2

    .line 48
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v3, 0x1

    .line 49
    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 51
    invoke-static {v0, v2, p1}, Ling/galgaev/quran/common/UtilsTime;->getHijraDate(III)Ljava/util/Calendar;

    move-result-object p1

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result p0

    invoke-static {p0}, Ling/galgaev/quran/common/UtilsTime;->getMonthNameRu(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/util/Calendar;->get(I)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u0433.\u0445."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getFullDate(J)Ljava/lang/String;
    .locals 2

    .line 15
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "dd.MM.yy - HH:mm"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 16
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getHijraDate(III)Ljava/util/Calendar;
    .locals 1

    .line 30
    new-instance v0, Ljava/util/GregorianCalendar;

    invoke-direct {v0, p0, p1, p2}, Ljava/util/GregorianCalendar;-><init>(III)V

    .line 31
    new-instance p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;

    invoke-direct {p0}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;-><init>()V

    .line 32
    invoke-virtual {v0}, Ljava/util/GregorianCalendar;->getTime()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    return-object p0
.end method

.method private static getMonthNameRu(I)Ljava/lang/String;
    .locals 0

    packed-switch p0, :pswitch_data_0

    const-string p0, "\u043c\u0435\u0441\u044f\u0446"

    goto :goto_0

    :pswitch_0
    const-string p0, " \u0417\u0443\u043b\u044c-\u0425\u0438\u0434\u0436\u0430 "

    goto :goto_0

    :pswitch_1
    const-string p0, " \u0417\u0443\u043b\u044c-\u041a\u044b\'\u0434\u0430 "

    goto :goto_0

    :pswitch_2
    const-string p0, " \u0428\u0430\u0432\u0432\u0430\u043b\u044c "

    goto :goto_0

    :pswitch_3
    const-string p0, " \u0420\u0430\u043c\u0430\u0434\u0430\u043d "

    goto :goto_0

    :pswitch_4
    const-string p0, " \u0428\u0430\'\u0431\u0430\u043d "

    goto :goto_0

    :pswitch_5
    const-string p0, " \u0420\u0430\u0434\u0436\u0430\u0431 "

    goto :goto_0

    :pswitch_6
    const-string p0, " \u0414\u0436\u0443\u043c\u0430\u0434\u0430 \u0430\u0441-\u0421\u0430\u043d\u0438 "

    goto :goto_0

    :pswitch_7
    const-string p0, " \u0414\u0436\u0443\u043c\u0430\u0434\u0430 \u0430\u043b\u044c-\u0423\u043b\u044f "

    goto :goto_0

    :pswitch_8
    const-string p0, " \u0420\u0430\u0431\u0438\' \u0430\u0441-\u0421\u0430\u043d\u0438 "

    goto :goto_0

    :pswitch_9
    const-string p0, " \u0420\u0430\u0431\u0438\' \u0430\u043b\u044c-\u0410\u0432\u0432\u0430\u043b\u044c "

    goto :goto_0

    :pswitch_a
    const-string p0, " \u0421\u0430\u0444\u0430\u0440 "

    goto :goto_0

    :pswitch_b
    const-string p0, " \u041c\u0443\u0445\u0430\u0440\u0440\u0430\u043c "

    :goto_0
    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getNowDateHijraDMY()Ljava/lang/String;
    .locals 1

    const-string v0, "line.separator"

    .line 62
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ling/galgaev/quran/common/UtilsTime;->getNowDateHijraDMY(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getNowDateHijraDMY(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 67
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x5

    .line 68
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v3, 0x2

    .line 69
    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    const/4 v5, 0x1

    .line 70
    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 72
    invoke-static {v0, v4, v2}, Ling/galgaev/quran/common/UtilsTime;->getHijraDate(III)Ljava/util/Calendar;

    move-result-object v0

    .line 73
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-static {v1}, Ling/galgaev/quran/common/UtilsTime;->getMonthNameRu(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u0433.\u0445."

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getNowDateHijraMD()Ljava/lang/String;
    .locals 6

    .line 77
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x5

    .line 78
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v3, 0x2

    .line 79
    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    const/4 v5, 0x1

    .line 80
    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 82
    invoke-static {v0, v4, v2}, Ling/galgaev/quran/common/UtilsTime;->getHijraDate(III)Ljava/util/Calendar;

    move-result-object v0

    .line 83
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-static {v3}, Ling/galgaev/quran/common/UtilsTime;->getMonthNameRu(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getTime(J)Ljava/lang/String;
    .locals 2

    .line 25
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 26
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
