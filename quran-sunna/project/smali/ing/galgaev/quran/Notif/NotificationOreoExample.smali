.class public Ling/galgaev/quran/Notif/NotificationOreoExample;
.super Landroid/content/ContextWrapper;
.source "NotificationOreoExample.java"


# static fields
.field public static final PRIMARY_CHANNEL:Ljava/lang/String; = "default"

.field public static final SECONDARY_CHANNEL:Ljava/lang/String; = "second"


# instance fields
.field private manager:Landroid/app/NotificationManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 29
    invoke-direct {p0, p1}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    .line 30
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p1, v0, :cond_0

    .line 32
    new-instance p1, Landroid/app/NotificationChannel;

    const v0, 0x7f10017f

    .line 33
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Notif/NotificationOreoExample;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    const-string v2, "default"

    invoke-direct {p1, v2, v0, v1}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const v0, -0xff0100

    .line 34
    invoke-virtual {p1, v0}, Landroid/app/NotificationChannel;->setLightColor(I)V

    const/4 v0, 0x1

    .line 35
    invoke-virtual {p1, v0}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 36
    invoke-direct {p0}, Ling/galgaev/quran/Notif/NotificationOreoExample;->getManager()Landroid/app/NotificationManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 38
    new-instance p1, Landroid/app/NotificationChannel;

    const v0, 0x7f10017e

    .line 39
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Notif/NotificationOreoExample;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    const-string v2, "second"

    invoke-direct {p1, v2, v0, v1}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const v0, -0xffff01

    .line 40
    invoke-virtual {p1, v0}, Landroid/app/NotificationChannel;->setLightColor(I)V

    const/4 v0, 0x0

    .line 41
    invoke-virtual {p1, v0}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 42
    invoke-direct {p0}, Ling/galgaev/quran/Notif/NotificationOreoExample;->getManager()Landroid/app/NotificationManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_0
    return-void
.end method

.method private getManager()Landroid/app/NotificationManager;
    .locals 1

    .line 111
    iget-object v0, p0, Ling/galgaev/quran/Notif/NotificationOreoExample;->manager:Landroid/app/NotificationManager;

    if-nez v0, :cond_0

    const-string v0, "notification"

    .line 112
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Notif/NotificationOreoExample;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Ling/galgaev/quran/Notif/NotificationOreoExample;->manager:Landroid/app/NotificationManager;

    .line 114
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Notif/NotificationOreoExample;->manager:Landroid/app/NotificationManager;

    return-object v0
.end method

.method private getSmallIcon()I
    .locals 1

    const v0, 0x7f0801f9

    return v0
.end method


# virtual methods
.method public getNotificationBonus(Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification$Builder;
    .locals 3

    .line 78
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-virtual {p0}, Ling/galgaev/quran/Notif/NotificationOreoExample;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "second"

    invoke-direct {v0, v1, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 79
    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 80
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 81
    invoke-direct {p0}, Ling/galgaev/quran/Notif/NotificationOreoExample;->getSmallIcon()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 p2, 0x1

    .line 82
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    return-object p1
.end method

.method public getNotificationQuran(Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification$Builder;
    .locals 3

    .line 62
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-virtual {p0}, Ling/galgaev/quran/Notif/NotificationOreoExample;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "default"

    invoke-direct {v0, v1, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 63
    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 64
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 65
    invoke-direct {p0}, Ling/galgaev/quran/Notif/NotificationOreoExample;->getSmallIcon()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 p2, 0x1

    .line 66
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    return-object p1
.end method

.method public notify(ILandroid/app/Notification$Builder;)V
    .locals 1

    .line 92
    invoke-direct {p0}, Ling/galgaev/quran/Notif/NotificationOreoExample;->getManager()Landroid/app/NotificationManager;

    move-result-object v0

    invoke-virtual {p2}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method
