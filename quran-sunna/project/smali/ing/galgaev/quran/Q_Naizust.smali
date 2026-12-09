.class public Ling/galgaev/quran/Q_Naizust;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Q_Naizust.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;
.implements Ling/galgaev/quran/dialog/DialogChooseRange$OnRangeSelectedListener;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Ling/galgaev/quran/intrface/PlayerZubriPanelFace;
.implements Ling/galgaev/quran/intrface/PlayerSyncUiFace;


# static fields
.field public static final CENTRE_POS:I = 0x1

.field public static NONE_SELECTED:I = -0x5a878788

.field public static final QURAN_ZUBRI_PREF:Ljava/lang/String; = "pref_Quran_Zubri"

.field private static final REQUEST_EXTERNAL_STORAGE_RESULT:I = 0x3

.field public static final RIGHT_POS:I = 0x2

.field public static final SECOND_MPANEL:Ljava/lang/String; = "SecondMPanel"

.field public static SELECTED:I

.field public static final imenaFULL:[Ljava/lang/String;

.field public static final imenaSHORT:[Ljava/lang/String;


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field public adapter:Ling/galgaev/quran/adapters/QuranNaizustListAdapter;

.field private ayaNum:I

.field baclLayout:Landroid/view/View;

.field private bottomSheetLayout:Landroid/widget/LinearLayout;

.field private colorDividerC:I

.field private colorDividerL:I

.field private colorDividerR:I

.field private counterLIST:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;"
        }
    .end annotation
.end field

.field custAppBat:Landroid/widget/RelativeLayout;

.field private custAppHight:I

.field dlgMushaf:Landroidx/fragment/app/DialogFragment;

.field dlgPowerFX:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

.field dlgRange:Landroidx/fragment/app/DialogFragment;

.field private fragManager:Landroidx/fragment/app/FragmentManager;

.field private heightDivider:I

.field private isFirstTouch:Z

.field private isResumedShowSuraName:Z

.field private isSuperpowered:Z

.field itemListener:Landroid/widget/AdapterView$OnItemClickListener;

.field itemLongListener:Landroid/widget/AdapterView$OnItemLongClickListener;

.field private ivTitle:Landroid/widget/ImageView;

.field private lastPosElement:I

.field private letList:Landroid/widget/ListView;

.field lis:F

.field private lvMain:Landroid/widget/ListView;

.field public mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

.field private mBottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

.field private play:Ling/galgaev/quran/intrface/PlayerZubriFace;

.field public recyclerview:Landroidx/recyclerview/widget/RecyclerView;

.field sPref:Landroid/content/SharedPreferences;

.field secPanel:Landroid/widget/RelativeLayout;

.field snamePix:[I

.field private start_Y:F

.field state:Landroid/os/Parcelable;

.field sumAyaInSura:I

.field private suraNum:I

.field private tvTitle:Landroid/widget/TextView;

.field private txtOtstup:I

.field wordBoxOld:Landroid/widget/RelativeLayout;

.field private y:F


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "\u0410\u0440\u0430\u0431."

    aput-object v3, v1, v2

    const/4 v3, 0x1

    const-string v4, "\u0420\u0443\u0441."

    aput-object v4, v1, v3

    const/4 v4, 0x2

    const-string v5, "\u0422\u0440\u0430\u043d\u0441\u043b."

    aput-object v5, v1, v4

    .line 86
    sput-object v1, Ling/galgaev/quran/Q_Naizust;->imenaSHORT:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u0410\u0440\u0430\u0431\u0441\u043a\u0438\u0439"

    aput-object v1, v0, v2

    const-string v1, "\u041f\u0435\u0440\u0435\u0432\u043e\u0434"

    aput-object v1, v0, v3

    const-string v1, "\u0422\u0440\u0430\u043d\u0441\u043b\u0438\u0442\u0435\u0440\u0430\u0301\u0446\u0438\u044f"

    aput-object v1, v0, v4

    .line 87
    sput-object v0, Ling/galgaev/quran/Q_Naizust;->imenaFULL:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 79
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const-string v0, "myLogs"

    .line 82
    iput-object v0, p0, Ling/galgaev/quran/Q_Naizust;->LOG_TAG:Ljava/lang/String;

    .line 732
    new-instance v0, Ling/galgaev/quran/Q_Naizust$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/Q_Naizust$3;-><init>(Ling/galgaev/quran/Q_Naizust;)V

    iput-object v0, p0, Ling/galgaev/quran/Q_Naizust;->itemListener:Landroid/widget/AdapterView$OnItemClickListener;

    .line 747
    new-instance v0, Ling/galgaev/quran/Q_Naizust$4;

    invoke-direct {v0, p0}, Ling/galgaev/quran/Q_Naizust$4;-><init>(Ling/galgaev/quran/Q_Naizust;)V

    iput-object v0, p0, Ling/galgaev/quran/Q_Naizust;->itemLongListener:Landroid/widget/AdapterView$OnItemLongClickListener;

    const/high16 v0, -0x40800000    # -1.0f

    .line 1034
    iput v0, p0, Ling/galgaev/quran/Q_Naizust;->start_Y:F

    iput v0, p0, Ling/galgaev/quran/Q_Naizust;->y:F

    const/4 v0, 0x1

    .line 1035
    iput-boolean v0, p0, Ling/galgaev/quran/Q_Naizust;->isFirstTouch:Z

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/Q_Naizust;Landroid/view/View;I)V
    .locals 0

    .line 79
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/Q_Naizust;->leftListItemSelected(Landroid/view/View;I)V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/Q_Naizust;)Ling/galgaev/quran/intrface/PlayerZubriFace;
    .locals 0

    .line 79
    iget-object p0, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    return-object p0
.end method

.method static synthetic access$1000(Ling/galgaev/quran/Q_Naizust;)V
    .locals 0

    .line 79
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->crutimDownActions()V

    return-void
.end method

.method static synthetic access$102(Ling/galgaev/quran/Q_Naizust;Ling/galgaev/quran/intrface/PlayerZubriFace;)Ling/galgaev/quran/intrface/PlayerZubriFace;
    .locals 0

    .line 79
    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    return-object p1
.end method

.method static synthetic access$1100(Ling/galgaev/quran/Q_Naizust;)I
    .locals 0

    .line 79
    iget p0, p0, Ling/galgaev/quran/Q_Naizust;->lastPosElement:I

    return p0
.end method

.method static synthetic access$1102(Ling/galgaev/quran/Q_Naizust;I)I
    .locals 0

    .line 79
    iput p1, p0, Ling/galgaev/quran/Q_Naizust;->lastPosElement:I

    return p1
.end method

.method static synthetic access$200(Ling/galgaev/quran/Q_Naizust;)I
    .locals 0

    .line 79
    iget p0, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    return p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/Q_Naizust;)Ljava/util/ArrayList;
    .locals 0

    .line 79
    iget-object p0, p0, Ling/galgaev/quran/Q_Naizust;->counterLIST:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$400(Ling/galgaev/quran/Q_Naizust;)V
    .locals 0

    .line 79
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->createCounterList()V

    return-void
