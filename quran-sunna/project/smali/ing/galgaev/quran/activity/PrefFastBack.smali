.class public Ling/galgaev/quran/activity/PrefFastBack;
.super Landroidx/fragment/app/FragmentActivity;
.source "PrefFastBack.java"


# static fields
.field public static final DAY_BACK_COLOR:I = -0x50506

.field public static final KEY_FON:Ljava/lang/String; = "fon_listmix"

.field public static final NIGHT_BACK_COLOR:I = -0xe8e8e9

.field static final mainPref:Ljava/lang/String; = "ing.galgaev.quran_preferences"


# instance fields
.field private fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

.field isDefault_back_mode:Z

.field private nightRead:Z

.field ninePatchArray:[Ljava/lang/String;

.field sp_Menu:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/activity/PrefFastBack;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Ling/galgaev/quran/activity/PrefFastBack;->nightRead:Z

    return p0
.end method

.method static synthetic access$002(Ling/galgaev/quran/activity/PrefFastBack;Z)Z
    .locals 0

    .line 29
    iput-boolean p1, p0, Ling/galgaev/quran/activity/PrefFastBack;->nightRead:Z

    return p1
.end method

.method static synthetic access$100(Ling/galgaev/quran/activity/PrefFastBack;)Ling/galgaev/quran/common/ThemeFontsConfig;
    .locals 0

    .line 29
    iget-object p0, p0, Ling/galgaev/quran/activity/PrefFastBack;->fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

    return-object p0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 46
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 49
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PrefFastBack;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    .line 50
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 51
    invoke-virtual {p1, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 52
    iget p1, v0, Landroid/graphics/Point;->x:I

    .line 53
    iget v0, v0, Landroid/graphics/Point;->y:I

    const/16 v1, 0x8

    .line 56
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/PrefFastBack;->requestWindowFeature(I)Z

    .line 57
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PrefFastBack;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setFlags(II)V

    .line 61
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PrefFastBack;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x400

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setFlags(II)V

    .line 64
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PrefFastBack;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 66
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 69
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PrefFastBack;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 71
    div-int/lit8 p1, p1, 0x4

    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    goto :goto_0

    .line 73
    :cond_0
    div-int/lit8 v0, p1, 0x8

    const/16 v3, 0x8c

    if-le v0, v3, :cond_1

    div-int/lit8 v3, p1, 0x7

    :cond_1
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    :goto_0
    const/high16 p1, 0x3f800000    # 1.0f

    .line 76
    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->alpha:F

    const/4 p1, 0x0

    .line 78
    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    const p1, 0x800005

    .line 79
    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 83
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PrefFastBack;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 85
    invoke-virtual {p0, v2}, Ling/galgaev/quran/activity/PrefFastBack;->setFinishOnTouchOutside(Z)V

    const p1, 0x7f0c0027

    .line 89
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefFastBack;->setContentView(I)V

    .line 93
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PrefFastBack;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "otKogoPrishel"

    .line 95
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 97
    invoke-virtual {p0, p1, v0}, Ling/galgaev/quran/activity/PrefFastBack;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/PrefFastBack;->sp_Menu:Landroid/content/SharedPreferences;

    .line 99
    iget-object v1, p0, Ling/galgaev/quran/activity/PrefFastBack;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "nightRead"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Ling/galgaev/quran/activity/PrefFastBack;->nightRead:Z

    .line 100
    new-instance v1, Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/common/ThemeFontsConfig;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v1, p0, Ling/galgaev/quran/activity/PrefFastBack;->fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

    const p1, 0x7f090358

    .line 103
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefFastBack;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const-string v1, "\u0424\u043e\u043d"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0901b3

    .line 104
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefFastBack;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    const-string v1, "ing.galgaev.quran_preferences"

    .line 107
    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/activity/PrefFastBack;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "is_default_background_choode_mode"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Ling/galgaev/quran/activity/PrefFastBack;->isDefault_back_mode:Z

    .line 110
    iget-boolean v1, p0, Ling/galgaev/quran/activity/PrefFastBack;->isDefault_back_mode:Z

    if-eqz v1, :cond_2

    const v1, 0x7f0334a7

    goto :goto_1

    :cond_2
    const v1, 0x7f0334a5

    .line 115
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PrefFastBack;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0334a6

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Ling/galgaev/quran/activity/PrefFastBack;->ninePatchArray:[Ljava/lang/String;

    .line 120
    :goto_1
    invoke-virtual {p1, v2}, Landroid/widget/ListView;->setChoiceMode(I)V

    const v3, 0x109000f

    .line 122
    invoke-static {p0, v1, v3}, Landroid/widget/ArrayAdapter;->createFromResource(Landroid/content/Context;II)Landroid/widget/ArrayAdapter;

    move-result-object v1

    .line 125
    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 127
    iget-object v1, p0, Ling/galgaev/quran/activity/PrefFastBack;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "fon_listmix"

    const-string v4, "back_0"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    :goto_2
    const/16 v4, 0x32

    if-gt v3, v4, :cond_4

    .line 133
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "back_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    move v0, v3

    goto :goto_3

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 140
    :cond_4
    :goto_3
    invoke-virtual {p1, v0, v2}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 142
    new-instance v0, Ling/galgaev/quran/activity/PrefFastBack$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/PrefFastBack$1;-><init>(Ling/galgaev/quran/activity/PrefFastBack;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method
