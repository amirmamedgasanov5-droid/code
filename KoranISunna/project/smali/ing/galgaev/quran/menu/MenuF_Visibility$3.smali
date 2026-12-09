.class Ling/galgaev/quran/menu/MenuF_Visibility$3;
.super Ljava/lang/Object;
.source "MenuF_Visibility.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/menu/MenuF_Visibility;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/menu/MenuF_Visibility;


# direct methods
.method constructor <init>(Ling/galgaev/quran/menu/MenuF_Visibility;)V
    .locals 0

    .line 79
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Visibility$3;->this$0:Ling/galgaev/quran/menu/MenuF_Visibility;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 3

    .line 83
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Visibility$3;->this$0:Ling/galgaev/quran/menu/MenuF_Visibility;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuF_Visibility;->checkboxPref_PNG:Landroid/preference/CheckBoxPreference;

    invoke-virtual {p1}, Landroid/preference/CheckBoxPreference;->isChecked()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 88
    :cond_0
    new-instance p1, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/vaiQuran/png/70_22.png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 91
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_1

    .line 92
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Visibility$3;->this$0:Ling/galgaev/quran/menu/MenuF_Visibility;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuF_Visibility;->checkboxPref_PNG:Landroid/preference/CheckBoxPreference;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    .line 93
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 94
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Visibility$3;->this$0:Ling/galgaev/quran/menu/MenuF_Visibility;

    invoke-virtual {v0}, Ling/galgaev/quran/menu/MenuF_Visibility;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const-class v1, Ling/galgaev/quran/download/Frag_box_Download;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x2

    const-string v2, "openFrag"

    .line 95
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 96
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Visibility$3;->this$0:Ling/galgaev/quran/menu/MenuF_Visibility;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/menu/MenuF_Visibility;->startActivity(Landroid/content/Intent;)V

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method
