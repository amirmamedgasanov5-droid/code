.class Ling/galgaev/quran/menu/MenuF_Theme$4;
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

    .line 100
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$4;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    .line 110
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Theme$4;->this$0:Ling/galgaev/quran/menu/MenuF_Theme;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuF_Theme;->fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Ling/galgaev/quran/common/ThemeFontsConfig;->chageTheme(I)V

    const/4 p1, 0x1

    return p1
.end method
