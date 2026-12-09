.class public Ling/galgaev/quran/activity/PreferThemeList;
.super Landroidx/fragment/app/FragmentActivity;
.source "PreferThemeList.java"


# instance fields
.field fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

.field private prishol_Ot:Ljava/lang/String;

.field sp_Menu:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 36
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 39
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PreferThemeList;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    .line 40
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 41
    invoke-virtual {p1, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 42
    iget p1, v0, Landroid/graphics/Point;->x:I

    .line 43
    iget v0, v0, Landroid/graphics/Point;->y:I

    const/16 v1, 0x8

    .line 49
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/PreferThemeList;->requestWindowFeature(I)Z

    .line 54
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PreferThemeList;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x400

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setFlags(II)V

    .line 57
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PreferThemeList;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 58
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 61
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PreferThemeList;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 63
    div-int/lit8 p1, p1, 0x4

    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    goto :goto_0

    .line 65
    :cond_0
    div-int/lit8 v0, p1, 0x8

    const/16 v3, 0x8c

    if-le v0, v3, :cond_1

    div-int/lit8 v3, p1, 0x7

    :cond_1
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    :goto_0
    const/high16 p1, 0x3f800000    # 1.0f

    .line 69
    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->alpha:F

    const p1, 0x800003

    .line 73
    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 75
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PreferThemeList;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 77
    invoke-virtual {p0, v2}, Ling/galgaev/quran/activity/PreferThemeList;->setFinishOnTouchOutside(Z)V

    const p1, 0x7f0c0027

    .line 80
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PreferThemeList;->setContentView(I)V

    .line 86
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PreferThemeList;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "otKogoPrishel"

    .line 87
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/PreferThemeList;->prishol_Ot:Ljava/lang/String;

    .line 89
    iget-object p1, p0, Ling/galgaev/quran/activity/PreferThemeList;->prishol_Ot:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ling/galgaev/quran/activity/PreferThemeList;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/PreferThemeList;->sp_Menu:Landroid/content/SharedPreferences;

    .line 91
    iget-object p1, p0, Ling/galgaev/quran/activity/PreferThemeList;->prishol_Ot:Ljava/lang/String;

    if-eqz p1, :cond_2

    .line 92
    new-instance v1, Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/common/ThemeFontsConfig;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v1, p0, Ling/galgaev/quran/activity/PreferThemeList;->fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

    goto :goto_1

    .line 94
    :cond_2
    new-instance p1, Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-direct {p1, p0}, Ling/galgaev/quran/common/ThemeFontsConfig;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/PreferThemeList;->fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

    :goto_1
    const p1, 0x7f090358

    .line 97
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PreferThemeList;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const-string v1, "\u0422\u0435\u043c\u0430"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0901b3

    .line 99
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PreferThemeList;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    .line 102
    invoke-virtual {p1, v2}, Landroid/widget/ListView;->setChoiceMode(I)V

    const v1, 0x7f03400e

    const v3, 0x109000f

    .line 105
    invoke-static {p0, v1, v3}, Landroid/widget/ArrayAdapter;->createFromResource(Landroid/content/Context;II)Landroid/widget/ArrayAdapter;

    move-result-object v1

    .line 108
    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 110
    iget-object v1, p0, Ling/galgaev/quran/activity/PreferThemeList;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "number_theme"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 113
    invoke-virtual {p1, v0, v2}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 116
    new-instance v0, Ling/galgaev/quran/activity/PreferThemeList$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/PreferThemeList$1;-><init>(Ling/galgaev/quran/activity/PreferThemeList;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method
