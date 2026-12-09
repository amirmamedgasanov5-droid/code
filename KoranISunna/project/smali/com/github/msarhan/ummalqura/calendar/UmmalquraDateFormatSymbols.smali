.class Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;
.super Ljava/lang/Object;
.source "UmmalquraDateFormatSymbols.java"


# instance fields
.field locale:Ljava/util/Locale;

.field months:[Ljava/lang/String;

.field shortMonths:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 41
    iput-object v0, p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;->locale:Ljava/util/Locale;

    .line 49
    iput-object v0, p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;->months:[Ljava/lang/String;

    .line 57
    iput-object v0, p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;->shortMonths:[Ljava/lang/String;

    .line 60
    sget-object v0, Ljava/util/Locale$Category;->FORMAT:Ljava/util/Locale$Category;

    invoke-static {v0}, Ljava/util/Locale;->getDefault(Ljava/util/Locale$Category;)Ljava/util/Locale;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;->initializeData(Ljava/util/Locale;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Locale;)V
    .locals 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 41
    iput-object v0, p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;->locale:Ljava/util/Locale;

    .line 49
    iput-object v0, p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;->months:[Ljava/lang/String;

    .line 57
    iput-object v0, p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;->shortMonths:[Ljava/lang/String;

    .line 64
    invoke-direct {p0, p1}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;->initializeData(Ljava/util/Locale;)V

    return-void
.end method

.method private initializeData(Ljava/util/Locale;)V
    .locals 2

    .line 86
    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ar"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 87
    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "en"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 88
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Supported locales are \'English\' and \'Arabic\'"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 90
    :cond_1
    :goto_0
    iput-object p1, p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;->locale:Ljava/util/Locale;

    .line 93
    iget-object p1, p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;->locale:Ljava/util/Locale;

    const-string v0, "com.github.msarhan.ummalqura.calendar.text.UmmalquraFormatData"

    .line 94
    invoke-static {v0, p1}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;Ljava/util/Locale;)Ljava/util/ResourceBundle;

    move-result-object p1

    const-string v0, "MonthNames"

    .line 97
    invoke-virtual {p1, v0}, Ljava/util/ResourceBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;->months:[Ljava/lang/String;

    const-string v0, "MonthAbbreviations"

    .line 98
    invoke-virtual {p1, v0}, Ljava/util/ResourceBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;->shortMonths:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMonths()[Ljava/lang/String;
    .locals 2

    .line 73
    iget-object v0, p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;->months:[Ljava/lang/String;

    array-length v1, v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public getShortMonths()[Ljava/lang/String;
    .locals 2

    .line 82
    iget-object v0, p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;->shortMonths:[Ljava/lang/String;

    array-length v1, v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method
