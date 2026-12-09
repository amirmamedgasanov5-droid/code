.class public Ling/galgaev/quran/service/WidgetList_Service;
.super Landroid/widget/RemoteViewsService;
.source "WidgetList_Service.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Landroid/widget/RemoteViewsService;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetViewFactory(Landroid/content/Intent;)Landroid/widget/RemoteViewsService$RemoteViewsFactory;
    .locals 2

    .line 21
    new-instance v0, Ling/galgaev/quran/adapters/WidjetListFactory;

    invoke-virtual {p0}, Ling/galgaev/quran/service/WidgetList_Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ling/galgaev/quran/adapters/WidjetListFactory;-><init>(Landroid/content/Context;Landroid/content/Intent;)V

    return-object v0
.end method
