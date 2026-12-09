.class Ling/galgaev/quran/menu/MenuF_Audio$2;
.super Ljava/lang/Object;
.source "MenuF_Audio.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/menu/MenuF_Audio;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/menu/MenuF_Audio;


# direct methods
.method constructor <init>(Ling/galgaev/quran/menu/MenuF_Audio;)V
    .locals 0

    .line 137
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio$2;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 3

    .line 140
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio$2;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    invoke-virtual {p1}, Ling/galgaev/quran/menu/MenuF_Audio;->getActivity()Landroid/app/Activity;

    move-result-object p1

    const-string v0, "pref_Quran_Zubri"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 141
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "PWR_Player_ON"

    const/4 v2, 0x1

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    xor-int/2addr p1, v2

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v2
.end method
