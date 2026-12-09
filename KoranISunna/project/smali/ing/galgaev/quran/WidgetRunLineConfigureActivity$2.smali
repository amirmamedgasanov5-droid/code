.class Ling/galgaev/quran/WidgetRunLineConfigureActivity$2;
.super Ljava/lang/Object;
.source "WidgetRunLineConfigureActivity.java"

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/WidgetRunLineConfigureActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/WidgetRunLineConfigureActivity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/WidgetRunLineConfigureActivity;)V
    .locals 0

    .line 39
    iput-object p1, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity$2;->this$0:Ling/galgaev/quran/WidgetRunLineConfigureActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 1

    .line 41
    iget-object p1, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity$2;->this$0:Ling/galgaev/quran/WidgetRunLineConfigureActivity;

    packed-switch p2, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 54
    :pswitch_1
    iget p2, p1, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->mAppWidgetId:I

    const-string v0, "3"

    invoke-static {p1, p2, v0}, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->saveTitlePref(Landroid/content/Context;ILjava/lang/String;)V

    goto :goto_0

    .line 46
    :pswitch_2
    iget p2, p1, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->mAppWidgetId:I

    const-string v0, "1"

    invoke-static {p1, p2, v0}, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->saveTitlePref(Landroid/content/Context;ILjava/lang/String;)V

    goto :goto_0

    .line 58
    :pswitch_3
    iget p2, p1, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->mAppWidgetId:I

    const-string v0, "5"

    invoke-static {p1, p2, v0}, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->saveTitlePref(Landroid/content/Context;ILjava/lang/String;)V

    goto :goto_0

    .line 62
    :pswitch_4
    iget p2, p1, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->mAppWidgetId:I

    const-string v0, "6"

    invoke-static {p1, p2, v0}, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->saveTitlePref(Landroid/content/Context;ILjava/lang/String;)V

    goto :goto_0

    .line 50
    :pswitch_5
    iget p2, p1, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->mAppWidgetId:I

    const-string v0, "2"

    invoke-static {p1, p2, v0}, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->saveTitlePref(Landroid/content/Context;ILjava/lang/String;)V

    .line 71
    :goto_0
    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object p2

    .line 72
    iget-object v0, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity$2;->this$0:Ling/galgaev/quran/WidgetRunLineConfigureActivity;

    iget v0, v0, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->mAppWidgetId:I

    invoke-static {p1, p2, v0}, Ling/galgaev/quran/WidgetRunLine;->updateAppWidget(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)V

    .line 75
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 76
    iget-object p2, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity$2;->this$0:Ling/galgaev/quran/WidgetRunLineConfigureActivity;

    iget p2, p2, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->mAppWidgetId:I

    const-string v0, "appWidgetId"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 77
    iget-object p2, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity$2;->this$0:Ling/galgaev/quran/WidgetRunLineConfigureActivity;

    const/4 v0, -0x1

    invoke-virtual {p2, v0, p1}, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->setResult(ILandroid/content/Intent;)V

    .line 78
    iget-object p1, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity$2;->this$0:Ling/galgaev/quran/WidgetRunLineConfigureActivity;

    invoke-virtual {p1}, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->finish()V

    return-void

    :pswitch_data_0
    .packed-switch 0x7f09024b
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
