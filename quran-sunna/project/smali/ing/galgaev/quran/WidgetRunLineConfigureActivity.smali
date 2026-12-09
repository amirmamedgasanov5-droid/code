.class public Ling/galgaev/quran/WidgetRunLineConfigureActivity;
.super Landroid/app/Activity;
.source "WidgetRunLineConfigureActivity.java"


# static fields
.field public static final PREFS_NAME:Ljava/lang/String; = "ing.galgaev.quran.WidgetRunLine"

.field public static final PREF_PREFIX_KEY:Ljava/lang/String; = "appwidget_"


# instance fields
.field mAppWidgetId:I

.field mOnClickListener:Landroid/view/View$OnClickListener;

.field radioGroupListner:Landroid/widget/RadioGroup$OnCheckedChangeListener;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 85
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput v0, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->mAppWidgetId:I

    .line 21
    new-instance v0, Ling/galgaev/quran/WidgetRunLineConfigureActivity$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/WidgetRunLineConfigureActivity$1;-><init>(Ling/galgaev/quran/WidgetRunLineConfigureActivity;)V

    iput-object v0, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->mOnClickListener:Landroid/view/View$OnClickListener;

    .line 39
    new-instance v0, Ling/galgaev/quran/WidgetRunLineConfigureActivity$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/WidgetRunLineConfigureActivity$2;-><init>(Ling/galgaev/quran/WidgetRunLineConfigureActivity;)V

    iput-object v0, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->radioGroupListner:Landroid/widget/RadioGroup$OnCheckedChangeListener;

    return-void
.end method

.method static deleteTitlePref(Landroid/content/Context;I)V
    .locals 2

    const-string v0, "ing.galgaev.quran.WidgetRunLine"

    const/4 v1, 0x0

    .line 96
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "appwidget_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 98
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static saveTitlePref(Landroid/content/Context;ILjava/lang/String;)V
    .locals 2

    const-string v0, "ing.galgaev.quran.WidgetRunLine"

    const/4 v1, 0x0

    .line 90
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "appwidget_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 92
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 105
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 109
    invoke-virtual {p0, p1}, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->setResult(I)V

    const v0, 0x7f0c00e7

    .line 111
    invoke-virtual {p0, v0}, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->setContentView(I)V

    const v0, 0x7f09003d

    .line 114
    invoke-virtual {p0, v0}, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09025c

    .line 117
    invoke-virtual {p0, v0}, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    .line 119
    iget-object v1, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->radioGroupListner:Landroid/widget/RadioGroup$OnCheckedChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 123
    invoke-virtual {p0}, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 124
    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "appWidgetId"

    .line 126
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->mAppWidgetId:I

    .line 131
    :cond_0
    iget p1, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->mAppWidgetId:I

    if-nez p1, :cond_1

    .line 132
    invoke-virtual {p0}, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->finish()V

    :cond_1
    return-void
.end method
