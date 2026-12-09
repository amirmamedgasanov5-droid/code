.class Ling/galgaev/quran/menu/MenuF_Audio$14;
.super Ljava/lang/Object;
.source "MenuF_Audio.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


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

    .line 324
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio$14;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 2

    .line 326
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio$14;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    invoke-static {p1}, Ling/galgaev/quran/menu/MenuF_Audio;->access$200(Ling/galgaev/quran/menu/MenuF_Audio;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 327
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Audio$14;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    iget-boolean v0, v0, Ling/galgaev/quran/menu/MenuF_Audio;->isDontSave:Z

    if-nez v0, :cond_0

    .line 330
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Audio$14;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    invoke-virtual {v0}, Ling/galgaev/quran/menu/MenuF_Audio;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f03336b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    .line 332
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Audio$14;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    iget-object v0, v0, Ling/galgaev/quran/menu/MenuF_Audio;->ListChteciKorana:Landroid/preference/ListPreference;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->findIndexOfValue(Ljava/lang/String;)I

    .line 334
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Audio$14;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    iget-object v0, v0, Ling/galgaev/quran/menu/MenuF_Audio;->ListStoragePlace:Landroid/preference/ListPreference;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 347
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "----newValue.toString() ======== "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    sget-object v0, Ling/galgaev/quran/menu/MenuF_Audio;->DATA_PATH:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 358
    :cond_0
    sget-object p2, Ling/galgaev/quran/menu/MenuF_Audio;->DATA_PATH:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Audio;->VAI_FOLDER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 361
    :goto_0
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p1, 0x1

    return p1
.end method
