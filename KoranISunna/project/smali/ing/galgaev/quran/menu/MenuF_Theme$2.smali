.class Ling/galgaev/quran/menu/MenuF_Theme$2;
.super Ljava/lang/Object;
.source "MenuF_Theme.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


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

    .line 64
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$2;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 2

    .line 67
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$2;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuF_Theme;->cbNightRead:Landroid/preference/CheckBoxPreference;

    invoke-virtual {p1}, Landroid/preference/CheckBoxPreference;->isChecked()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 69
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$2;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuF_Theme;->cbDynamicTheme:Landroid/preference/CheckBoxPreference;

    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    .line 71
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$2;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p1, Ling/galgaev/quran/menu/MenuF_Theme;->nightReadON:Ljava/lang/Boolean;

    goto :goto_0

    .line 74
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$2;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p1, Ling/galgaev/quran/menu/MenuF_Theme;->nightReadON:Ljava/lang/Boolean;

    .line 77
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$2;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    invoke-static {p1}, Ling/galgaev/quran/menu/MenuF_Theme;->access$000(Ling/galgaev/quran/menu/MenuF_Theme;)V

    return v0
.end method
