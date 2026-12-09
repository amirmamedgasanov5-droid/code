.class public Ling/galgaev/quran/activity/Frag_One_Box_Mini;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Frag_One_Box_Mini.java"


# static fields
.field public static CONTENT_VERSION:Ljava/lang/String; = "contentWindow"


# instance fields
.field private contVersion:Ljava/lang/String;

.field fTrans:Landroidx/fragment/app/FragmentTransaction;

.field private otKogoPrishol:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private activityWindowParams()V
    .locals 4

    .line 70
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 71
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 72
    invoke-virtual {v0, v1}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 73
    iget v0, v1, Landroid/graphics/Point;->x:I

    .line 78
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-lt v1, v2, :cond_0

    .line 79
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->getWindow()Landroid/view/Window;

    move-result-object v1

    const v2, 0x7f0600f4

    invoke-static {p0, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 82
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setFlags(II)V

    .line 84
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 86
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->isLandScape()Z

    move-result v2

    const v3, 0x3f666666    # 0.9f

    int-to-float v0, v0

    mul-float v0, v0, v3

    float-to-int v0, v0

    const/4 v2, -0x2

    .line 95
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 96
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 100
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->alpha:F

    const/high16 v0, 0x3f000000    # 0.5f

    .line 102
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 105
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    const/4 v0, 0x1

    .line 108
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->setFinishOnTouchOutside(Z)V

    return-void
.end method

.method private openKrepMoreList()V
    .locals 3

    .line 59
    iget-object v0, p0, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->contVersion:Ljava/lang/String;

    invoke-static {v0}, Ling/galgaev/quran/fragments/KrepostAllListFragment;->newInstance(Ljava/lang/String;)Ling/galgaev/quran/fragments/KrepostAllListFragment;

    move-result-object v0

    .line 62
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    .line 63
    iget-object v1, p0, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    const v2, 0x7f0900f4

    invoke-virtual {v1, v2, v0}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 64
    iget-object v0, p0, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method


# virtual methods
.method public isLandScape()Z
    .locals 3

    const-string v0, "window"

    .line 113
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    return v1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 29
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 30
    invoke-direct {p0}, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->activityWindowParams()V

    const v0, 0x7f0c0066

    .line 32
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->setContentView(I)V

    .line 35
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 38
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 39
    sget-object v1, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->CONTENT_VERSION:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->contVersion:Ljava/lang/String;

    const-string v1, "otKogoPrishel"

    .line 40
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->otKogoPrishol:Ljava/lang/String;

    if-nez p1, :cond_0

    .line 46
    invoke-direct {p0}, Ling/galgaev/quran/activity/Frag_One_Box_Mini;->openKrepMoreList()V

    :cond_0
    return-void
.end method
