.class public Ling/galgaev/quran/WidgetConfigureActivity;
.super Landroid/app/Activity;
.source "WidgetConfigureActivity.java"


# static fields
.field public static final PREFS_NAME:Ljava/lang/String; = "ing.galgaev.quran.Widget"

.field public static final PREF_BACKGROUND_KEY:Ljava/lang/String; = "back_widget_"

.field public static final PREF_TEXT_KEY:Ljava/lang/String; = "text_widget_"


# instance fields
.field addWidgetClick:Landroid/view/View$OnClickListener;

.field mAppWidgetId:I

.field radioGroupListner:Landroid/widget/RadioGroup$OnCheckedChangeListener;

.field rb:Landroid/widget/RadioGroup;

.field spinBack:Landroid/widget/Spinner;

.field spinBackClick:Landroid/widget/AdapterView$OnItemSelectedListener;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Ling/galgaev/quran/WidgetConfigureActivity;->mAppWidgetId:I

    .line 71
    new-instance v0, Ling/galgaev/quran/WidgetConfigureActivity$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/WidgetConfigureActivity$1;-><init>(Ling/galgaev/quran/WidgetConfigureActivity;)V

    iput-object v0, p0, Ling/galgaev/quran/WidgetConfigureActivity;->addWidgetClick:Landroid/view/View$OnClickListener;

    .line 92
    new-instance v0, Ling/galgaev/quran/WidgetConfigureActivity$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/WidgetConfigureActivity$2;-><init>(Ling/galgaev/quran/WidgetConfigureActivity;)V

    iput-object v0, p0, Ling/galgaev/quran/WidgetConfigureActivity;->radioGroupListner:Landroid/widget/RadioGroup$OnCheckedChangeListener;

    .line 141
    new-instance v0, Ling/galgaev/quran/WidgetConfigureActivity$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/WidgetConfigureActivity$3;-><init>(Ling/galgaev/quran/WidgetConfigureActivity;)V

    iput-object v0, p0, Ling/galgaev/quran/WidgetConfigureActivity;->spinBackClick:Landroid/widget/AdapterView$OnItemSelectedListener;

    return-void
.end method

.method static deleteTitlePref(Landroid/content/Context;I)V
    .locals 2

    const-string v0, "ing.galgaev.quran.Widget"

    const/4 v1, 0x0

    .line 166
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "text_widget_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "back_widget_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 169
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static getPrefsInString(Landroid/content/Context;I)[Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    const-string v1, "ing.galgaev.quran.Widget"

    .line 180
    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 183
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "text_widget_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 184
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "back_widget_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "1"

    const-string v3, ""

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x3

    if-nez v1, :cond_0

    new-array v2, v6, [Ljava/lang/String;

    aput-object p1, v2, v0

    aput-object p0, v2, v5

    aput-object v3, v2, v4

    goto :goto_0

    .line 193
    :cond_0
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    new-array v2, v6, [Ljava/lang/String;

    aput-object p1, v2, v0

    aput-object p0, v2, v5

    aput-object v3, v2, v4

    goto :goto_0

    :cond_1
    const-string p1, "2"

    .line 197
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    new-array v2, v6, [Ljava/lang/String;

    aput-object p1, v2, v0

    aput-object p0, v2, v5

    aput-object v3, v2, v4

    goto :goto_0

    :cond_2
    const-string p1, "3"

    .line 202
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    new-array v2, v6, [Ljava/lang/String;

    aput-object p1, v2, v0

    aput-object p0, v2, v5

    aput-object v3, v2, v4

    goto :goto_0

    :cond_3
    const-string p1, "4"

    .line 205
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    new-array v2, v6, [Ljava/lang/String;

    aput-object p1, v2, v0

    aput-object p0, v2, v5

    aput-object v3, v2, v4

    goto :goto_0

    :cond_4
    const-string p1, "5"

    .line 208
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    new-array v2, v6, [Ljava/lang/String;

    aput-object p1, v2, v0

    aput-object p0, v2, v5

    aput-object v3, v2, v4

    goto :goto_0

    :cond_5
    const-string p1, "6"

    .line 211
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    new-array v2, v6, [Ljava/lang/String;

    aput-object p1, v2, v0

    aput-object p0, v2, v5

    aput-object v3, v2, v4

    :cond_6
    :goto_0
    return-object v2
.end method

.method static saveTextVerPref(Landroid/content/Context;ILjava/lang/String;)V
    .locals 2

    const-string v0, "ing.galgaev.quran.Widget"

    const/4 v1, 0x0

    .line 160
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "text_widget_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 162
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 35
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 38
    invoke-virtual {p0, p1}, Ling/galgaev/quran/WidgetConfigureActivity;->setResult(I)V

    const v0, 0x7f0c00e4

    .line 41
    invoke-virtual {p0, v0}, Ling/galgaev/quran/WidgetConfigureActivity;->setContentView(I)V

    const v0, 0x7f09003d

    .line 43
    invoke-virtual {p0, v0}, Ling/galgaev/quran/WidgetConfigureActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/WidgetConfigureActivity;->addWidgetClick:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09025c

    .line 46
    invoke-virtual {p0, v0}, Ling/galgaev/quran/WidgetConfigureActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    iput-object v0, p0, Ling/galgaev/quran/WidgetConfigureActivity;->rb:Landroid/widget/RadioGroup;

    .line 47
    iget-object v0, p0, Ling/galgaev/quran/WidgetConfigureActivity;->rb:Landroid/widget/RadioGroup;

    iget-object v1, p0, Ling/galgaev/quran/WidgetConfigureActivity;->radioGroupListner:Landroid/widget/RadioGroup$OnCheckedChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    const v0, 0x7f0902d9

    .line 50
    invoke-virtual {p0, v0}, Ling/galgaev/quran/WidgetConfigureActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ling/galgaev/quran/WidgetConfigureActivity;->spinBack:Landroid/widget/Spinner;

    .line 51
    iget-object v0, p0, Ling/galgaev/quran/WidgetConfigureActivity;->spinBack:Landroid/widget/Spinner;

    iget-object v1, p0, Ling/galgaev/quran/WidgetConfigureActivity;->spinBackClick:Landroid/widget/AdapterView$OnItemSelectedListener;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 54
    invoke-virtual {p0}, Ling/galgaev/quran/WidgetConfigureActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 55
    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "appWidgetId"

    .line 57
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/WidgetConfigureActivity;->mAppWidgetId:I

    .line 62
    :cond_0
    iget p1, p0, Ling/galgaev/quran/WidgetConfigureActivity;->mAppWidgetId:I

    if-nez p1, :cond_1

    .line 63
    invoke-virtual {p0}, Ling/galgaev/quran/WidgetConfigureActivity;->finish()V

    :cond_1
    return-void
.end method
