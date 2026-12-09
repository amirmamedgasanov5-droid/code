.class Ling/galgaev/quran/menu/MenuF_Theme$5;
.super Ljava/lang/Object;
.source "MenuF_Theme.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/menu/MenuF_Theme;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/menu/MenuF_Theme;


# direct methods
.method constructor <init>(Ling/galgaev/quran/menu/MenuF_Theme;)V
    .locals 0

    .line 117
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$5;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    .line 121
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$5;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuF_Theme;->listQuranMode:Landroid/preference/ListPreference;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/preference/ListPreference;->findIndexOfValue(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    .line 124
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$5;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    const-string p2, "ing.galgaev.quran_preferences"

    invoke-static {p1, p2}, Ling/galgaev/quran/menu/MenuF_Theme;->access$100(Ling/galgaev/quran/menu/MenuF_Theme;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    if-ne p1, p2, :cond_1

    .line 126
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$5;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    const-string p2, "pref_Quran_Zubri"

    invoke-static {p1, p2}, Ling/galgaev/quran/menu/MenuF_Theme;->access$100(Ling/galgaev/quran/menu/MenuF_Theme;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const/4 p2, 0x2

    if-ne p1, p2, :cond_2

    .line 128
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$5;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    const-string p2, "pref_Quran_Visual"

    invoke-static {p1, p2}, Ling/galgaev/quran/menu/MenuF_Theme;->access$100(Ling/galgaev/quran/menu/MenuF_Theme;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const/4 p2, 0x3

    if-ne p1, p2, :cond_3

    .line 130
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$5;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    const-string p2, "pref_QuranPapper"

    invoke-static {p1, p2}, Ling/galgaev/quran/menu/MenuF_Theme;->access$100(Ling/galgaev/quran/menu/MenuF_Theme;Ljava/lang/String;)V

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return p1
.end method
