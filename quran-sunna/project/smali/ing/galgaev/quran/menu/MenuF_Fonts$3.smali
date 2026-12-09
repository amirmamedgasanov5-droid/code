.class Ling/galgaev/quran/menu/MenuF_Fonts$3;
.super Ljava/lang/Object;
.source "MenuF_Fonts.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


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

    .line 199
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Fonts$3;->this$0:Ling/galgaev/quran/menu/MenuF_Fonts;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 2

    .line 207
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Fonts$3;->this$0:Ling/galgaev/quran/menu/MenuF_Fonts;

    invoke-static {p1}, Ling/galgaev/quran/menu/MenuF_Fonts;->access$000(Ling/galgaev/quran/menu/MenuF_Fonts;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 209
    iget-object p2, p0, Ling/galgaev/quran/menu/MenuF_Fonts$3;->this$0:Ling/galgaev/quran/menu/MenuF_Fonts;

    invoke-static {p2}, Ling/galgaev/quran/menu/MenuF_Fonts;->access$200(Ling/galgaev/quran/menu/MenuF_Fonts;)Landroid/preference/SwitchPreference;

    move-result-object p2

    invoke-virtual {p2}, Landroid/preference/SwitchPreference;->isChecked()Z

    move-result p2

    const/4 v0, 0x1

    const-string v1, "PerevodCentre"

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    .line 210
    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 212
    :cond_0
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 214
    :goto_0
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v0
.end method
