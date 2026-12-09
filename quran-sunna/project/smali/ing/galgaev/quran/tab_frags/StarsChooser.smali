.class public Ling/galgaev/quran/tab_frags/StarsChooser;
.super Landroidx/fragment/app/Fragment;
.source "StarsChooser.java"


# instance fields
.field private final HADISI_40:I

.field private final IMENA:I

.field private final KREPOST:I

.field private final QURAN:I

.field private final TAG:Ljava/lang/String;

.field private final UKAZATEL:I

.field private btHadisi:Landroid/widget/Button;

.field private btImena:Landroid/widget/Button;

.field private btKrepost:Landroid/widget/Button;

.field private btQuran:Landroid/widget/Button;

.field chooseClick:Landroid/view/View$OnClickListener;

.field private fTrans:Landroidx/fragment/app/FragmentTransaction;

.field private fragStarsHadisi:Ling/galgaev/quran/fragments/StarsHadisiFragment;

.field private fragStarsNames:Ling/galgaev/quran/fragments/StarsNamesFragment;

.field fragStarsQGroups:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

.field private fragStrarsKrepost:Ling/galgaev/quran/fragments/StarsKrepostFragment;

.field private fragStrarsQuran:Ling/galgaev/quran/fragments/StarsQuranFragment;

.field normalStateBackStyle:I

.field pressedStateBackStyle:I

.field private sPref:Landroid/content/SharedPreferences;

.field private tf:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x1

    .line 40
    iput v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->QURAN:I

    const/4 v0, 0x2

    iput v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->KREPOST:I

    const/4 v0, 0x3

    iput v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->IMENA:I

    const/4 v0, 0x4

    iput v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->HADISI_40:I

    const/4 v0, 0x5

    iput v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->UKAZATEL:I

    .line 42
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->TAG:Ljava/lang/String;

    .line 146
    new-instance v0, Ling/galgaev/quran/tab_frags/StarsChooser$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/tab_frags/StarsChooser$1;-><init>(Ling/galgaev/quran/tab_frags/StarsChooser;)V

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->chooseClick:Landroid/view/View$OnClickListener;

    const v0, 0x7f080239

    .line 218
    iput v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->pressedStateBackStyle:I

    const v0, 0x7f080233

    .line 248
    iput v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->normalStateBackStyle:I

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/tab_frags/StarsChooser;)Landroidx/fragment/app/FragmentTransaction;
    .locals 0

    .line 27
    iget-object p0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    return-object p0
.end method

.method static synthetic access$002(Ling/galgaev/quran/tab_frags/StarsChooser;Landroidx/fragment/app/FragmentTransaction;)Landroidx/fragment/app/FragmentTransaction;
    .locals 0

    .line 27
    iput-object p1, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    return-object p1
.end method

.method static synthetic access$100(Ling/galgaev/quran/tab_frags/StarsChooser;)Landroid/content/SharedPreferences;
    .locals 0

    .line 27
    iget-object p0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->sPref:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/tab_frags/StarsChooser;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->uiQuran()V

    return-void
.end method