.end method

.method static synthetic access$500(Ling/galgaev/quran/Q_Naizust;)Landroid/widget/ListView;
    .locals 0

    .line 79
    iget-object p0, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$600(Ling/galgaev/quran/Q_Naizust;)F
    .locals 0

    .line 79
    iget p0, p0, Ling/galgaev/quran/Q_Naizust;->y:F

    return p0
.end method

.method static synthetic access$602(Ling/galgaev/quran/Q_Naizust;F)F
    .locals 0

    .line 79
    iput p1, p0, Ling/galgaev/quran/Q_Naizust;->y:F

    return p1
.end method

.method static synthetic access$700(Ling/galgaev/quran/Q_Naizust;)Z
    .locals 0

    .line 79
    iget-boolean p0, p0, Ling/galgaev/quran/Q_Naizust;->isFirstTouch:Z

    return p0
.end method

.method static synthetic access$702(Ling/galgaev/quran/Q_Naizust;Z)Z
    .locals 0

    .line 79
    iput-boolean p1, p0, Ling/galgaev/quran/Q_Naizust;->isFirstTouch:Z

    return p1
.end method

.method static synthetic access$800(Ling/galgaev/quran/Q_Naizust;)F
    .locals 0

    .line 79
    iget p0, p0, Ling/galgaev/quran/Q_Naizust;->start_Y:F

    return p0
.end method

.method static synthetic access$802(Ling/galgaev/quran/Q_Naizust;F)F
    .locals 0

    .line 79
    iput p1, p0, Ling/galgaev/quran/Q_Naizust;->start_Y:F

    return p1
.end method

.method static synthetic access$900(Ling/galgaev/quran/Q_Naizust;)V
    .locals 0

    .line 79
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->crutimUpActions()V

    return-void
.end method

.method private bokovayaPanel()V
    .locals 1

    const v0, 0x7f0900d7

    .line 431
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/drawerlayout/widget/DrawerLayout;

    iput-object v0, p0, Ling/galgaev/quran/Q_Naizust;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 444
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->leftPanel()V

    .line 445
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->rightPanel()V

    return-void
.end method

