.class Ling/galgaev/quran/WidgetRunLineConfigureActivity$1;
.super Ljava/lang/Object;
.source "WidgetRunLineConfigureActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 21
    iput-object p1, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity$1;->this$0:Ling/galgaev/quran/WidgetRunLineConfigureActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 23
    iget-object p1, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity$1;->this$0:Ling/galgaev/quran/WidgetRunLineConfigureActivity;

    .line 29
    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    .line 30
    iget-object v1, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity$1;->this$0:Ling/galgaev/quran/WidgetRunLineConfigureActivity;

    iget v1, v1, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->mAppWidgetId:I

    invoke-static {p1, v0, v1}, Ling/galgaev/quran/WidgetRunLine;->updateAppWidget(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)V

    .line 33
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 34
    iget-object v0, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity$1;->this$0:Ling/galgaev/quran/WidgetRunLineConfigureActivity;

    iget v0, v0, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->mAppWidgetId:I

    const-string v1, "appWidgetId"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 35
    iget-object v0, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity$1;->this$0:Ling/galgaev/quran/WidgetRunLineConfigureActivity;

    const/4 v1, -0x1

    invoke-virtual {v0, v1, p1}, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->setResult(ILandroid/content/Intent;)V

    .line 36
    iget-object p1, p0, Ling/galgaev/quran/WidgetRunLineConfigureActivity$1;->this$0:Ling/galgaev/quran/WidgetRunLineConfigureActivity;

    invoke-virtual {p1}, Ling/galgaev/quran/WidgetRunLineConfigureActivity;->finish()V

    return-void
.end method
