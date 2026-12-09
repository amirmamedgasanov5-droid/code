.class Ling/galgaev/quran/WidgetConfigureActivity$2;
.super Ljava/lang/Object;
.source "WidgetConfigureActivity.java"

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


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

    .line 92
    iput-object p1, p0, Ling/galgaev/quran/WidgetConfigureActivity$2;->this$0:Ling/galgaev/quran/WidgetConfigureActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 1

    .line 94
    iget-object p1, p0, Ling/galgaev/quran/WidgetConfigureActivity$2;->this$0:Ling/galgaev/quran/WidgetConfigureActivity;

    sparse-switch p2, :sswitch_data_0

    goto :goto_0

    .line 107
    :sswitch_0
    iget p2, p1, Ling/galgaev/quran/WidgetConfigureActivity;->mAppWidgetId:I

    const-string v0, "3"

    invoke-static {p1, p2, v0}, Ling/galgaev/quran/WidgetConfigureActivity;->saveTextVerPref(Landroid/content/Context;ILjava/lang/String;)V

    goto :goto_0

    .line 99
    :sswitch_1
    iget p2, p1, Ling/galgaev/quran/WidgetConfigureActivity;->mAppWidgetId:I

    const-string v0, "1"

    invoke-static {p1, p2, v0}, Ling/galgaev/quran/WidgetConfigureActivity;->saveTextVerPref(Landroid/content/Context;ILjava/lang/String;)V

    goto :goto_0

    .line 103
    :sswitch_2
    iget p2, p1, Ling/galgaev/quran/WidgetConfigureActivity;->mAppWidgetId:I

    const-string v0, "2"

    invoke-static {p1, p2, v0}, Ling/galgaev/quran/WidgetConfigureActivity;->saveTextVerPref(Landroid/content/Context;ILjava/lang/String;)V

    goto :goto_0

    .line 115
    :sswitch_3
    iget p2, p1, Ling/galgaev/quran/WidgetConfigureActivity;->mAppWidgetId:I

    const-string v0, "5"

    invoke-static {p1, p2, v0}, Ling/galgaev/quran/WidgetConfigureActivity;->saveTextVerPref(Landroid/content/Context;ILjava/lang/String;)V

    goto :goto_0

    .line 119
    :sswitch_4
    iget p2, p1, Ling/galgaev/quran/WidgetConfigureActivity;->mAppWidgetId:I

    const-string v0, "6"

    invoke-static {p1, p2, v0}, Ling/galgaev/quran/WidgetConfigureActivity;->saveTextVerPref(Landroid/content/Context;ILjava/lang/String;)V

    goto :goto_0

    .line 111
    :sswitch_5
    iget p2, p1, Ling/galgaev/quran/WidgetConfigureActivity;->mAppWidgetId:I

    const-string v0, "4"

    invoke-static {p1, p2, v0}, Ling/galgaev/quran/WidgetConfigureActivity;->saveTextVerPref(Landroid/content/Context;ILjava/lang/String;)V

    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f09023c -> :sswitch_5
        0x7f09024c -> :sswitch_4
        0x7f09024d -> :sswitch_3
        0x7f09024f -> :sswitch_2
        0x7f090252 -> :sswitch_1
        0x7f090253 -> :sswitch_0
    .end sparse-switch
.end method
