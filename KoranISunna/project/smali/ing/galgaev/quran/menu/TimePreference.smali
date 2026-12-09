.class public Ling/galgaev/quran/menu/TimePreference;
.super Landroid/preference/DialogPreference;
.source "TimePreference.java"


# instance fields
.field private lastHour:I

.field private lastMinute:I

.field private picker:Landroid/widget/TimePicker;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Landroid/preference/DialogPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 12
    iput p1, p0, Ling/galgaev/quran/menu/TimePreference;->lastHour:I

    .line 13
    iput p1, p0, Ling/galgaev/quran/menu/TimePreference;->lastMinute:I

    const/4 p1, 0x0

    .line 14
    iput-object p1, p0, Ling/galgaev/quran/menu/TimePreference;->picker:Landroid/widget/TimePicker;

    const-string p1, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    .line 31
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/TimePreference;->setPositiveButtonText(Ljava/lang/CharSequence;)V

    const-string p1, "\u041e\u0442\u043c\u0435\u043d\u0438\u0442\u044c"

    .line 32
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/TimePreference;->setNegativeButtonText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static getHour(Ljava/lang/String;)I
    .locals 1

    const-string v0, ":"

    .line 17
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 19
    aget-object p0, p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getMinute(Ljava/lang/String;)I
    .locals 1

    const-string v0, ":"

    .line 23
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    .line 25
    aget-object p0, p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method


# virtual methods
.method protected onBindDialogView(Landroid/view/View;)V
    .locals 1

    .line 44
    invoke-super {p0, p1}, Landroid/preference/DialogPreference;->onBindDialogView(Landroid/view/View;)V

    .line 47
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p1, v0, :cond_0

    .line 48
    iget-object p1, p0, Ling/galgaev/quran/menu/TimePreference;->picker:Landroid/widget/TimePicker;

    iget v0, p0, Ling/galgaev/quran/menu/TimePreference;->lastHour:I

    invoke-virtual {p1, v0}, Landroid/widget/TimePicker;->setHour(I)V

    .line 49
    iget-object p1, p0, Ling/galgaev/quran/menu/TimePreference;->picker:Landroid/widget/TimePicker;

    iget v0, p0, Ling/galgaev/quran/menu/TimePreference;->lastMinute:I

    invoke-virtual {p1, v0}, Landroid/widget/TimePicker;->setMinute(I)V

    goto :goto_0

    .line 51
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/menu/TimePreference;->picker:Landroid/widget/TimePicker;

    iget v0, p0, Ling/galgaev/quran/menu/TimePreference;->lastHour:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TimePicker;->setCurrentHour(Ljava/lang/Integer;)V

    .line 52
    iget-object p1, p0, Ling/galgaev/quran/menu/TimePreference;->picker:Landroid/widget/TimePicker;

    iget v0, p0, Ling/galgaev/quran/menu/TimePreference;->lastMinute:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TimePicker;->setCurrentMinute(Ljava/lang/Integer;)V

    :goto_0
    return-void
.end method

.method protected onCreateDialogView()Landroid/view/View;
    .locals 2

    .line 37
    new-instance v0, Landroid/widget/TimePicker;

    invoke-virtual {p0}, Ling/galgaev/quran/menu/TimePreference;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TimePicker;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/menu/TimePreference;->picker:Landroid/widget/TimePicker;

    .line 38
    iget-object v0, p0, Ling/galgaev/quran/menu/TimePreference;->picker:Landroid/widget/TimePicker;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TimePicker;->setIs24HourView(Ljava/lang/Boolean;)V

    .line 39
    iget-object v0, p0, Ling/galgaev/quran/menu/TimePreference;->picker:Landroid/widget/TimePicker;

    return-object v0
.end method

.method protected onDialogClosed(Z)V
    .locals 1

    .line 58
    invoke-super {p0, p1}, Landroid/preference/DialogPreference;->onDialogClosed(Z)V

    if-eqz p1, :cond_1

    .line 62
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p1, v0, :cond_0

    .line 63
    iget-object p1, p0, Ling/galgaev/quran/menu/TimePreference;->picker:Landroid/widget/TimePicker;

    invoke-virtual {p1}, Landroid/widget/TimePicker;->getHour()I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/menu/TimePreference;->lastHour:I

    .line 64
    iget-object p1, p0, Ling/galgaev/quran/menu/TimePreference;->picker:Landroid/widget/TimePicker;

    invoke-virtual {p1}, Landroid/widget/TimePicker;->getMinute()I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/menu/TimePreference;->lastMinute:I

    goto :goto_0

    .line 66
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/menu/TimePreference;->picker:Landroid/widget/TimePicker;

    invoke-virtual {p1}, Landroid/widget/TimePicker;->getCurrentHour()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/menu/TimePreference;->lastHour:I

    .line 67
    iget-object p1, p0, Ling/galgaev/quran/menu/TimePreference;->picker:Landroid/widget/TimePicker;

    invoke-virtual {p1}, Landroid/widget/TimePicker;->getCurrentMinute()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/menu/TimePreference;->lastMinute:I

    .line 71
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, p0, Ling/galgaev/quran/menu/TimePreference;->lastHour:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/menu/TimePreference;->lastMinute:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 73
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/TimePreference;->callChangeListener(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 74
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/TimePreference;->persistString(Ljava/lang/String;)Z

    :cond_1
    return-void
.end method

.method protected onGetDefaultValue(Landroid/content/res/TypedArray;I)Ljava/lang/Object;
    .locals 0

    .line 81
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected onSetInitialValue(ZLjava/lang/Object;)V
    .locals 0

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    const-string p1, "00:00"

    .line 90
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/TimePreference;->getPersistedString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 92
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/TimePreference;->getPersistedString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 95
    :cond_1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 98
    :goto_0
    invoke-static {p1}, Ling/galgaev/quran/menu/TimePreference;->getHour(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/menu/TimePreference;->lastHour:I

    .line 99
    invoke-static {p1}, Ling/galgaev/quran/menu/TimePreference;->getMinute(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/menu/TimePreference;->lastMinute:I

    return-void
.end method
