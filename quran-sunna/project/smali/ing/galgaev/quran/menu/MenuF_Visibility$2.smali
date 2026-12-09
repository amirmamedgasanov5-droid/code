.class Ling/galgaev/quran/menu/MenuF_Visibility$2;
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

    .line 60
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Visibility$2;->this$0:Ling/galgaev/quran/menu/MenuF_Visibility;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 2

    .line 63
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Visibility$2;->this$0:Ling/galgaev/quran/menu/MenuF_Visibility;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuF_Visibility;->checkboxPref_Pervod:Landroid/preference/CheckBoxPreference;

    invoke-virtual {p1}, Landroid/preference/CheckBoxPreference;->isChecked()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 64
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Visibility$2;->this$0:Ling/galgaev/quran/menu/MenuF_Visibility;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuF_Visibility;->checkboxPref_Arabik:Landroid/preference/CheckBoxPreference;

    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    .line 65
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Visibility$2;->this$0:Ling/galgaev/quran/menu/MenuF_Visibility;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuF_Visibility;->checkboxPref_Arabik:Landroid/preference/CheckBoxPreference;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/preference/CheckBoxPreference;->setEnabled(Z)V

    goto :goto_0

    .line 70
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Visibility$2;->this$0:Ling/galgaev/quran/menu/MenuF_Visibility;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuF_Visibility;->checkboxPref_Arabik:Landroid/preference/CheckBoxPreference;

    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setEnabled(Z)V

    :goto_0
    return v0
.end method
