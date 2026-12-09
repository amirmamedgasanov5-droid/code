.class Ling/galgaev/quran/menu/MenuF_Audio$7;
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

    .line 188
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio$7;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 3

    .line 192
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio$7;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuF_Audio;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 195
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Audio$7;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    iget-object v0, v0, Ling/galgaev/quran/menu/MenuF_Audio;->Star_DynamChtech:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v0}, Landroid/preference/CheckBoxPreference;->isChecked()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    const-string v2, "mp_chtec_mode"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 197
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Audio$7;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    iget-object v0, v0, Ling/galgaev/quran/menu/MenuF_Audio;->Dynamic_chtec:Landroid/preference/CheckBoxPreference;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    .line 198
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v1
.end method