.method private checkPermissonsForPlay()V
    .locals 4

    .line 147
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_2

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 148
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 151
    :cond_0
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 152
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "\u0422\u0440\u0435\u0431\u0443\u0435\u0442\u0441\u044f \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435 \u043d\u0430 \u0437\u0430\u043f\u0438\u0441\u044c"

    invoke-static {v1, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :cond_1
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    aput-object v0, v1, v2

    const/4 v0, 0x3

    .line 155
    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/Q_Naizust;->requestPermissions([Ljava/lang/String;I)V

    :cond_2
    :goto_0
    return-void
.end method

.method private chekPlayerInst()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "chekPlayerInst"

    .line 334
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->player_Zubri:Ling/galgaev/quran/intrface/PlayerZubriFace;

    if-nez v0, :cond_0

    .line 339
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getNewPlayer()Ling/galgaev/quran/intrface/PlayerZubriFace;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    .line 340
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    iput-object v1, v0, Ling/galgaev/quran/MyApp;->player_Zubri:Ling/galgaev/quran/intrface/PlayerZubriFace;

    goto :goto_0

    .line 342
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->player_Zubri:Ling/galgaev/quran/intrface/PlayerZubriFace;

    iput-object v0, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    .line 343
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    invoke-interface {v0, p0, p0}, Ling/galgaev/quran/intrface/PlayerZubriFace;->restoreStatePlayQuran(Landroid/content/Context;Ling/galgaev/quran/intrface/PlayerSyncUiFace;)V

    :goto_0
    return-void
.end method

.method private createCounterList()V
    .locals 4

    .line 377
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/Q_Naizust;->counterLIST:Ljava/util/ArrayList;

    .line 379
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0335e6

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    .line 380
    iget v1, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    iput v0, p0, Ling/galgaev/quran/Q_Naizust;->sumAyaInSura:I

    const/4 v0, 0x0

    .line 383
    :goto_0
    iget v1, p0, Ling/galgaev/quran/Q_Naizust;->sumAyaInSura:I

    if-ge v0, v1, :cond_1

    .line 384
    new-instance v1, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-direct {v1}, Ling/galgaev/quran/objects/Counter_Obj;-><init>()V

    .line 386
    iget v2, p0, Ling/galgaev/quran/Q_Naizust;->sumAyaInSura:I

    const/16 v3, 0x14

    if-ge v2, v3, :cond_0

    const v2, 0x1869f

    .line 387
    invoke-virtual {v1, v2}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    .line 391
    :cond_0
    iget-object v2, p0, Ling/galgaev/quran/Q_Naizust;->counterLIST:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private crutimDownActions()V
    .locals 0

    .line 1204
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->showCustAppBar()V

    .line 1205
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->setPanelNormal()V

    return-void
.end method

.method private crutimUpActions()V
    .locals 0

    .line 1195
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->hideCustAppBar()V

    return-void
.end method

.method private exists_PNG_path()Z
    .locals 3

    .line 678
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "png/70_21.png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 680
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 681
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "PNGVisibilityChb"

    .line 682
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 683
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v1

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method private killOtherPlayers()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "MAIN playerSD_!=null"

    .line 760
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 761
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->playerSD_Quran:Ling/galgaev/quran/service/Quran_Audio_Service;

    if-eqz v0, :cond_0

    .line 762
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->playerSD_Quran:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->killPlayer()V

    .line 765
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->playerSD_Others:Ling/galgaev/quran/service/BonusPlayerService;

    if-eqz v0, :cond_1

    .line 766
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->playerSD_Others:Ling/galgaev/quran/service/BonusPlayerService;

    invoke-virtual {v0}, Ling/galgaev/quran/service/BonusPlayerService;->killServiceBonusPlayer()V

    .line 769
    :cond_1
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->visualAya:Ling/galgaev/quran/Q_VisualAya;

    if-eqz v0, :cond_2

    .line 770
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->visualAya:Ling/galgaev/quran/Q_VisualAya;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya;->playerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_Visual;->destroyPlayer()V

    :cond_2
    return-void
.end method

.method private killZubriPlayer()V
    .locals 2

    .line 816
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    if-eqz v0, :cond_0

    .line 817
    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerZubriFace;->destroyPlayer()V

    const/4 v0, 0x0

    .line 818
    iput-object v0, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    .line 819
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getApplication()Landroid/app/Application;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/MyApp;

    iput-object v0, v1, Ling/galgaev/quran/MyApp;->player_Zubri:Ling/galgaev/quran/intrface/PlayerZubriFace;

    :cond_0
    return-void
.end method

.method private leftListItemSelected(Landroid/view/View;I)V
    .locals 7

    const-string p2, "android.intent.action.VIEW"

    const v0, 0x7f090352

    .line 505
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 506
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "NE_ZAKRIVAI"

    .line 509
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 512
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 513
    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v2, -0x1

    .line 515
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x1

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v3, "\u041d\u0430\u0441\u0442\u0440\u043e\u0438\u0442\u044c \u0428\u0440\u0438\u0444\u0442"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v2, 0x7

    goto/16 :goto_0

    :sswitch_1
    const-string v3, "\u0418\u0437\u043e\u0431\u0440\u0430\u0436\u0435\u043d\u0438\u044f \u0410\u044f\u0442\u043e\u0432"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v2, 0x3

    goto/16 :goto_0

    :sswitch_2
    const-string v3, "\u041d\u0430\u0441\u0442\u0440\u043e\u0438\u0442\u044c \u0428p\u0438\u0444\u0442"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 v2, 0x8

    goto/16 :goto_0

    :sswitch_3
    const-string v3, "\u041a\u0430\u043a \u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u044c\u0441\u044f"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 v2, 0xf

    goto/16 :goto_0

    :sswitch_4
    const-string v3, "\u041f\u0440\u0430\u0432\u0438\u043b\u0430 \u0447\u0442\u0435\u043d\u0438\u044f"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v2, 0x4

    goto/16 :goto_0

    :sswitch_5
    const-string v3, "\u0428\u0440\u0438\u0444\u0442\u044b"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 v2, 0xc

    goto/16 :goto_0

    :sswitch_6
    const-string v3, "\u041f\u043b\u0435\u0435\u0440"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v2, 0x6

    goto/16 :goto_0

    :sswitch_7
    const-string v3, "\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0442\u0435\u043c\u0443"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 v2, 0xa

    goto :goto_0

    :sswitch_8
    const-string v3, "\u041d\u0430\u0441\u0442\u0440o\u0438\u0442\u044c \u0428\u0440\u0438\u0444\u0442"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 v2, 0x9

    goto :goto_0

    :sswitch_9
    const-string v3, "\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u041c\u0443\u0441\u0445\u0430\u0444"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :sswitch_a
    const-string v3, "\u0414\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u043e"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 v2, 0x10

    goto :goto_0

    :sswitch_b
    const-string v3, "\u041a\u0440\u0430\u0441\u0438\u0432\u043e\u0435 \u0427\u0442\u0435\u043d\u0438\u0435"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :sswitch_c
    const-string v3, "C\u0442\u0440\u0430\u043d\u0438\u0446\u0430"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v2, 0x5

    goto :goto_0

    :sswitch_d
    const-string v3, "\u0412\u0441\u0435 \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 v2, 0xd

    goto :goto_0

    :sswitch_e
    const-string v3, "\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0438"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 v2, 0xe

    goto :goto_0

    :sswitch_f
    const-string v3, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0444\u043e\u043d"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 v2, 0xb

    goto :goto_0

    :sswitch_10
    const-string v3, "\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0442\u0435\u043a\u0441\u0442"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v2, 0x2

    :cond_1
    :goto_0
    const-string p1, "nomerAya"

    const-string v3, "nomerSuri"

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_1

    .line 644
    :pswitch_0
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const p2, 0x800005

    invoke-virtual {p1, p2}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(I)V

    goto/16 :goto_1

    .line 634
    :pswitch_1
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "vnd.youtube://hnKDqqoLQEU"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_Naizust;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    :catch_0
    move-exception p1

    .line 636
    invoke-virtual {p1}, Landroid/content/ActivityNotFoundException;->printStackTrace()V

    .line 637
    new-instance p1, Landroid/content/Intent;

    const-string v0, "https://youtu.be/hnKDqqoLQEU"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_Naizust;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_1

    .line 623
    :pswitch_2
    const-class p2, Ling/galgaev/quran/activity/BookmarkDlg_Activity;

    invoke-virtual {v0, p0, p2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 624
    iget p2, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    invoke-virtual {v0, v3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 625
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getAyaNum()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 626
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_1

    .line 611
    :pswitch_3
    new-instance p1, Landroid/content/Intent;

    const-class p2, Ling/galgaev/quran/menu/MenuMAIN;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 617
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_Naizust;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 594
    :pswitch_4
    const-class p1, Ling/galgaev/quran/activity/PreferThemeList;

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 595
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 572
    :pswitch_5
    const-class p2, Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v0, p0, p2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 573
    iget p2, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    invoke-virtual {v0, v3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 574
    iget-object p2, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    invoke-virtual {p2}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 575
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 562
    :pswitch_6
    const-class p2, Ling/galgaev/quran/Q_PaperPage;

    invoke-virtual {v0, p0, p2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 564
    iget p2, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    invoke-virtual {v0, v3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 565
    iget-object p2, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    invoke-virtual {p2}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result p2

    add-int/2addr p2, v6

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 566
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 542
    :pswitch_7
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->exists_PNG_path()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 544
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    const-string p2, "PNGVisibilityChb"

    invoke-interface {p1, p2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    xor-int/2addr p1, v6

    invoke-interface {v1, p2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    .line 546
    :cond_2
    const-class p1, Ling/galgaev/quran/download/Frag_box_Download;

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "openFrag"

    invoke-virtual {p1, p2, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 547
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    :pswitch_8
    const-string p1, "Choose_Perevod"

    .line 534
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_Naizust;->showDialogMushaf(Ljava/lang/String;)V

    goto :goto_1

    :pswitch_9
    const-string p1, "Choose_Quran_text"

    .line 519
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_Naizust;->showDialogMushaf(Ljava/lang/String;)V

    .line 650
    :goto_1
    :pswitch_a
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 651
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object p2, p0, Ling/galgaev/quran/Q_Naizust;->letList:Landroid/widget/ListView;

    invoke-virtual {p1, p2}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawer(Landroid/view/View;)V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x50105b19 -> :sswitch_10
        -0x493d490b -> :sswitch_f
        -0x2e08c0c4 -> :sswitch_e
        -0x1efe1215 -> :sswitch_d
        -0x1630516c -> :sswitch_c
        -0x11d93e68 -> :sswitch_b
        0x801e032 -> :sswitch_a
        0xdf55920 -> :sswitch_9
        0xfb88c9d -> :sswitch_8
        0x2ef736fb -> :sswitch_7
        0x3c0f7c24 -> :sswitch_6
        0x5583b56d -> :sswitch_5
        0x56c6bf10 -> :sswitch_4
        0x6590cd69 -> :sswitch_3
        0x71b2b77e -> :sswitch_2
        0x73351a2a -> :sswitch_1
        0x736e61ae -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_a
        :pswitch_8
        :pswitch_7
        :pswitch_a
        :pswitch_6
        :pswitch_5
        :pswitch_a
        :pswitch_a
        :pswitch_a
        :pswitch_4
        :pswitch_a
        :pswitch_a
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private leftPanel()V
    .locals 2

    const v0, 0x7f090195

    .line 450
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Ling/galgaev/quran/Q_Naizust;->letList:Landroid/widget/ListView;

    .line 451
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->letList:Landroid/widget/ListView;

    new-instance v1, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;

    invoke-direct {v1, p0}, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 452
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->letList:Landroid/widget/ListView;

    new-instance v1, Ling/galgaev/quran/Q_Naizust$2;

    invoke-direct {v1, p0}, Ling/galgaev/quran/Q_Naizust$2;-><init>(Ling/galgaev/quran/Q_Naizust;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method private lvDividerStyle()V
    .locals 4

    .line 396
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->zagruz()V

    const/4 v0, 0x3

    new-array v0, v0, [I

    .line 398
    iget v1, p0, Ling/galgaev/quran/Q_Naizust;->colorDividerL:I

    const/4 v2, 0x0

    aput v1, v0, v2

    iget v1, p0, Ling/galgaev/quran/Q_Naizust;->colorDividerC:I

    const/4 v2, 0x1

    aput v1, v0, v2

    iget v1, p0, Ling/galgaev/quran/Q_Naizust;->colorDividerR:I

    const/4 v2, 0x2

    aput v1, v0, v2

    .line 400
    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-direct {v2, v3, v0}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 401
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    iget v1, p0, Ling/galgaev/quran/Q_Naizust;->heightDivider:I

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDividerHeight(I)V

    return-void
.end method

.method private perviiPusk(I)V
    .locals 3

    .line 288
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "openDrawerFirst"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_0

    .line 290
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v2, p0, Ling/galgaev/quran/Q_Naizust;->letList:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(Landroid/view/View;)V

    .line 291
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v2, 0x1

    .line 292
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 293
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 295
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setSelection(I)V

    :cond_0
    return-void
.end method

.method private perviiPuskCheck()V
    .locals 5

    .line 304
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "perviipusk6"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_0

    .line 306
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v3, 0x1

    .line 307
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "Bez_intervalnoe_chtenie"

    .line 309
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v2, "PerevodVisibilityChb"

    .line 311
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v4, "TransVisibilityChb"

    .line 312
    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const/4 v1, 0x2

    const-string v4, "ArabCentre"

    .line 314
    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "SelectedChtecInterval"

    const-string v4, "Alafasy_128kbps"

    .line 315
    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const/16 v1, 0x11

    const-string v4, "Indx_Chtec_Interval"

    .line 316
    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v4, "Choose_Quran_text"

    .line 318
    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->font:Ljava/lang/String;

    const-string v4, "ChooseFont_Arab"

    .line 319
    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/16 v1, 0x1d

    const-string v4, "sizeFont_arab"

    .line 320
    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/16 v1, 0xe

    const-string v4, "sizeFont_Perevod"

    .line 321
    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_23:Ljava/lang/String;

    const-string v4, "ChooseFont_Perevod"

    .line 323
    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 324
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 325
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 328
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Constant;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Constant;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_Constant;->findBadSampleRate()V

    :cond_0
    return-void
.end method

.method private playerPanelInit()V
    .locals 5

    const v0, 0x7f0902ad

    .line 415
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Ling/galgaev/quran/Q_Naizust;->secPanel:Landroid/widget/RelativeLayout;

    const v0, 0x7f090050

    .line 417
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Ling/galgaev/quran/Q_Naizust;->bottomSheetLayout:Landroid/widget/LinearLayout;

    .line 419
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->bottomSheetLayout:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->from(Landroid/view/View;)Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_Naizust;->mBottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    .line 421
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "SecondMPanel"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 422
    iget-object v2, p0, Ling/galgaev/quran/Q_Naizust;->bottomSheetLayout:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    if-eqz v0, :cond_0

    const/16 v4, 0x8

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 423
    iget-object v2, p0, Ling/galgaev/quran/Q_Naizust;->secPanel:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v2, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void
.end method

.method private rightPanel()V
    .locals 10

    const v0, 0x7f09025f

    .line 465
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Ling/galgaev/quran/Q_Naizust;->recyclerview:Landroidx/recyclerview/widget/RecyclerView;

    .line 466
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->recyclerview:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v1, p0, v2, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 467
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 470
    new-instance v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    const-string v2, "\u0421\u0443\u0440\u044b"

    invoke-direct {v1, v3, v2}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;-><init>(ILjava/lang/String;)V

    .line 471
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    .line 472
    invoke-static {p0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v2

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    :goto_0
    const/16 v5, 0x72

    if-ge v4, v5, :cond_0

    .line 475
    iget-object v5, v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    new-instance v6, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v8, v4, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v9, v2, v4

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget-object v9, p0, Ling/galgaev/quran/Q_Naizust;->snamePix:[I

    aget v4, v9, v4

    invoke-direct {v6, v7, v4}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v4, v8

    goto :goto_0

    .line 477
    :cond_0
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 479
    new-instance v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    const-string v2, "\u0418\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441"

    invoke-direct {v1, v3, v2}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;-><init>(ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 480
    new-instance v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    const v2, 0x7f0801dc

    const-string v4, "\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0442\u0435\u043c\u0443"

    invoke-direct {v1, v4, v2}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 481
    new-instance v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    const v2, 0x7f0801d6

    const-string v4, "\u041d\u0430\u0441\u0442\u0440\u043e\u0438\u0442\u044c \u0428\u0440\u0438\u0444\u0442"

    invoke-direct {v1, v4, v2}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 482
    new-instance v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    const v2, 0x7f080178

    const-string v4, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0444\u043e\u043d"

    invoke-direct {v1, v4, v2}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 483
    new-instance v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    const v2, 0x7f08018b

    const-string v4, "\u0414\u0435\u043d\u044c/\u041d\u043e\u0447\u044c"

    invoke-direct {v1, v4, v2}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 484
    new-instance v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    const v2, 0x7f0801cc

    const-string v4, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-direct {v1, v4, v2}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 485
    new-instance v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    const v2, 0x7f0801ba

    const-string v4, "\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u043f\u0430\u043d\u0435\u043b\u044c \u043f\u043b\u0435\u0435\u0440\u0430"

    invoke-direct {v1, v4, v2}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 486
    new-instance v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    const v2, 0x7f08016d

    const-string v4, "\u041f\u0430\u043d\u0435\u043b\u044c \u0441\u043a\u0440\u044b\u0442\u044c/\u043f\u043e\u043a\u0430\u0437\u0430\u0442\u044c"

    invoke-direct {v1, v4, v2}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 489
    new-instance v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    const-string v2, "\u0420\u0435\u0436\u0438\u043c"

    invoke-direct {v1, v3, v2}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;-><init>(ILjava/lang/String;)V

    .line 490
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    .line 491
    iget-object v2, v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    new-instance v3, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    const v4, 0x7f0801de

    const-string v5, "\u041f\u043b\u0435\u0435\u0440"

    invoke-direct {v3, v5, v4}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 492
    iget-object v2, v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    new-instance v3, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    const v4, 0x7f0801bf

    const-string v5, "C\u0442\u0440\u0430\u043d\u0438\u0446\u0430"

    invoke-direct {v3, v5, v4}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 493
    iget-object v2, v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    new-instance v3, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    const v4, 0x7f080185

    const-string v5, "\u0427\u0438\u0442\u0430\u0442\u044c"

    invoke-direct {v3, v5, v4}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 494
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 497
    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust;->recyclerview:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;

    invoke-direct {v2, p0, v0}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method private setBackground()V
    .locals 4

    .line 666
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "fon_listmix"

    const-string v2, "back_15"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 667
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FragmentZubri setBackground "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 669
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    const-string v3, "ing.galgaev.quran"

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 670
    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust;->baclLayout:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    return-void
.end method

.method private setListMargins(I)V
    .locals 2

    .line 281
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v1, 0x0

    .line 282
    invoke-virtual {v0, p1, v1, p1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 283
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private showCustAppBar()V
    .locals 2

    .line 1217
    iget-boolean v0, p0, Ling/galgaev/quran/Q_Naizust;->isResumedShowSuraName:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerZubriFace;->isPlayingNow()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1219
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->custAppBat:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    :cond_0
    return-void
.end method

.method private wordByWordIsON()V
    .locals 1

    const-string v0, "<br/>\u0418\u0441\u043f\u043e\u043b\u044c\u0437\u0443\u0439\u0442\u0435 <b>\u0442\u043e\u043b\u044c\u043a\u043e</b> \u0434\u043b\u044f \u043e\u0431\u043b\u0435\u0433\u0447\u0435\u043d\u0438\u044f \u0437\u0430\u0443\u0447\u0438\u0432\u0430\u043d\u0438\u044f \u0438\u043b\u0438 \u0443\u0432\u0435\u043b\u0438\u0447\u0435\u043d\u0438\u044f \u0441\u043b\u043e\u0432\u0430\u0440\u043d\u043e\u0433\u043e \u0437\u0430\u043f\u0430\u0441\u0430.<br/>"

    .line 976
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->showToast(Ljava/lang/String;)V

    return-void
.end method

.method private zagruz()V
    .locals 4

    .line 364
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "PWR_Player_ON"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/Q_Naizust;->isSuperpowered:Z

    .line 366
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "indent_text_group"

    const/16 v3, 0x1e

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_Naizust;->txtOtstup:I

    .line 367
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "colorDividerCentr"

    const v3, -0x1b1b1c

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_Naizust;->colorDividerC:I

    .line 368
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    const v2, -0x1b1b20

    const-string v3, "colorDividerLeft"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_Naizust;->colorDividerL:I

    .line 369
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "colorDividerRight"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_Naizust;->colorDividerR:I

    .line 370
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "heightDivider"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_Naizust;->heightDivider:I

    return-void
.end method


# virtual methods
.method public changeVisualCounter(I)V
    .locals 1

    .line 1441
    new-instance v0, Ling/galgaev/quran/Q_Naizust$10;

    invoke-direct {v0, p0, p1}, Ling/galgaev/quran/Q_Naizust$10;-><init>(Ling/galgaev/quran/Q_Naizust;I)V

    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public changeWordColor(IILandroid/text/SpannableStringBuilder;)V
    .locals 2

    .line 1254
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    sub-int v0, p1, v0

    .line 1261
    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getChildCount()I

    move-result v1

    if-ltz v0, :cond_4

    if-lt v0, v1, :cond_0

    goto :goto_1

    .line 1269
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz p3, :cond_1

    const p1, 0x7f09033a

    .line 1276
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mta/tehreer/widget/TLabel;

    .line 1277
    invoke-virtual {p1, p3}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    goto :goto_0

    :cond_1
    const p3, 0x7f0901a8

    .line 1280
    invoke-virtual {v0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/nex3z/flowlayout/FlowLayout;

    .line 1283
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->wordBoxOld:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 1284
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    .line 1286
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/nex3z/flowlayout/FlowLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_3

    const p2, 0x7f0803b4

    .line 1288
    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    .line 1290
    :cond_3
    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust;->wordBoxOld:Landroid/widget/RelativeLayout;

    :goto_0
    return-void

    :cond_4
    :goto_1
    const-string p1, "myLogs"

    const-string p2, "\u041d\u0443\u0436\u043d\u0430\u044f \u043f\u043e\u0437\u0438\u0446\u0438\u044f (Visual), \u0432\u043d\u0435 \u0432\u0438\u0434\u0438\u043c\u043e\u0441\u0442\u0438 \u044d\u043a\u0440\u0430\u043d\u0430."

    .line 1265
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public coloringListItem(I)V
    .locals 1

    .line 1299
    new-instance v0, Ling/galgaev/quran/Q_Naizust$7;

    invoke-direct {v0, p0, p1}, Ling/galgaev/quran/Q_Naizust$7;-><init>(Ling/galgaev/quran/Q_Naizust;I)V

    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getAyaNum()I
    .locals 1

    .line 661
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method getNewPlayer()Ling/galgaev/quran/intrface/PlayerZubriFace;
    .locals 3

    .line 352
    iget-boolean v0, p0, Ling/galgaev/quran/Q_Naizust;->isSuperpowered:Z

    if-eqz v0, :cond_0

    .line 354
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget v1, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    iget-object v2, p0, Ling/galgaev/quran/Q_Naizust;->counterLIST:Ljava/util/ArrayList;

    invoke-direct {v0, p0, p0, v1, v2}, Ling/galgaev/quran/common/PlayQuran_Zubri;-><init>(Landroidx/appcompat/app/AppCompatActivity;Ling/galgaev/quran/intrface/PlayerSyncUiFace;ILjava/util/ArrayList;)V

    return-object v0

    .line 356
    :cond_0
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget v1, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    iget-object v2, p0, Ling/galgaev/quran/Q_Naizust;->counterLIST:Ljava/util/ArrayList;

    invoke-direct {v0, p0, p0, v1, v2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;-><init>(Landroidx/appcompat/app/AppCompatActivity;Ling/galgaev/quran/intrface/PlayerSyncUiFace;ILjava/util/ArrayList;)V

    return-object v0
.end method

.method public getSuraNum()I
    .locals 1

    .line 657
    iget v0, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    return v0
.end method

.method public hideCustAppBar()V
    .locals 2

    .line 1209
    iget-boolean v0, p0, Ling/galgaev/quran/Q_Naizust;->isResumedShowSuraName:Z

    if-eqz v0, :cond_0

    .line 1210
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->custAppBat:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result v0

    mul-int/lit8 v0, v0, -0x1

    iput v0, p0, Ling/galgaev/quran/Q_Naizust;->custAppHight:I

    .line 1211
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->custAppBat:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Ling/galgaev/quran/Q_Naizust;->custAppHight:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    const/4 v0, 0x0

    .line 1212
    iput-boolean v0, p0, Ling/galgaev/quran/Q_Naizust;->isResumedShowSuraName:Z

    :cond_0
    return-void
.end method

.method public notifyDataSetChanged()V
    .locals 1

    .line 1240
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->adapter:Ling/galgaev/quran/adapters/QuranNaizustListAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 825
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->killZubriPlayer()V

    const/4 v0, 0x0

    .line 826
    iput-object v0, p0, Ling/galgaev/quran/Q_Naizust;->adapter:Ling/galgaev/quran/adapters/QuranNaizustListAdapter;

    .line 827
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 167
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "myLogs"

    const-string v1, "onCreate"

    .line 168
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const v1, 0x7f0c00d7

    .line 170
    invoke-virtual {p0, v1}, Ling/galgaev/quran/Q_Naizust;->setContentView(I)V

    .line 171
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/Q_Naizust;->fragManager:Landroidx/fragment/app/FragmentManager;

    .line 174
    sget-object v1, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->SNAME_WHITE_ADR:[I

    iput-object v1, p0, Ling/galgaev/quran/Q_Naizust;->snamePix:[I

    const v1, 0x7f090006

    .line 182
    invoke-virtual {p0, v1}, Ling/galgaev/quran/Q_Naizust;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/Q_Naizust;->baclLayout:Landroid/view/View;

    const v1, 0x7f0900c8

    .line 184
    invoke-virtual {p0, v1}, Ling/galgaev/quran/Q_Naizust;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Ling/galgaev/quran/Q_Naizust;->custAppBat:Landroid/widget/RelativeLayout;

    .line 185
    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust;->custAppBat:Landroid/widget/RelativeLayout;

    new-instance v2, Ling/galgaev/quran/Q_Naizust$1;

    invoke-direct {v2, p0}, Ling/galgaev/quran/Q_Naizust$1;-><init>(Ling/galgaev/quran/Q_Naizust;)V

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f090336

    .line 193
    invoke-virtual {p0, v1}, Ling/galgaev/quran/Q_Naizust;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Ling/galgaev/quran/Q_Naizust;->tvTitle:Landroid/widget/TextView;

    const v1, 0x7f090183

    .line 194
    invoke-virtual {p0, v1}, Ling/galgaev/quran/Q_Naizust;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Ling/galgaev/quran/Q_Naizust;->ivTitle:Landroid/widget/ImageView;

    .line 197
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x400

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setFlags(II)V

    const/4 v1, 0x0

    const-string v2, "pref_Quran_Zubri"

    .line 199
    invoke-virtual {p0, v2, v1}, Ling/galgaev/quran/Q_Naizust;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    .line 201
    iget-object v2, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "ScreenOnAlways"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 202
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x80

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    .line 205
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->perviiPuskCheck()V

    const-string v1, "perviiPuskCheck"

    .line 206
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 209
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->zagruz()V

    .line 212
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x1

    const-string v3, "nomerSuri"

    .line 213
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    const-string v3, "nomerAya"

    .line 214
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/Q_Naizust;->ayaNum:I

    if-eqz p1, :cond_1

    const-string v1, "saveSuraNum"

    .line 217
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 218
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    const-string v1, "saveAyaNum"

    .line 219
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/Q_Naizust;->ayaNum:I

    .line 220
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCreate \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 \u043f\u0440\u0438 \u043f\u043e\u0432\u043e\u0440\u043e\u0442\u0435 \u044d\u043a\u0440\u0430\u043d\u0430"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->killOtherPlayers()V

    .line 229
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->setBackground()V

    .line 231
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->ivTitle:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust;->snamePix:[I

    iget v3, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    sub-int/2addr v3, v2

    aget v1, v1, v3

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 232
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->tvTitle:Landroid/widget/TextView;

    invoke-static {p0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v1

    invoke-virtual {v1}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v1

    iget v3, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    sub-int/2addr v3, v2

    aget-object v1, v1, v3

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 234
    new-instance p1, Ling/galgaev/quran/dialog/DialogChooseRange;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogChooseRange;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust;->dlgRange:Landroidx/fragment/app/DialogFragment;

    .line 235
    new-instance p1, Ling/galgaev/quran/dialog/DialogMushaf;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogMushaf;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust;->dlgMushaf:Landroidx/fragment/app/DialogFragment;

    .line 237
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->createCounterList()V

    const p1, 0x7f0901b2

    .line 239
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_Naizust;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    .line 240
    iget p1, p0, Ling/galgaev/quran/Q_Naizust;->txtOtstup:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_Naizust;->setListMargins(I)V

    .line 241
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->lvDividerStyle()V

    const-string p1, "adapter"

    .line 244
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    new-instance p1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;

    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->counterLIST:Ljava/util/ArrayList;

    iget v1, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    invoke-direct {p1, p0, v0, v1}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;I)V

    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust;->adapter:Ling/galgaev/quran/adapters/QuranNaizustListAdapter;

    .line 248
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->checkPermissonsForPlay()V

    .line 249
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->chekPlayerInst()V

    .line 252
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->adapter:Ling/galgaev/quran/adapters/QuranNaizustListAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 253
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 254
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->itemListener:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 255
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->itemLongListener:Landroid/widget/AdapterView$OnItemLongClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 257
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    iget v0, p0, Ling/galgaev/quran/Q_Naizust;->ayaNum:I

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelection(I)V

    .line 267
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->exists_PNG_path()Z

    .line 270
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->playerPanelInit()V

    .line 272
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->bokovayaPanel()V

    .line 273
    new-instance p1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust;->dlgPowerFX:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    .line 275
    iget p1, p0, Ling/galgaev/quran/Q_Naizust;->ayaNum:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_Naizust;->perviiPusk(I)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 858
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 860
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    const-string v0, "myLogs"

    const-string v1, "Q_Naizust onDestroy"

    .line 861
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 847
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->saveLastSuraAyaNum()V

    .line 848
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    const-string v0, "myLogs"

    const-string v1, "Q_Naizust onPause"

    .line 849
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    .line 136
    aget p2, p3, p1

    if-nez p2, :cond_0

    goto :goto_0

    .line 139
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-string p3, "\u041d\u0435\u0442 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u044f \u043d\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u0444\u0430\u0439\u043b\u0430, \u0410\u0443\u0434\u0438\u043e \u043d\u0435 \u043c\u043e\u0436\u0435\u0442 \u0431\u044b\u0442\u044c \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u043e"

    invoke-static {p2, p3, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 142
    :cond_1
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 836
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 837
    iget-boolean v0, p0, Ling/galgaev/quran/Q_Naizust;->isSuperpowered:Z

    if-eqz v0, :cond_0

    .line 838
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->player_Zubri:Ling/galgaev/quran/intrface/PlayerZubriFace;

    if-nez v0, :cond_0

    .line 839
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getNewPlayer()Ling/galgaev/quran/intrface/PlayerZubriFace;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    .line 840
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    iput-object v1, v0, Ling/galgaev/quran/MyApp;->player_Zubri:Ling/galgaev/quran/intrface/PlayerZubriFace;

    :cond_0
    const/4 v0, 0x1

    .line 842
    iput-boolean v0, p0, Ling/galgaev/quran/Q_Naizust;->isResumedShowSuraName:Z

    const-string v0, "myLogs"

    const-string v1, "Q_Naizust onResume"

    .line 843
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 406
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 407
    iget v0, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    const-string v1, "saveSuraNum"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 408
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    const-string v1, "saveAyaNum"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "myLogs"

    const-string v0, "onSaveInstanceState"

    .line 410
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 0

    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0

    .line 1042
    new-instance p2, Ling/galgaev/quran/Q_Naizust$6;

    invoke-direct {p2, p0}, Ling/galgaev/quran/Q_Naizust$6;-><init>(Ling/galgaev/quran/Q_Naizust;)V

    invoke-virtual {p1, p2}, Landroid/widget/AbsListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 6

    .line 893
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Frag NAIZUST pref "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "lastSura"

    .line 894
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "lastAya"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    const-string v1, "SelectedChtecInterval"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "indent_text_group"

    .line 898
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 899
    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_Naizust;->setListMargins(I)V

    return-void

    :cond_1
    const-string v0, "slowdownTempo"

    .line 903
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 904
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    const/4 v2, 0x0

    invoke-interface {p1, p2, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    invoke-interface {v0, v2}, Ling/galgaev/quran/intrface/PlayerZubriFace;->setNewValueTempo(F)V

    :cond_2
    const-string v0, "TransVisibilityChb"

    .line 908
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 909
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->transliterationIsON()V

    :cond_3
    const-string v0, "Choose_Quran_text"

    .line 912
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 913
    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sget-object v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 916
    iget-object v2, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    if-eqz v2, :cond_4

    .line 917
    invoke-interface {v2}, Ling/galgaev/quran/intrface/PlayerZubriFace;->setStopPlayer()V

    :cond_4
    const-string v2, "SecondMPanel"

    .line 921
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 922
    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 923
    iget-object v3, p0, Ling/galgaev/quran/Q_Naizust;->bottomSheetLayout:Landroid/widget/LinearLayout;

    const/16 v4, 0x8

    if-eqz v2, :cond_5

    const/16 v5, 0x8

    goto :goto_0

    :cond_5
    const/4 v5, 0x0

    :goto_0
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 924
    iget-object v3, p0, Ling/galgaev/quran/Q_Naizust;->secPanel:Landroid/widget/RelativeLayout;

    if-eqz v2, :cond_6

    const/4 v4, 0x0

    :cond_6
    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    if-eqz v2, :cond_7

    .line 927
    iget-object v2, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    if-eqz v2, :cond_8

    .line 928
    invoke-interface {v2}, Ling/galgaev/quran/intrface/PlayerZubriFace;->setSecondPlayer()V

    goto :goto_1

    .line 931
    :cond_7
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->setPanelFull()V

    .line 932
    iget-object v2, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    if-eqz v2, :cond_8

    .line 933
    invoke-interface {v2}, Ling/galgaev/quran/intrface/PlayerZubriFace;->setFirstPlayer()V

    :cond_8
    :goto_1
    const-string v2, "ScreenOnAlways"

    .line 938
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 939
    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    const/16 p2, 0x80

    if-eqz p1, :cond_9

    .line 943
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/Window;->addFlags(I)V

    goto :goto_2

    .line 945
    :cond_9
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/Window;->clearFlags(I)V

    :goto_2
    return-void

    .line 949
    :cond_a
    iget-object v2, p0, Ling/galgaev/quran/Q_Naizust;->adapter:Ling/galgaev/quran/adapters/QuranNaizustListAdapter;

    if-eqz v2, :cond_b

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "Choose_Perevod"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    const-string v2, "Choose_Tafsir"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    if-eqz v0, :cond_b

    .line 950
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->adapter:Ling/galgaev/quran/adapters/QuranNaizustListAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->changeVISIBILITY()V

    .line 951
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->adapter:Ling/galgaev/quran/adapters/QuranNaizustListAdapter;

    iget v2, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    invoke-virtual {v0, v2}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->getSuraFromResourcesToString(I)V

    :cond_b
    const-string v0, "fon_listmix"

    .line 955
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_c

    .line 956
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->setBackground()V

    :cond_c
    const-string p2, "Group_Loading"

    .line 960
    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_d

    return-void

    .line 964
    :cond_d
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->refresh_list_View()V

    .line 965
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->lvDividerStyle()V

    .line 967
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    if-eqz p1, :cond_e

    .line 968
    invoke-interface {p1}, Ling/galgaev/quran/intrface/PlayerZubriFace;->sPrefLoad()V

    .line 970
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    invoke-interface {p1}, Ling/galgaev/quran/intrface/PlayerZubriFace;->karetkaVisible_ON_OFF()V

    :cond_e
    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 831
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    const-string v0, "myLogs"

    const-string v1, "Q_Naizust onStart"

    .line 832
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 853
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    const-string v0, "myLogs"

    const-string v1, "Q_Naizust onStop"

    .line 854
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public perehodSura(II)V
    .locals 1

    const-string p2, "myLogs"

    const-string v0, "Q_NAIZUST  \u041f\u0415\u0420\u0415\u0425\u041e\u0414"

    .line 1002
    invoke-static {p2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1004
    iput p1, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    .line 1006
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->hideCustAppBar()V

    .line 1007
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->ivTitle:Landroid/widget/ImageView;

    iget-object p2, p0, Ling/galgaev/quran/Q_Naizust;->snamePix:[I

    iget v0, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    add-int/lit8 v0, v0, -0x1

    aget p2, p2, v0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1008
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->tvTitle:Landroid/widget/TextView;

    invoke-static {p0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p2

    invoke-virtual {p2}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object p2

    iget v0, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    add-int/lit8 v0, v0, -0x1

    aget-object p2, p2, v0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1009
    invoke-direct {p0}, Ling/galgaev/quran/Q_Naizust;->showCustAppBar()V

    .line 1012
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    new-instance p2, Ling/galgaev/quran/Q_Naizust$5;

    invoke-direct {p2, p0}, Ling/galgaev/quran/Q_Naizust$5;-><init>(Ling/galgaev/quran/Q_Naizust;)V

    invoke-virtual {p1, p2}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public rangeSelected(III)V
    .locals 1

    .line 866
    iget-object p3, p0, Ling/galgaev/quran/Q_Naizust;->play:Ling/galgaev/quran/intrface/PlayerZubriFace;

    iget v0, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    invoke-interface {p3, v0, p1, p2}, Ling/galgaev/quran/intrface/PlayerZubriFace;->setRange(III)V

    .line 867
    iget-object p2, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p2, p1}, Landroid/widget/ListView;->setSelection(I)V

    return-void
.end method

.method public refreshAllCountersUI()V
    .locals 1

    .line 1485
    new-instance v0, Ling/galgaev/quran/Q_Naizust$11;

    invoke-direct {v0, p0}, Ling/galgaev/quran/Q_Naizust$11;-><init>(Ling/galgaev/quran/Q_Naizust;)V

    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public refresh_list_View()V
    .locals 2

    .line 989
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_Naizust;->state:Landroid/os/Parcelable;

    .line 991
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->adapter:Ling/galgaev/quran/adapters/QuranNaizustListAdapter;

    if-eqz v0, :cond_0

    .line 992
    invoke-virtual {v0}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->changeVISIBILITY()V

    .line 994
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust;->adapter:Ling/galgaev/quran/adapters/QuranNaizustListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 997
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust;->state:Landroid/os/Parcelable;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void
.end method

.method public removeColorListItem(ILandroid/text/SpannableStringBuilder;)V
    .locals 1

    .line 1367
    new-instance v0, Ling/galgaev/quran/Q_Naizust$9;

    invoke-direct {v0, p0, p1, p2}, Ling/galgaev/quran/Q_Naizust$9;-><init>(Ling/galgaev/quran/Q_Naizust;ILandroid/text/SpannableStringBuilder;)V

    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public resetAllListUI()V
    .locals 0

    return-void
.end method

.method public restoreCounter(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1227
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust;->counterLIST:Ljava/util/ArrayList;

    .line 1229
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->adapter:Ling/galgaev/quran/adapters/QuranNaizustListAdapter;

    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->counterLIST:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->setCounter(Ljava/util/ArrayList;)V

    return-void
.end method

.method public saveLastSuraAyaNum()V
    .locals 3

    const-string v0, "myLogs"

    const-string v1, "FragmentZubri saveSuraAyaNum"

    .line 871
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 873
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 874
    iget v1, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    const-string v2, "lastSura"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 875
    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v1

    const-string v2, "lastAya"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 877
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 879
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_QuranMode"

    const-string v2, "pref_Quran_Zubri"

    .line 880
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget v1, p0, Ling/galgaev/quran/Q_Naizust;->suraNum:I

    const-string v2, "lastSuraInQuranMode"

    .line 881
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public scrolLV(I)V
    .locals 2

    .line 1523
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->lvMain:Landroid/widget/ListView;

    new-instance v1, Ling/galgaev/quran/Q_Naizust$12;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/Q_Naizust$12;-><init>(Ling/galgaev/quran/Q_Naizust;I)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setCounterInTextView(Landroid/widget/TextView;I)V
    .locals 3

    .line 1507
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->counterLIST:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v0

    .line 1508
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041c\u0435\u043d\u044f\u0435\u043c \u043a\u043e\u0443\u043d\u0442\u0435\u0440(UI) \u0430\u044f\u0442\u0430 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", \u043d\u0430 \u0437\u043d\u0430\u0447\u0435\u043d\u0438\u0435 "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "myLogs"

    invoke-static {v1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-lez v0, :cond_1

    const/4 p2, 0x0

    .line 1510
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    const p2, 0x1869f

    if-lt v0, p2, :cond_0

    const-string p2, "\u221e"

    .line 1512
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1514
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_1
    const/16 p2, 0x8

    .line 1516
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public setGreyBackAllListItems()V
    .locals 1

    .line 1342
    new-instance v0, Ling/galgaev/quran/Q_Naizust$8;

    invoke-direct {v0, p0}, Ling/galgaev/quran/Q_Naizust$8;-><init>(Ling/galgaev/quran/Q_Naizust;)V

    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setPanelFull()V
    .locals 2

    .line 700
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->mBottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    if-eqz v0, :cond_0

    const/4 v1, 0x3

    .line 701
    invoke-virtual {v0, v1}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V

    :cond_0
    return-void
.end method

.method public setPanelHidden()V
    .locals 2

    .line 706
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->mBottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V

    return-void
.end method

.method public setPanelNormal()V
    .locals 2

    .line 695
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->mBottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V

    return-void
.end method

.method public setPanel_Down()V
    .locals 2

    .line 717
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->mBottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    invoke-virtual {v0}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getState()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 718
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->setPanelNormal()V

    goto :goto_0

    .line 720
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->setPanelHidden()V

    .line 722
    :goto_0
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->hideCustAppBar()V

    return-void
.end method

.method public setPanel_Hide_Unhide()V
    .locals 2

    .line 710
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->mBottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    invoke-virtual {v0}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getState()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    .line 711
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->setPanelFull()V

    goto :goto_0

    .line 713
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->setPanelHidden()V

    :goto_0
    return-void
.end method

.method public setPlayingAyaNow(I)V
    .locals 1

    .line 1234
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->adapter:Ling/galgaev/quran/adapters/QuranNaizustListAdapter;

    if-eqz v0, :cond_0

    .line 1235
    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->setPlayingAyaNow(I)V

    :cond_0
    return-void
.end method

.method public setWordIndx(II)V
    .locals 1

    .line 1245
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->adapter:Ling/galgaev/quran/adapters/QuranNaizustListAdapter;

    invoke-virtual {v0, p1, p2}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->setWordIndx(II)V

    return-void
.end method

.method public showChteciMenu()V
    .locals 3

    .line 796
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 797
    const-class v1, Ling/galgaev/quran/activity/AudioDlg_Activity;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "otKogoPrishel"

    const-string v2, "pref_Quran_Zubri"

    .line 798
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 799
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public showDialogMushaf(Ljava/lang/String;)V
    .locals 3

    .line 804
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "otKogoPrishel"

    const-string v2, "pref_Quran_Zubri"

    .line 805
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "whatext"

    .line 806
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 807
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->dlgMushaf:Landroidx/fragment/app/DialogFragment;

    invoke-virtual {p1, v0}, Landroidx/fragment/app/DialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 808
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust;->dlgMushaf:Landroidx/fragment/app/DialogFragment;

    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    const-string v1, "dlgMushaf"

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method public showDialogRange()V
    .locals 3

    .line 774
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 775
    iget v1, p0, Ling/galgaev/quran/Q_Naizust;->sumAyaInSura:I

    const-string v2, "all_lenght"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 776
    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust;->dlgRange:Landroidx/fragment/app/DialogFragment;

    invoke-virtual {v1, v0}, Landroidx/fragment/app/DialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 777
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->dlgRange:Landroidx/fragment/app/DialogFragment;

    invoke-virtual {p0}, Ling/galgaev/quran/Q_Naizust;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    const-string v2, "dlgRange"

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method public showPowerFXdialog()V
    .locals 3

    .line 788
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 789
    const-class v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "otKogoPrishel"

    const-string v2, "pref_Quran_Zubri"

    .line 790
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 791
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public showRightPanel()V
    .locals 2

    .line 727
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const v1, 0x800003

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(I)V

    return-void
.end method

.method public showToast(Ljava/lang/String;)V
    .locals 3

    .line 812
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    const/16 v1, 0x30

    const/16 v2, 0x64

    invoke-direct {v0, p0, p1, v1, v2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void
.end method

.method transliterationIsON()V
    .locals 3

    .line 980
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "TransVisibilityChb"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "<br/><big>\u041c\u0443\u0441\u0443\u043b\u044c\u043c\u0430\u043d\u0438\u043d,<br/><big>\u0418\u0437\u0443\u0447\u0430\u0439 \u0422\u0410\u0414\u0416\u0412\u0418\u0414!!!</big></big><br/> <a href=\"http://www.madaris.ru\">madaris.ru</a> <br/><br/>\u041d\u0435\u0436\u0435\u043b\u0430\u0442\u0435\u043b\u044c\u043d\u043e \u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u044c\u0441\u044f \u0422\u0440\u0430\u043d\u0441\u043b\u0438\u0442\u0435\u0440\u0430\u0446\u0438\u0435\u0439!<br/>"

    .line 982
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_Naizust;->showToast(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public wordBoxClear()V
    .locals 2

    .line 1478
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust;->wordBoxOld:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 1479
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    :cond_0
    return-void
.end method
