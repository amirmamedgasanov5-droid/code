.class public Ling/galgaev/quran/ScreenReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ScreenReceiver.java"


# static fields
.field public static SCREEN_REMINDER_TURN_ON_PREF_KEY:Ljava/lang/String; = "screen_reminder_ON_OFF"

.field public static SCREEN_REMINDER_TURN_ON_PREF_VALUE:Z = false


# instance fields
.field private screenOff:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 23
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "myLogs"

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 24
    iput-boolean v2, p0, Ling/galgaev/quran/ScreenReceiver;->screenOff:Z

    const-string p1, "\u042d\u043a\u0440\u0430\u043d \u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d"

    .line 25
    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 26
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v0, "android.intent.action.SCREEN_ON"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 p2, 0x0

    .line 27
    iput-boolean p2, p0, Ling/galgaev/quran/ScreenReceiver;->screenOff:Z

    const-string v0, "\u042d\u043a\u0440\u0430\u043d \u0412\u043a\u043b\u044e\u0447\u0435\u043d"

    .line 28
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 33
    sget-object v1, Ling/galgaev/quran/ScreenReceiver;->SCREEN_REMINDER_TURN_ON_PREF_KEY:Ljava/lang/String;

    sget-boolean v3, Ling/galgaev/quran/ScreenReceiver;->SCREEN_REMINDER_TURN_ON_PREF_VALUE:Z

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 37
    invoke-static {p1}, Ling/galgaev/quran/Notif/NotifContentHelper;->getRandomQuranNums(Landroid/content/Context;)[I

    move-result-object v0

    .line 38
    aget p2, v0, p2

    aget v0, v0, v2

    invoke-virtual {p0, p1, p2, v0}, Ling/galgaev/quran/ScreenReceiver;->showOther(Landroid/content/Context;II)V

    :cond_1
    :goto_0
    return-void
.end method

.method public showOther(Landroid/content/Context;II)V
    .locals 2

    .line 59
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 60
    const-class v1, Ling/galgaev/quran/activity/ShowOther;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const v1, 0x10008000

    .line 61
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const-string v1, "nomerSuri"

    .line 62
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p2, "nomerAya"

    .line 63
    invoke-virtual {v0, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 64
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
