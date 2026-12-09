.class public Ling/galgaev/quran/adapters/WidjetListFactory;
.super Ljava/lang/Object;
.source "WidjetListFactory.java"

# interfaces
.implements Landroid/widget/RemoteViewsService$RemoteViewsFactory;


# static fields
.field static final ARRAY:Ljava/lang/String; = "array"

.field static final PACKAGE:Ljava/lang/String; = "ing.galgaev.quran"


# instance fields
.field ctx:Landroid/content/Context;

.field data:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field isAzkarThreadStarted:Z

.field nextAzkarNum:I

.field textArray:[Ljava/lang/String;

.field widgetID:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 156
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->isAzkarThreadStarted:Z

    .line 35
    iput-object p1, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->ctx:Landroid/content/Context;

    const-string p1, "appWidgetId"

    .line 37
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->widgetID:I

    const-string p1, "textMassive"

    .line 39
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->textArray:[Ljava/lang/String;

    return-void
.end method

.method private setAskars(Landroid/widget/RemoteViews;)V
    .locals 8

    .line 160
    new-instance v0, Ling/galgaev/quran/common/PrefStarsCommon;

    iget-object v1, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->ctx:Landroid/content/Context;

    const-string v2, "pref_Krepost"

    invoke-direct {v0, v1, v2}, Ling/galgaev/quran/common/PrefStarsCommon;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 162
    invoke-virtual {v0}, Ling/galgaev/quran/common/PrefStarsCommon;->getStarsPagesNums()[I

    move-result-object v0

    const v1, 0x7f090048

    if-nez v0, :cond_0

    const-string v0, "<font face=\"sans\" color=\"red\"><big><b>\u041d\u0435\u0442 \u0417\u0430\u043a\u043b\u0430\u0434\u043e\u043a!</b></big></font> <br/> <font color=\"green\">\u0421\u043e\u0437\u0434\u0430\u0439\u0442\u0435 \u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0438</font>"

    .line 165
    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    .line 166
    invoke-virtual {p1, v1, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    return-void

    .line 172
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0423\u0441\u0442\u0430\u043d\u0430\u0432\u043b\u0438\u0432\u0430\u0435\u043c \u0410\u0437\u043a\u0430\u0440 \u043d\u043e\u043c\u0435\u0440 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->nextAzkarNum:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "myLogs"

    invoke-static {v3, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    iget v2, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->nextAzkarNum:I

    aget v2, v0, v2

    .line 178
    iget-boolean v3, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->isAzkarThreadStarted:Z

    if-nez v3, :cond_1

    .line 179
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Ling/galgaev/quran/adapters/WidjetListFactory$1;

    invoke-direct {v4, p0, v0}, Ling/galgaev/quran/adapters/WidjetListFactory$1;-><init>(Ling/galgaev/quran/adapters/WidjetListFactory;[I)V

    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 198
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 202
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f0337ae

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 205
    iget-object v3, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    aget-object v0, v0, v2

    const-string v4, "array"

    const-string v5, "ing.galgaev.quran"

    invoke-virtual {v3, v0, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 207
    iget-object v3, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 209
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    .line 210
    :goto_0
    array-length v5, v0

    if-ge v4, v5, :cond_2

    .line 211
    aget-object v5, v0, v4

    const-string v6, ""

    const-string v7, "\u25e2"

    invoke-virtual {v5, v7, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "\u25b2"

    invoke-virtual {v5, v7, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "<br/><br/>"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 215
    :cond_2
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    .line 217
    invoke-virtual {p1, v1, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 220
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v3, "WID_TYPE"

    const-string v4, "4"

    .line 223
    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "page"

    .line 224
    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 227
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 228
    invoke-virtual {v2, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 230
    invoke-virtual {p1, v1, v2}, Landroid/widget/RemoteViews;->setOnClickFillInIntent(ILandroid/content/Intent;)V

    return-void
.end method

.method private setTextInRow(Landroid/widget/RemoteViews;ILjava/lang/String;)V
    .locals 0

    if-nez p3, :cond_0

    .line 122
    iget-object p1, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->ctx:Landroid/content/Context;

    const p2, 0x7f1000b9

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p2, "1"

    .line 124
    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 127
    iget-object p2, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->ctx:Landroid/content/Context;

    const/4 p3, 0x0

    invoke-static {p2, p1, p3}, Ling/galgaev/quran/adapters/WidjetData;->setQuran(Landroid/content/Context;Landroid/widget/RemoteViews;Z)[I

    goto :goto_0

    :cond_1
    const-string p2, "2"

    .line 129
    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 131
    iget-object p2, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->ctx:Landroid/content/Context;

    const/4 p3, 0x1

    invoke-static {p2, p1, p3}, Ling/galgaev/quran/adapters/WidjetData;->setQuran(Landroid/content/Context;Landroid/widget/RemoteViews;Z)[I

    goto :goto_0

    :cond_2
    const-string p2, "3"

    .line 133
    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 136
    iget-object p2, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->ctx:Landroid/content/Context;

    invoke-static {p2, p1}, Ling/galgaev/quran/adapters/WidjetData;->setUlyama(Landroid/content/Context;Landroid/widget/RemoteViews;)V

    goto :goto_0

    :cond_3
    const-string p2, "4"

    .line 137
    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 140
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/WidjetListFactory;->setAskars(Landroid/widget/RemoteViews;)V

    goto :goto_0

    :cond_4
    const-string p2, "5"

    .line 141
    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 143
    iget-object p2, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->ctx:Landroid/content/Context;

    invoke-static {p2, p1}, Ling/galgaev/quran/adapters/WidjetData;->setNames(Landroid/content/Context;Landroid/widget/RemoteViews;)I

    goto :goto_0

    :cond_5
    const-string p2, "6"

    .line 144
    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 146
    invoke-static {p1}, Ling/galgaev/quran/adapters/WidjetData;->setHijra(Landroid/widget/RemoteViews;)V

    :cond_6
    :goto_0
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getLoadingView()Landroid/widget/RemoteViews;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getViewAt(I)Landroid/widget/RemoteViews;
    .locals 3

    .line 67
    new-instance v0, Landroid/widget/RemoteViews;

    iget-object v1, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f0c00e5

    invoke-direct {v0, v1, v2}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 72
    iget-object v1, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->textArray:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-direct {p0, v0, p1, v1}, Ling/galgaev/quran/adapters/WidjetListFactory;->setTextInRow(Landroid/widget/RemoteViews;ILjava/lang/String;)V

    return-object v0
.end method

.method public getViewTypeCount()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public hasStableIds()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public onCreate()V
    .locals 1

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/adapters/WidjetListFactory;->data:Ljava/util/ArrayList;

    return-void
.end method

.method public onDataSetChanged()V
    .locals 0

    return-void
.end method

.method public onDestroy()V
    .locals 0

    return-void
.end method
