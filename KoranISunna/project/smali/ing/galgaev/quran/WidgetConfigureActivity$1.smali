.class Ling/galgaev/quran/WidgetConfigureActivity$1;
.super Ljava/lang/Object;
.source "WidgetConfigureActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/WidgetConfigureActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/WidgetConfigureActivity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/WidgetConfigureActivity;)V
    .locals 0

    .line 71
    iput-object p1, p0, Ling/galgaev/quran/WidgetConfigureActivity$1;->this$0:Ling/galgaev/quran/WidgetConfigureActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 73
    iget-object p1, p0, Ling/galgaev/quran/WidgetConfigureActivity$1;->this$0:Ling/galgaev/quran/WidgetConfigureActivity;

    .line 81
    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    .line 82
    iget-object v1, p0, Ling/galgaev/quran/WidgetConfigureActivity$1;->this$0:Ling/galgaev/quran/WidgetConfigureActivity;

    iget v1, v1, Ling/galgaev/quran/WidgetConfigureActivity;->mAppWidgetId:I

    invoke-static {p1, v0, v1}, Ling/galgaev/quran/Widget;->updateAppWidget(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)V

    .line 85
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 86
    iget-object v0, p0, Ling/galgaev/quran/WidgetConfigureActivity$1;->this$0:Ling/galgaev/quran/WidgetConfigureActivity;

    iget v0, v0, Ling/galgaev/quran/WidgetConfigureActivity;->mAppWidgetId:I

    const-string v1, "appWidgetId"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 87
    iget-object v0, p0, Ling/galgaev/quran/WidgetConfigureActivity$1;->this$0:Ling/galgaev/quran/WidgetConfigureActivity;

    const/4 v1, -0x1

    invoke-virtual {v0, v1, p1}, Ling/galgaev/quran/WidgetConfigureActivity;->setResult(ILandroid/content/Intent;)V

    .line 88
    iget-object p1, p0, Ling/galgaev/quran/WidgetConfigureActivity$1;->this$0:Ling/galgaev/quran/WidgetConfigureActivity;

    invoke-virtual {p1}, Ling/galgaev/quran/WidgetConfigureActivity;->finish()V

    return-void
.end method
