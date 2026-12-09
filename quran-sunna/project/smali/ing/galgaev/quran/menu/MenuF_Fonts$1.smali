.class Ling/galgaev/quran/menu/MenuF_Fonts$1;
.super Ljava/lang/Object;
.source "MenuF_Fonts.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/menu/MenuF_Fonts;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/menu/MenuF_Fonts;


# direct methods
.method constructor <init>(Ling/galgaev/quran/menu/MenuF_Fonts;)V
    .locals 0

    .line 136
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Fonts$1;->this$0:Ling/galgaev/quran/menu/MenuF_Fonts;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 3

    .line 144
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Fonts$1;->this$0:Ling/galgaev/quran/menu/MenuF_Fonts;

    invoke-virtual {p1}, Ling/galgaev/quran/menu/MenuF_Fonts;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 145
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 146
    sget-object v0, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    const-string v1, "ChooseFont_Arab"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v0, "sizeFont_arab"

    const/16 v1, 0x17

    .line 147
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v0, "sizeInterval_arab"

    const/16 v1, 0xf

    .line 148
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v0, "ArabReshapeChb"

    const/4 v1, 0x0

    .line 150
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v0, ""

    const-string v1, "ChooseFont_Perevod"

    .line 152
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v1, "sizeFont_Perevod"

    const/16 v2, 0x10

    .line 153
    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/16 v1, 0xa

    const-string v2, "sizeInterval_Perevod"

    .line 154
    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "ChooseFont_Tafsir"

    .line 156
    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v0, "sizeFont_Tafsir"

    const/16 v2, 0x11

    .line 157
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v0, "sizeInterval_Tafsir"

    .line 158
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 161
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 165
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Fonts$1;->this$0:Ling/galgaev/quran/menu/MenuF_Fonts;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ling/galgaev/quran/menu/MenuF_Fonts;->setPreferenceScreen(Landroid/preference/PreferenceScreen;)V

    .line 166
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Fonts$1;->this$0:Ling/galgaev/quran/menu/MenuF_Fonts;

    const v0, 0x7f130002

    invoke-virtual {p1, v0}, Ling/galgaev/quran/menu/MenuF_Fonts;->addPreferencesFromResource(I)V

    const-string p1, "myLogs"

    const-string v0, "\u041d\u0430\u0436\u0430\u043b\u0438 \u043d\u0430  "

    .line 167
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
