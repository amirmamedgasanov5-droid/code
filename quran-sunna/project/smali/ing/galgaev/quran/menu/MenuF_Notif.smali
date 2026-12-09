.class public Ling/galgaev/quran/menu/MenuF_Notif;
.super Landroid/preference/PreferenceFragment;
.source "MenuF_Notif.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroid/preference/PreferenceFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 12
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f130006

    .line 13
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_Notif;->addPreferencesFromResource(I)V

    return-void
.end method