.method static synthetic access$300(Ling/galgaev/quran/tab_frags/StarsChooser;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->uiKrepost()V

    return-void
.end method

.method static synthetic access$400(Ling/galgaev/quran/tab_frags/StarsChooser;)Ling/galgaev/quran/fragments/StarsKrepostFragment;
    .locals 0

    .line 27
    iget-object p0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fragStrarsKrepost:Ling/galgaev/quran/fragments/StarsKrepostFragment;

    return-object p0
.end method

.method static synthetic access$500(Ling/galgaev/quran/tab_frags/StarsChooser;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->uiImena()V

    return-void
.end method

.method static synthetic access$600(Ling/galgaev/quran/tab_frags/StarsChooser;)Ling/galgaev/quran/fragments/StarsNamesFragment;
    .locals 0

    .line 27
    iget-object p0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fragStarsNames:Ling/galgaev/quran/fragments/StarsNamesFragment;

    return-object p0
.end method

.method static synthetic access$700(Ling/galgaev/quran/tab_frags/StarsChooser;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->uiHadisi()V

    return-void
.end method

.method static synthetic access$800(Ling/galgaev/quran/tab_frags/StarsChooser;)Ling/galgaev/quran/fragments/StarsHadisiFragment;
    .locals 0

    .line 27
    iget-object p0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fragStarsHadisi:Ling/galgaev/quran/fragments/StarsHadisiFragment;

    return-object p0
.end method

.method private firstVisualLoad()V
    .locals 3

    .line 116
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    .line 118
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "starsLastMenuInBox"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const v2, 0x7f0900f5

    if-ne v0, v1, :cond_0

    .line 121
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->uiQuran()V

    .line 125
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v1, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fragStarsQGroups:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 128
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v1, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fragStrarsKrepost:Ling/galgaev/quran/fragments/StarsKrepostFragment;

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 129
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->uiKrepost()V

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 131
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->uiImena()V

    .line 132
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v1, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fragStarsNames:Ling/galgaev/quran/fragments/StarsNamesFragment;

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_0

    :cond_2
    const/4 v1, 0x4

    if-ne v0, v1, :cond_3

    .line 134
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->uiHadisi()V

    .line 135
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v1, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fragStarsHadisi:Ling/galgaev/quran/fragments/StarsHadisiFragment;

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 142
    :cond_3
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private setButtomData(Landroid/widget/Button;)V
    .locals 2

    .line 107
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->chooseClick:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 110
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->tf:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    return-void
.end method

.method private uiHadisi()V
    .locals 2

    .line 238
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->uiRESET()V

    .line 239
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->btHadisi:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->pressedStateBackStyle:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method

.method private uiImena()V
    .locals 2

    .line 232
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->uiRESET()V

    .line 233
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->btImena:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->pressedStateBackStyle:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method

.method private uiKrepost()V
    .locals 2

    .line 227
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->uiRESET()V

    .line 228
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->btKrepost:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->pressedStateBackStyle:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method

.method private uiQuran()V
    .locals 2

    .line 222
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->uiRESET()V

    .line 223
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->btQuran:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->pressedStateBackStyle:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method

.method private uiRESET()V
    .locals 2

    .line 251
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->btQuran:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->normalStateBackStyle:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 252
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->btKrepost:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->normalStateBackStyle:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 253
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->btImena:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->normalStateBackStyle:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 254
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->btHadisi:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->normalStateBackStyle:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 50
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 0

    .line 215
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const/4 p3, 0x0

    const v0, 0x7f0c00fe

    .line 64
    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 67
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const-string v0, "pref_Common"

    invoke-virtual {p2, v0, p3}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->sPref:Landroid/content/SharedPreferences;

    .line 72
    new-instance p2, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    invoke-direct {p2}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;-><init>()V

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fragStarsQGroups:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    .line 73
    new-instance p2, Ling/galgaev/quran/fragments/StarsQuranFragment;

    invoke-direct {p2}, Ling/galgaev/quran/fragments/StarsQuranFragment;-><init>()V

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fragStrarsQuran:Ling/galgaev/quran/fragments/StarsQuranFragment;

    .line 74
    new-instance p2, Ling/galgaev/quran/fragments/StarsKrepostFragment;

    invoke-direct {p2}, Ling/galgaev/quran/fragments/StarsKrepostFragment;-><init>()V

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fragStrarsKrepost:Ling/galgaev/quran/fragments/StarsKrepostFragment;

    .line 75
    new-instance p2, Ling/galgaev/quran/fragments/StarsNamesFragment;

    invoke-direct {p2}, Ling/galgaev/quran/fragments/StarsNamesFragment;-><init>()V

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fragStarsNames:Ling/galgaev/quran/fragments/StarsNamesFragment;

    .line 76
    new-instance p2, Ling/galgaev/quran/fragments/StarsHadisiFragment;

    invoke-direct {p2}, Ling/galgaev/quran/fragments/StarsHadisiFragment;-><init>()V

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->fragStarsHadisi:Ling/galgaev/quran/fragments/StarsHadisiFragment;

    .line 78
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    sget-object p3, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_15:Ljava/lang/String;

    invoke-static {p2, p3}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->tf:Landroid/graphics/Typeface;

    const p2, 0x7f09007e

    .line 81
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->btQuran:Landroid/widget/Button;

    const p2, 0x7f09007d

    .line 82
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->btKrepost:Landroid/widget/Button;

    const p2, 0x7f09007c

    .line 83
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->btImena:Landroid/widget/Button;

    const p2, 0x7f09007b

    .line 84
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->btHadisi:Landroid/widget/Button;

    .line 86
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const p3, 0x7f0401e2

    const v0, 0x7f080233

    invoke-static {p3, p2, v0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->themeAttributeToColor(ILandroid/content/Context;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->normalStateBackStyle:I

    .line 87
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const p3, 0x7f0401e3

    const v0, 0x7f080239

    invoke-static {p3, p2, v0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->themeAttributeToColor(ILandroid/content/Context;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->pressedStateBackStyle:I

    .line 92
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->btQuran:Landroid/widget/Button;

    invoke-direct {p0, p2}, Ling/galgaev/quran/tab_frags/StarsChooser;->setButtomData(Landroid/widget/Button;)V

    .line 94
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->btKrepost:Landroid/widget/Button;

    invoke-direct {p0, p2}, Ling/galgaev/quran/tab_frags/StarsChooser;->setButtomData(Landroid/widget/Button;)V

    .line 96
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->btImena:Landroid/widget/Button;

    invoke-direct {p0, p2}, Ling/galgaev/quran/tab_frags/StarsChooser;->setButtomData(Landroid/widget/Button;)V

    .line 98
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/StarsChooser;->btHadisi:Landroid/widget/Button;

    invoke-direct {p0, p2}, Ling/galgaev/quran/tab_frags/StarsChooser;->setButtomData(Landroid/widget/Button;)V

    .line 100
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/StarsChooser;->firstVisualLoad()V

    const/4 p2, 0x1

    .line 101
    invoke-virtual {p0, p2}, Ling/galgaev/quran/tab_frags/StarsChooser;->setHasOptionsMenu(Z)V

    return-object p1
.end method

.method public onResume()V
    .locals 0

    .line 58
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    return-void
.end method
