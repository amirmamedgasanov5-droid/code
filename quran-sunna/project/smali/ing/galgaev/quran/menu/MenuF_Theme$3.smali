.class Ling/galgaev/quran/menu/MenuF_Theme$3;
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

    .line 84
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$3;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    .line 89
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$3;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuF_Theme;->cbNightRead:Landroid/preference/CheckBoxPreference;

    invoke-virtual {p1}, Landroid/preference/CheckBoxPreference;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 90
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$3;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuF_Theme;->cbNightRead:Landroid/preference/CheckBoxPreference;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    .line 91
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$3;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    iput-object p2, p1, Ling/galgaev/quran/menu/MenuF_Theme;->nightReadON:Ljava/lang/Boolean;

    .line 92
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$3;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    invoke-static {p1}, Ling/galgaev/quran/menu/MenuF_Theme;->access$000(Ling/galgaev/quran/menu/MenuF_Theme;)V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
