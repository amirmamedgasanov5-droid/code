.class public Ling/galgaev/quran/Q_ListMiX;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Q_ListMiX.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Ling/galgaev/quran/dialog/DialogGoTo$onSomeEventListener;
.implements Landroid/view/View$OnClickListener;
.implements Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;
.implements Ling/galgaev/quran/dialog/DialogChooseRange$OnRangeSelectedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/Q_ListMiX$DrawerItemClickListener;,
        Ling/galgaev/quran/Q_ListMiX$ViewHolder;,
        Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;
    }
.end annotation


# static fields
.field static final DVOETOCHIE:Ljava/lang/String; = ":"

.field static final DVOETOCHIE_AR:Ljava/lang/String; = " \u066d "

.field static final PACKAGENAME:Ljava/lang/String; = "ing.galgaev.quran"

.field static final PNG:Ljava/lang/String; = ".png"

.field public static final PREF_LISTMiX:Ljava/lang/String; = "ing.galgaev.quran_preferences"

.field public static final RANGE_COPY:I = 0x2

.field public static final RANGE_PIC:I = 0x3

.field public static final RANGE_SHARE:I = 0x1

.field private static final REQUEST_EXTERNAL_STORAGE_RESULT:I = 0x3

.field static final RES_ARRAY:Ljava/lang/String; = "array"

.field static final SHOW_OTHER_ACTIVITY_From:I = 0x37

.field static final TAG:Ljava/lang/String; = "myLogs"

.field static final TOCHKI_tri:Ljava/lang/String; = "..."

.field static final UNDERSCORE:Ljava/lang/String; = "_"

.field public static final idArabic:I = 0x7f09033a

.field public static final imenaFULL:[Ljava/lang/String;

.field public static final imenaSHORT:[Ljava/lang/String;

.field static ssilkaToch:Landroid/view/View$OnTouchListener;

.field public static ssilkaTochTL:Landroid/view/View$OnTouchListener;


# instance fields
.field ArabInCentre:I

.field ArabReshape:Ljava/lang/Boolean;

.field ArabVisibility:Ljava/lang/Boolean;

.field Arabic:[Ljava/lang/String;

.field final CENTRE_POS:I

.field NomerSuri:Ljava/lang/String;

.field NumeratorInCentre:I

.field PerevodInCentre:I

.field PerevodVisibility:Ljava/lang/Boolean;

.field final RIGHT_POS:I

.field RUS:[Ljava/lang/String;

.field Tafsir:[Ljava/lang/String;

.field TafsirInCentre:I

.field TafsirVisibility:Ljava/lang/Boolean;

.field private audioTextPlayer:I

.field ayaColor:Landroid/view/View;

.field aya_leftPanel:[Ljava/lang/String;

.field bold_italicArabic:I

.field bold_italicNumerator:I

.field bold_italicPerevod:I

.field bold_italicTafsir:I

.field private bold_italic_ON:Z

.field colorArabic:I

.field private colorDividerC:I

.field private colorDividerL:I

.field private colorDividerR:I

.field colorNum:I

.field colorPerevod:I

.field colorTafsir:I

.field dlgGoTo:Landroidx/appcompat/app/AppCompatDialogFragment;

.field dlgMushaf:Landroidx/appcompat/app/AppCompatDialogFragment;

.field dlgSaveStar:Landroidx/appcompat/app/AppCompatDialogFragment;

.field dlgShareRange:Landroidx/appcompat/app/AppCompatDialogFragment;

.field dynamicTheme:Z

.field effadapter:Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;

.field fabs:Ling/galgaev/quran/common/FABS_Common;

.field public fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

.field fragManager:Landroidx/fragment/app/FragmentManager;

.field private heightDivider:I

.field holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

.field private idFontTL:I

.field intervalArabic:F

.field intervalPerevod:F

.field intervalTafsir:F

.field isCrutimUp:Z

.field private isEveryWord:Z

.field private isEveryWordTranslate:Z

.field isFastDoubleTap:Z

.field private isFastScrollerOn:Z

.field private isFirstTouch:Z

.field private isMovingDetectCount:I

.field private isShowOther:Z

.field private isSilkaIzDrugihKnig:Z

.field private isSledovat_chtec:Z

.field private isTwoFingersON:Z

.field itemListener:Landroid/widget/AdapterView$OnItemClickListener;

.field itemLongListener:Landroid/widget/AdapterView$OnItemLongClickListener;

.field private krutim:Z

.field private lastAyaNum:I

.field lastFingers_Y:F

.field linLay_base:Landroid/widget/LinearLayout;

.field private link:Z

.field lis:F

.field lvMain:Landroid/widget/ListView;

.field public mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

.field mDrawerCustomList:Landroid/widget/ListView;

.field private mInflater:Landroid/view/LayoutInflater;

.field myHandler:Landroid/os/Handler;

.field myRunnable:Ljava/lang/Runnable;

.field nightRead:Z

.field nomerSuriInt:I

.field numeratorDigits:Ljava/lang/Boolean;

.field private perevodNeedTochListner:Z

.field private playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

.field private playerPosAya:I

.field pngVisibility:Ljava/lang/Boolean;

.field podkrashivat_chitaemoe:Z

.field propuskTochChangeFontSize:I

.field public recyclerview:Landroidx/recyclerview/widget/RecyclerView;

.field private resInst:Ling/galgaev/quran/common/KoranResInst;

.field rzmArabic:I

.field rzmNum:I

.field rzmPerevod:I

.field rzmTafsir:I

.field private screenOn:Z

.field shriftArabic:Landroid/graphics/Typeface;

.field shriftNum:Landroid/graphics/Typeface;

.field shriftPerevod:Landroid/graphics/Typeface;

.field shriftTafsir:Landroid/graphics/Typeface;

.field sp_Menu:Landroid/content/SharedPreferences;

.field private start_Y:F

.field state:Landroid/os/Parcelable;

.field private thIsActivityVISIBLE:Z

.field toggle:Landroidx/appcompat/app/ActionBarDrawerToggle;

.field toolbar:Landroidx/appcompat/widget/Toolbar;

.field tvBokovoiHeader:Landroid/widget/TextView;

.field private txtOtstup:I

.field vaiQURANdirPNG:Ljava/lang/String;

.field verMushaf:Ljava/lang/String;

.field verPerevod:Ljava/lang/String;

.field verTafsir:Ljava/lang/String;

.field words:Ling/galgaev/quran/common/WordByWordTahrir;

.field private wordsMushafVer:I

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

    const-string v5, "\u0422\u0430\u0444\u0441\u0438\u0440"

    aput-object v5, v1, v4

    .line 175
    sput-object v1, Ling/galgaev/quran/Q_ListMiX;->imenaSHORT:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u041a\u043e\u0440\u0430\u043d"

    aput-object v1, v0, v2

    const-string v1, "\u0421\u043c\u044b\u0441\u043b\u043e\u0432\u043e\u0439 \u043f\u0435\u0440\u0435\u0432\u043e\u0434"

    aput-object v1, v0, v3

    const-string v1, "\u0422\u043e\u043b\u043a\u043e\u0432\u0430\u043d\u0438\u0435"

    aput-object v1, v0, v4

    .line 176
    sput-object v0, Ling/galgaev/quran/Q_ListMiX;->imenaFULL:[Ljava/lang/String;

    .line 535
    new-instance v0, Ling/galgaev/quran/Q_ListMiX$1;

    invoke-direct {v0}, Ling/galgaev/quran/Q_ListMiX$1;-><init>()V

    sput-object v0, Ling/galgaev/quran/Q_ListMiX;->ssilkaTochTL:Landroid/view/View$OnTouchListener;

    .line 578
    new-instance v0, Ling/galgaev/quran/Q_ListMiX$2;

    invoke-direct {v0}, Ling/galgaev/quran/Q_ListMiX$2;-><init>()V

    sput-object v0, Ling/galgaev/quran/Q_ListMiX;->ssilkaToch:Landroid/view/View$OnTouchListener;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 114
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 126
    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->thIsActivityVISIBLE:Z

    const/4 v1, 0x1

    .line 152
    iput v1, p0, Ling/galgaev/quran/Q_ListMiX;->CENTRE_POS:I

    const/4 v2, 0x2

    iput v2, p0, Ling/galgaev/quran/Q_ListMiX;->RIGHT_POS:I

    .line 169
    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->krutim:Z

    iput-boolean v1, p0, Ling/galgaev/quran/Q_ListMiX;->perevodNeedTochListner:Z

    const/4 v2, -0x1

    .line 182
    iput v2, p0, Ling/galgaev/quran/Q_ListMiX;->audioTextPlayer:I

    const/high16 v2, -0x40800000    # -1.0f

    .line 679
    iput v2, p0, Ling/galgaev/quran/Q_ListMiX;->start_Y:F

    iput v2, p0, Ling/galgaev/quran/Q_ListMiX;->y:F

    .line 680
    iput-boolean v1, p0, Ling/galgaev/quran/Q_ListMiX;->isFirstTouch:Z

    .line 682
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->myHandler:Landroid/os/Handler;

    .line 683
    new-instance v1, Ling/galgaev/quran/Q_ListMiX$3;

    invoke-direct {v1, p0}, Ling/galgaev/quran/Q_ListMiX$3;-><init>(Ling/galgaev/quran/Q_ListMiX;)V

    iput-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->myRunnable:Ljava/lang/Runnable;

    .line 1581
    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->isFastDoubleTap:Z

    .line 1582
    new-instance v0, Ling/galgaev/quran/Q_ListMiX$8;

    invoke-direct {v0, p0}, Ling/galgaev/quran/Q_ListMiX$8;-><init>(Ling/galgaev/quran/Q_ListMiX;)V

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->itemListener:Landroid/widget/AdapterView$OnItemClickListener;

    .line 1607
    new-instance v0, Ling/galgaev/quran/Q_ListMiX$9;

    invoke-direct {v0, p0}, Ling/galgaev/quran/Q_ListMiX$9;-><init>(Ling/galgaev/quran/Q_ListMiX;)V

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->itemLongListener:Landroid/widget/AdapterView$OnItemLongClickListener;

    return-void
.end method

.method private _____________________________________()V
    .locals 0

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/Q_ListMiX;)Landroid/view/LayoutInflater;
    .locals 0

    .line 114
    iget-object p0, p0, Ling/galgaev/quran/Q_ListMiX;->mInflater:Landroid/view/LayoutInflater;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/Q_ListMiX;)I
    .locals 0

    .line 114
    iget p0, p0, Ling/galgaev/quran/Q_ListMiX;->idFontTL:I

    return p0
.end method

.method static synthetic access$1000(Ling/galgaev/quran/Q_ListMiX;)I
    .locals 0

    .line 114
    iget p0, p0, Ling/galgaev/quran/Q_ListMiX;->wordsMushafVer:I

    return p0
.end method

.method static synthetic access$1100(Ling/galgaev/quran/Q_ListMiX;Ling/galgaev/quran/Q_ListMiX$ViewHolder;I)V
    .locals 0

    .line 114
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/Q_ListMiX;->krasimFonColorView(Ling/galgaev/quran/Q_ListMiX$ViewHolder;I)V

    return-void
.end method

.method static synthetic access$1202(Ling/galgaev/quran/Q_ListMiX;I)I
    .locals 0

    .line 114
    iput p1, p0, Ling/galgaev/quran/Q_ListMiX;->isMovingDetectCount:I

    return p1
.end method

.method static synthetic access$1204(Ling/galgaev/quran/Q_ListMiX;)I
    .locals 1

    .line 114
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->isMovingDetectCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->isMovingDetectCount:I

    return v0
.end method

.method static synthetic access$1300(Ling/galgaev/quran/Q_ListMiX;)F
    .locals 0

    .line 114
    iget p0, p0, Ling/galgaev/quran/Q_ListMiX;->y:F

    return p0
.end method

.method static synthetic access$1302(Ling/galgaev/quran/Q_ListMiX;F)F
    .locals 0

    .line 114
    iput p1, p0, Ling/galgaev/quran/Q_ListMiX;->y:F

    return p1
.end method

.method static synthetic access$1400(Ling/galgaev/quran/Q_ListMiX;)Z
    .locals 0

    .line 114
    iget-boolean p0, p0, Ling/galgaev/quran/Q_ListMiX;->isFirstTouch:Z

    return p0
.end method

.method static synthetic access$1402(Ling/galgaev/quran/Q_ListMiX;Z)Z
    .locals 0

    .line 114
    iput-boolean p1, p0, Ling/galgaev/quran/Q_ListMiX;->isFirstTouch:Z

    return p1
.end method

.method static synthetic access$1500(Ling/galgaev/quran/Q_ListMiX;)F
    .locals 0

    .line 114
    iget p0, p0, Ling/galgaev/quran/Q_ListMiX;->start_Y:F

    return p0
.end method

.method static synthetic access$1502(Ling/galgaev/quran/Q_ListMiX;F)F
    .locals 0

    .line 114
    iput p1, p0, Ling/galgaev/quran/Q_ListMiX;->start_Y:F

    return p1
.end method

.method static synthetic access$1600(Ling/galgaev/quran/Q_ListMiX;)Z
    .locals 0

    .line 114
    iget-boolean p0, p0, Ling/galgaev/quran/Q_ListMiX;->isTwoFingersON:Z

    return p0
.end method

.method static synthetic access$1700(Ling/galgaev/quran/Q_ListMiX;F)V
    .locals 0

    .line 114
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->fontSizeChange(F)V

    return-void
.end method

.method static synthetic access$1800(Ling/galgaev/quran/Q_ListMiX;)V
    .locals 0

    .line 114
    invoke-direct {p0}, Ling/galgaev/quran/Q_ListMiX;->crutimUpActions()V

    return-void
.end method

.method static synthetic access$1900(Ling/galgaev/quran/Q_ListMiX;)V
    .locals 0

    .line 114
    invoke-direct {p0}, Ling/galgaev/quran/Q_ListMiX;->crutimDownActions()V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/Q_ListMiX;Landroid/widget/TextView;Landroid/graphics/Typeface;I)V
    .locals 0

    .line 114
    invoke-direct {p0, p1, p2, p3}, Ling/galgaev/quran/Q_ListMiX;->setTypeFace_Style(Landroid/widget/TextView;Landroid/graphics/Typeface;I)V

    return-void
.end method

.method static synthetic access$2000(Ling/galgaev/quran/Q_ListMiX;)V
    .locals 0

    .line 114
    invoke-direct {p0}, Ling/galgaev/quran/Q_ListMiX;->setNewTextCustomBokovoiHeader()V

    return-void
.end method

.method static synthetic access$2200(Ling/galgaev/quran/Q_ListMiX;Landroid/view/View;I)V
    .locals 0

    .line 114
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/Q_ListMiX;->selectItem_DrawerLayout(Landroid/view/View;I)V

    return-void
.end method

.method static synthetic access$2302(Ling/galgaev/quran/Q_ListMiX;I)I
    .locals 0

    .line 114
    iput p1, p0, Ling/galgaev/quran/Q_ListMiX;->audioTextPlayer:I

    return p1
.end method

.method static synthetic access$2402(Ling/galgaev/quran/Q_ListMiX;I)I
    .locals 0

    .line 114
    iput p1, p0, Ling/galgaev/quran/Q_ListMiX;->playerPosAya:I

    return p1
.end method

.method static synthetic access$2500(Ling/galgaev/quran/Q_ListMiX;)Ling/galgaev/quran/common/PlayQuran_ListMiX;
    .locals 0

    .line 114
    iget-object p0, p0, Ling/galgaev/quran/Q_ListMiX;->playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    return-object p0
.end method

.method static synthetic access$2600(Ling/galgaev/quran/Q_ListMiX;)Z
    .locals 0

    .line 114
    iget-boolean p0, p0, Ling/galgaev/quran/Q_ListMiX;->isShowOther:Z

    return p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/Q_ListMiX;)Z
    .locals 0

    .line 114
    iget-boolean p0, p0, Ling/galgaev/quran/Q_ListMiX;->bold_italic_ON:Z

    return p0
.end method

.method static synthetic access$400(Ling/galgaev/quran/Q_ListMiX;)Z
    .locals 0

    .line 114
    iget-boolean p0, p0, Ling/galgaev/quran/Q_ListMiX;->perevodNeedTochListner:Z

    return p0
.end method

.method static synthetic access$500(Ling/galgaev/quran/Q_ListMiX;)Z
    .locals 0

    .line 114
    iget-boolean p0, p0, Ling/galgaev/quran/Q_ListMiX;->link:Z

    return p0
.end method

.method static synthetic access$600(Ling/galgaev/quran/Q_ListMiX;)Z
    .locals 0

    .line 114
    iget-boolean p0, p0, Ling/galgaev/quran/Q_ListMiX;->krutim:Z

    return p0
.end method

.method static synthetic access$700(Ling/galgaev/quran/Q_ListMiX;I)Landroid/graphics/Bitmap;
    .locals 0

    .line 114
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->makeBitmap(I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Ling/galgaev/quran/Q_ListMiX;Landroid/view/View;I)V
    .locals 0

    .line 114
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/Q_ListMiX;->zateretFonTextView(Landroid/view/View;I)V

    return-void
.end method

.method static synthetic access$900(Ling/galgaev/quran/Q_ListMiX;)Z
    .locals 0

    .line 114
    iget-boolean p0, p0, Ling/galgaev/quran/Q_ListMiX;->isEveryWord:Z

    return p0
.end method

.method private bokovayaPanel()V
    .locals 8

    .line 1181
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0334a4

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->aya_leftPanel:[Ljava/lang/String;

    const v0, 0x7f0900d7

    .line 1183
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_ListMiX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/drawerlayout/widget/DrawerLayout;

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 1186
    new-instance v0, Ling/galgaev/quran/Q_ListMiX$5;

    iget-object v4, p0, Ling/galgaev/quran/Q_ListMiX;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX;->toolbar:Landroidx/appcompat/widget/Toolbar;

    const v6, 0x7f1000fa

    const v7, 0x7f1000f9

    move-object v1, v0

    move-object v2, p0

    move-object v3, p0

    invoke-direct/range {v1 .. v7}, Ling/galgaev/quran/Q_ListMiX$5;-><init>(Ling/galgaev/quran/Q_ListMiX;Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;Landroidx/appcompat/widget/Toolbar;II)V

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->toggle:Landroidx/appcompat/app/ActionBarDrawerToggle;

    .line 1200
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->toggle:Landroidx/appcompat/app/ActionBarDrawerToggle;

    invoke-virtual {v0}, Landroidx/appcompat/app/ActionBarDrawerToggle;->syncState()V

    .line 1206
    invoke-direct {p0}, Ling/galgaev/quran/Q_ListMiX;->custumBokovoiLeftListView()V

    .line 1207
    invoke-direct {p0}, Ling/galgaev/quran/Q_ListMiX;->custumBokovoiRightListView()V

    return-void
.end method

.method private checkPermissons()V
    .locals 4

    .line 2369
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_2

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 2370
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 2373
    :cond_0
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_ListMiX;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 2374
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getApplicationContext()Landroid/content/Context;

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

    .line 2377
    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/Q_ListMiX;->requestPermissions([Ljava/lang/String;I)V

    :cond_2
    :goto_0
    return-void
.end method

.method private static checkSuraNumber(II)I
    .locals 0

    return p1
.end method

.method private colorOneTextView(Landroid/view/View;Landroid/view/View;I)V
    .locals 0

    .line 2466
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->resetTextViewBackground(Landroid/view/View;)V

    .line 2468
    invoke-virtual {p2, p3}, Landroid/view/View;->setBackgroundResource(I)V

    return-void
.end method

.method private crutimDownActions()V
    .locals 1

    .line 969
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->fabs:Ling/galgaev/quran/common/FABS_Common;

    invoke-virtual {v0}, Ling/galgaev/quran/common/FABS_Common;->scrollShow()V

    return-void
.end method

.method private crutimUpActions()V
    .locals 1

    .line 943
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->fabs:Ling/galgaev/quran/common/FABS_Common;

    invoke-virtual {v0}, Ling/galgaev/quran/common/FABS_Common;->scrollClose()V

    return-void
.end method

.method private custumBokovoiLeftListView()V
    .locals 4

    const v0, 0x7f090195

    .line 1246
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_ListMiX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->mDrawerCustomList:Landroid/widget/ListView;

    .line 1249
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    const v2, 0x7f0c008a

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v2, 0x7f09034d

    .line 1250
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Ling/galgaev/quran/Q_ListMiX;->tvBokovoiHeader:Landroid/widget/TextView;

    .line 1252
    iget-object v2, p0, Ling/galgaev/quran/Q_ListMiX;->mDrawerCustomList:Landroid/widget/ListView;

    invoke-virtual {v2, v0}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;)V

    .line 1254
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->mDrawerCustomList:Landroid/widget/ListView;

    new-instance v2, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;

    invoke-direct {v2, p0}, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1255
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->mDrawerCustomList:Landroid/widget/ListView;

    new-instance v2, Ling/galgaev/quran/Q_ListMiX$DrawerItemClickListener;

    invoke-direct {v2, p0, v1}, Ling/galgaev/quran/Q_ListMiX$DrawerItemClickListener;-><init>(Ling/galgaev/quran/Q_ListMiX;Ling/galgaev/quran/Q_ListMiX$1;)V

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 1256
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->mDrawerCustomList:Landroid/widget/ListView;

    new-instance v1, Ling/galgaev/quran/Q_ListMiX$6;

    invoke-direct {v1, p0}, Ling/galgaev/quran/Q_ListMiX$6;-><init>(Ling/galgaev/quran/Q_ListMiX;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/ListView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private custumBokovoiRightListView()V
    .locals 11

    .line 1214
    sget-object v0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->SNAME_WHITE_ADR:[I

    const v1, 0x7f09025f

    .line 1216
    invoke-virtual {p0, v1}, Ling/galgaev/quran/Q_ListMiX;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->recyclerview:Landroidx/recyclerview/widget/RecyclerView;

    .line 1217
    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->recyclerview:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct {v2, p0, v3, v4}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 1218
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1220
    new-instance v2, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;

    const-string v3, "\u0421\u0443\u0440\u044b"

    invoke-direct {v2, v4, v3}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;-><init>(ILjava/lang/String;)V

    .line 1221
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    .line 1222
    invoke-static {p0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v3

    invoke-virtual {v3}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    :goto_0
    const/16 v6, 0x72

    if-ge v5, v6, :cond_0

    .line 1225
    iget-object v6, v2, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    new-instance v7, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v9, v5, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v10, v3, v5

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    aget v5, v0, v5

    invoke-direct {v7, v8, v5}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v5, v9

    goto :goto_0

    .line 1227
    :cond_0
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1229
    new-instance v0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;

    const-string v2, "\u0418\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441"

    invoke-direct {v0, v4, v2}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;-><init>(ILjava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1230
    new-instance v0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;

    const v3, 0x7f080188

    const-string v4, "\u0410\u0443\u0434\u0438\u043e "

    invoke-direct {v0, v4, v3}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1231
    new-instance v0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;

    const v3, 0x7f0801dc

    const-string v4, "\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0442\u0435\u043c\u0443"

    invoke-direct {v0, v4, v3}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1232
    new-instance v0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;

    const v3, 0x7f080178

    const-string v4, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0444\u043e\u043d"

    invoke-direct {v0, v4, v3}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1236
    new-instance v0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;

    const v3, 0x7f0801c9

    const-string v4, "\u0428\u0440\u0438\u0444\u0442\u044b"

    invoke-direct {v0, v4, v3}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1237
    new-instance v0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;

    const v3, 0x7f0801cb

    invoke-direct {v0, v2, v3}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1238
    new-instance v0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;

    const v2, 0x7f0801cc

    const-string v3, "\u0412\u0441\u0435 \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-direct {v0, v3, v2}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1240
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->recyclerview:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;

    invoke-direct {v2, p0, v1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method private dividerColor()V
    .locals 4

    const/4 v0, 0x3

    new-array v0, v0, [I

    .line 1471
    iget v1, p0, Ling/galgaev/quran/Q_ListMiX;->colorDividerL:I

    const/4 v2, 0x0

    aput v1, v0, v2

    iget v1, p0, Ling/galgaev/quran/Q_ListMiX;->colorDividerC:I

    const/4 v2, 0x1

    aput v1, v0, v2

    iget v1, p0, Ling/galgaev/quran/Q_ListMiX;->colorDividerR:I

    const/4 v2, 0x2

    aput v1, v0, v2

    .line 1473
    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-direct {v2, v3, v0}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 1474
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    iget v1, p0, Ling/galgaev/quran/Q_ListMiX;->heightDivider:I

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDividerHeight(I)V

    return-void
.end method

.method public static doInvert(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 7

    .line 642
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    .line 643
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 645
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 646
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 647
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 649
    new-instance v3, Landroid/graphics/ColorMatrix;

    invoke-direct {v3}, Landroid/graphics/ColorMatrix;-><init>()V

    const/4 v4, 0x0

    .line 650
    invoke-virtual {v3, v4}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 652
    new-instance v5, Landroid/graphics/ColorMatrix;

    invoke-direct {v5}, Landroid/graphics/ColorMatrix;-><init>()V

    const/16 v6, 0x14

    new-array v6, v6, [F

    .line 653
    fill-array-data v6, :array_0

    invoke-virtual {v5, v6}, Landroid/graphics/ColorMatrix;->set([F)V

    .line 660
    invoke-virtual {v5, v3}, Landroid/graphics/ColorMatrix;->preConcat(Landroid/graphics/ColorMatrix;)V

    .line 662
    new-instance v3, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v3, v5}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    .line 663
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 664
    invoke-virtual {v1, p0, v4, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-object v0

    nop

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        0x0
        0x0
        0x0
        0x437f0000    # 255.0f
        0x0
        -0x40800000    # -1.0f
        0x0
        0x0
        0x437f0000    # 255.0f
        0x0
        0x0
        -0x40800000    # -1.0f
        0x0
        0x437f0000    # 255.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private fontSizeChange(F)V
    .locals 2

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    const/high16 v0, -0x40800000    # -1.0f

    mul-float p1, p1, v0

    .line 896
    :cond_0
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->lastFingers_Y:F

    cmpl-float v0, v0, p1

    if-lez v0, :cond_1

    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmPerevod:I

    const/4 v1, 0x6

    if-le v0, v1, :cond_1

    .line 898
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmArabic:I

    invoke-static {p0, v0}, Ling/galgaev/quran/common/KoranResInst;->convertPixelToSp(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmArabic:I

    .line 899
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmArabic:I

    add-int/lit8 v0, v0, -0x2

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmArabic:I

    .line 900
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmArabic:I

    invoke-static {p0, v0}, Ling/galgaev/quran/common/KoranResInst;->convertSpToPixels(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmArabic:I

    .line 902
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmPerevod:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmPerevod:I

    .line 903
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmTafsir:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmTafsir:I

    .line 905
    :cond_1
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->lastFingers_Y:F

    cmpg-float v0, v0, p1

    if-gez v0, :cond_2

    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmPerevod:I

    const/16 v1, 0x32

    if-ge v0, v1, :cond_2

    .line 907
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmArabic:I

    invoke-static {p0, v0}, Ling/galgaev/quran/common/KoranResInst;->convertPixelToSp(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmArabic:I

    .line 908
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmArabic:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmArabic:I

    .line 909
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmArabic:I

    invoke-static {p0, v0}, Ling/galgaev/quran/common/KoranResInst;->convertSpToPixels(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmArabic:I

    .line 911
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmPerevod:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmPerevod:I

    .line 912
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmTafsir:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmTafsir:I

    .line 916
    :cond_2
    iput p1, p0, Ling/galgaev/quran/Q_ListMiX;->lastFingers_Y:F

    .line 918
    iget-boolean p1, p0, Ling/galgaev/quran/Q_ListMiX;->isEveryWordTranslate:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->words:Ling/galgaev/quran/common/WordByWordTahrir;

    if-eqz p1, :cond_3

    .line 919
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmArabic:I

    iget v1, p0, Ling/galgaev/quran/Q_ListMiX;->rzmPerevod:I

    invoke-virtual {p1, v0, v1}, Ling/galgaev/quran/common/WordByWordTahrir;->setFontsSizeDynamicly(II)V

    .line 921
    :cond_3
    invoke-direct {p0}, Ling/galgaev/quran/Q_ListMiX;->refresh_list_View_simple()V

    return-void
.end method

.method private fragBooksOpen(I)V
    .locals 2

    .line 1438
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "openFragment"

    .line 1439
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1440
    const-class p1, Ling/galgaev/quran/activity/FragBox_vPager_Books;

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 1441
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_ListMiX;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private getArabicRes(I)V
    .locals 2

    .line 1720
    iget-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->isEveryWordTranslate:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->words:Ling/galgaev/quran/common/WordByWordTahrir;

    if-eqz v0, :cond_0

    .line 1721
    iget v1, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-virtual {v0, v1}, Ling/galgaev/quran/common/WordByWordTahrir;->setSuraNum(I)V

    .line 1723
    :cond_0
    iget-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->isEveryWord:Z

    if-nez v0, :cond_1

    .line 1724
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->resInst:Ling/galgaev/quran/common/KoranResInst;

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->verMushaf:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Ling/galgaev/quran/common/KoranResInst;->getTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->Arabic:[Ljava/lang/String;

    :cond_1
    return-void
.end method

.method private getBackgroundTheme()I
    .locals 6

    .line 1448
    iget-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->dynamicTheme:Z

    const-string v1, "ing.galgaev.quran"

    const-string v2, "drawable"

    if-nez v0, :cond_0

    .line 1449
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "fon_listmix"

    const-string v4, "quran_read_background_yellow"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1450
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v0, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    .line 1456
    :cond_0
    iget-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->nightRead:Z

    if-eqz v0, :cond_1

    .line 1457
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {v0}, Ling/galgaev/quran/common/ThemeFontsConfig;->dayNightSwitch()V

    .line 1458
    :cond_1
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    const/16 v3, 0x27

    .line 1459
    invoke-virtual {v0, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 1460
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "back_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    :goto_0
    return v0
.end method

.method private getShareModel(I)Ling/galgaev/quran/objects/ModelShareQuran;
    .locals 10

    .line 1993
    new-instance v9, Ling/galgaev/quran/objects/ModelShareQuran;

    iget v1, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    add-int/lit8 v2, p1, 0x1

    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX;->verMushaf:Ljava/lang/String;

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->getShareTxtAya(I)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX;->verPerevod:Ljava/lang/String;

    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->RUS:[Ljava/lang/String;

    aget-object v6, v0, p1

    iget-object v7, p0, Ling/galgaev/quran/Q_ListMiX;->verTafsir:Ljava/lang/String;

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->getShareTxtTfs(I)Ljava/lang/String;

    move-result-object v8

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Ling/galgaev/quran/objects/ModelShareQuran;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v9
.end method

.method private getShareTxtAya(I)Ljava/lang/String;
    .locals 1

    .line 1997
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->Arabic:[Ljava/lang/String;

    if-eqz v0, :cond_0

    aget-object p1, v0, p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method private getShareTxtTfs(I)Ljava/lang/String;
    .locals 1

    .line 2002
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->Tafsir:[Ljava/lang/String;

    if-eqz v0, :cond_0

    aget-object p1, v0, p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method private krasimFonColorView(Ling/galgaev/quran/Q_ListMiX$ViewHolder;I)V
    .locals 3

    .line 480
    iget-object v0, p1, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->viewColoring:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 482
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->audioTextPlayer:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_7

    iget v1, p0, Ling/galgaev/quran/Q_ListMiX;->playerPosAya:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ne p2, v1, :cond_7

    const p2, 0x7f080293

    if-eq v0, v2, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 503
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->TafsirVisibility:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 504
    iget-object p1, p1, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textTafsir:Landroid/widget/TextView;

    const p2, 0x7f080297

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    .line 506
    :cond_1
    iget-object p1, p1, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->viewColoring:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_0

    .line 497
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->PerevodVisibility:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 498
    iget-object p1, p1, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textPerevod:Landroid/widget/TextView;

    const p2, 0x7f08029a

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    .line 500
    :cond_3
    iget-object p1, p1, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->viewColoring:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_0

    .line 488
    :cond_4
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->ArabVisibility:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 489
    iget-boolean p2, p0, Ling/galgaev/quran/Q_ListMiX;->isEveryWordTranslate:Z

    const v0, 0x7f080294

    if-eqz p2, :cond_5

    .line 490
    iget-object p1, p1, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->wordFrame:Lcom/nex3z/flowlayout/FlowLayout;

    invoke-virtual {p1, v0}, Lcom/nex3z/flowlayout/FlowLayout;->setBackgroundResource(I)V

    goto :goto_0

    .line 492
    :cond_5
    iget-object p1, p1, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    invoke-virtual {p1, v0}, Lcom/mta/tehreer/widget/TLabel;->setBackgroundResource(I)V

    goto :goto_0

    .line 494
    :cond_6
    iget-object p1, p1, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->viewColoring:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_7
    :goto_0
    return-void
.end method

.method private makeBitmap(I)Landroid/graphics/Bitmap;
    .locals 2

    .line 628
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->vaiQURANdirPNG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ".png"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 630
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 633
    iget-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->nightRead:Z

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    and-int/2addr v0, v1

    if-eqz v0, :cond_1

    .line 634
    invoke-static {p1}, Ling/galgaev/quran/Q_ListMiX;->doInvert(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    :cond_1
    return-object p1
.end method

.method private perviiPusk(I)V
    .locals 3

    .line 1421
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v1, "openDrawerFirst"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_0

    .line 1424
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v2, p0, Ling/galgaev/quran/Q_ListMiX;->mDrawerCustomList:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(Landroid/view/View;)V

    .line 1425
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v2, 0x1

    .line 1426
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1427
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1429
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setSelection(I)V

    const-string p1, "Choose_Quran_text"

    .line 1430
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->showDialogMushaf(Ljava/lang/String;)V

    .line 1431
    invoke-direct {p0}, Ling/galgaev/quran/Q_ListMiX;->checkPermissons()V

    :cond_0
    return-void
.end method

.method private playingAyaColorBackground(I)V
    .locals 8

    .line 2394
    iget-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->podkrashivat_chitaemoe:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sub-int/2addr p1, v0

    .line 2399
    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v1

    sub-int v2, p1, v1

    .line 2406
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getChildCount()I

    move-result v3

    const/4 v4, 0x0

    if-ltz v2, :cond_9

    if-lt v2, v3, :cond_1

    goto/16 :goto_4

    .line 2416
    :cond_1
    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v5, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const v5, 0x7f0903ba

    .line 2423
    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, p0, Ling/galgaev/quran/Q_ListMiX;->ayaColor:Landroid/view/View;

    const v5, 0x7f08028c

    .line 2427
    iget v6, p0, Ling/galgaev/quran/Q_ListMiX;->audioTextPlayer:I

    if-ne v6, v0, :cond_2

    const/4 v6, 0x1

    goto :goto_0

    :cond_2
    const/4 v6, 0x0

    :goto_0
    iget-object v7, p0, Ling/galgaev/quran/Q_ListMiX;->ArabVisibility:Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    and-int/2addr v6, v7

    if-eqz v6, :cond_4

    .line 2428
    iget-boolean v5, p0, Ling/galgaev/quran/Q_ListMiX;->isEveryWordTranslate:Z

    if-eqz v5, :cond_3

    const v5, 0x7f0901a8

    .line 2429
    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, p0, Ling/galgaev/quran/Q_ListMiX;->ayaColor:Landroid/view/View;

    goto :goto_1

    :cond_3
    const v5, 0x7f09033a

    .line 2431
    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, p0, Ling/galgaev/quran/Q_ListMiX;->ayaColor:Landroid/view/View;

    :goto_1
    const v5, 0x7f08028f

    .line 2435
    :cond_4
    iget v6, p0, Ling/galgaev/quran/Q_ListMiX;->audioTextPlayer:I

    const/4 v7, 0x2

    if-ne v6, v7, :cond_5

    const/4 v6, 0x1

    goto :goto_2

    :cond_5
    const/4 v6, 0x0

    :goto_2
    iget-object v7, p0, Ling/galgaev/quran/Q_ListMiX;->PerevodVisibility:Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    and-int/2addr v6, v7

    if-eqz v6, :cond_6

    const v5, 0x7f09035e

    .line 2436
    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, p0, Ling/galgaev/quran/Q_ListMiX;->ayaColor:Landroid/view/View;

    const v5, 0x7f080298

    .line 2440
    :cond_6
    iget v6, p0, Ling/galgaev/quran/Q_ListMiX;->audioTextPlayer:I

    const/4 v7, 0x3

    if-ne v6, v7, :cond_7

    const/4 v6, 0x1

    goto :goto_3

    :cond_7
    const/4 v6, 0x0

    :goto_3
    iget-object v7, p0, Ling/galgaev/quran/Q_ListMiX;->TafsirVisibility:Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    and-int/2addr v6, v7

    if-eqz v6, :cond_8

    const v5, 0x7f090367

    .line 2441
    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, p0, Ling/galgaev/quran/Q_ListMiX;->ayaColor:Landroid/view/View;

    const v5, 0x7f080295

    .line 2445
    :cond_8
    iget-object v6, p0, Ling/galgaev/quran/Q_ListMiX;->ayaColor:Landroid/view/View;

    invoke-direct {p0, v2, v6, v5}, Ling/galgaev/quran/Q_ListMiX;->colorOneTextView(Landroid/view/View;Landroid/view/View;I)V

    goto :goto_5

    :cond_9
    :goto_4
    const-string v2, "myLogs"

    const-string v5, "\u041d\u0435\u043f\u043e\u043b\u0443\u0447\u0430\u0435\u0442\u0441\u044f \u041f\u041e\u0414\u041a\u0420\u0410\u0421\u0418\u0422\u042c \u043d\u0443\u0436\u043d\u0443\u044e \u043f\u043e\u0437\u0438\u0446\u0438\u044e, \u0442.\u043a. (\u043f\u043e\u0437\u0438\u0446\u0438\u044f) \u043d\u0435 \u043e\u0442\u043e\u0431\u0440\u0430\u0436\u0430\u0435\u0442\u0441\u044f \u043d\u0430 \u044d\u043a\u0440\u0430\u043d\u0435."

    .line 2411
    invoke-static {v2, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2449
    :goto_5
    iget v2, p0, Ling/galgaev/quran/Q_ListMiX;->lastAyaNum:I

    if-eq v2, p1, :cond_c

    sub-int/2addr v2, v1

    if-ltz v2, :cond_a

    const/4 v1, 0x1

    goto :goto_6

    :cond_a
    const/4 v1, 0x0

    :goto_6
    if-ge v2, v3, :cond_b

    goto :goto_7

    :cond_b
    const/4 v0, 0x0

    :goto_7
    and-int/2addr v0, v1

    if-eqz v0, :cond_c

    .line 2455
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 2456
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_ListMiX;->resetTextViewBackground(Landroid/view/View;)V

    .line 2460
    :cond_c
    iput p1, p0, Ling/galgaev/quran/Q_ListMiX;->lastAyaNum:I

    return-void
.end method

.method private refresh_list_View()V
    .locals 2

    .line 1745
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->zagruz()V

    const-string v0, "myLogs"

    const-string v1, "ListMix refresh_list_View"

    .line 1748
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1752
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->state:Landroid/os/Parcelable;

    .line 1753
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->effadapter:Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1755
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->state:Landroid/os/Parcelable;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void
.end method

.method private refresh_list_View_simple()V
    .locals 2

    .line 929
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->state:Landroid/os/Parcelable;

    .line 930
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->effadapter:Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 932
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->state:Landroid/os/Parcelable;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void
.end method

.method static replaceToArabicDigit(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "0"

    const-string v1, "\u0660"

    .line 670
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "1"

    const-string v1, "\u0661"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "2"

    const-string v1, "\u0662"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "3"

    const-string v1, "\u0663"

    .line 671
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "4"

    const-string v1, "\u0664"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "5"

    const-string v1, "\u0665"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "6"

    const-string v1, "\u0666"

    .line 672
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "7"

    const-string v1, "\u0667"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "8"

    const-string v1, "\u0668"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "9"

    const-string v1, "\u0669"

    .line 673
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private resetTextViewBackground(Landroid/view/View;)V
    .locals 2

    .line 2476
    iget-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->isEveryWordTranslate:Z

    if-eqz v0, :cond_0

    const v0, 0x7f0901a8

    goto :goto_0

    :cond_0
    const v0, 0x7f09033a

    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    const v0, 0x7f09035e

    .line 2479
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    const v0, 0x7f090367

    .line 2482
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    const v0, 0x7f0903ba

    .line 2485
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method private scrollingListView(I)V
    .locals 4

    .line 2490
    iget-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->isSledovat_chtec:Z

    iget v1, p0, Ling/galgaev/quran/Q_ListMiX;->audioTextPlayer:I

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-eq v1, v3, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    and-int/2addr v0, v1

    if-eqz v0, :cond_1

    sub-int/2addr p1, v2

    .line 2491
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->scrolLV(I)V

    :cond_1
    return-void
.end method

.method private selectItem_DrawerLayout(Landroid/view/View;I)V
    .locals 6

    const-string v0, "android.intent.action.VIEW"

    if-nez p2, :cond_0

    return-void

    :cond_0
    const p2, 0x7f090352

    .line 1311
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 1312
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "NE_ZAKRIVAI"

    .line 1315
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    return-void

    .line 1318
    :cond_1
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 1319
    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v2, -0x1

    .line 1321
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x5

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v3, "\u041f\u043e\u0438\u0441\u043a \u0432 \u0421\u0443\u0440\u0435"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/16 v2, 0xb

    goto/16 :goto_0

    :sswitch_1
    const-string v3, "\u0418\u0437\u043e\u0431\u0440\u0430\u0436\u0435\u043d\u0438\u044f \u0410\u044f\u0442\u043e\u0432"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v2, 0x3

    goto/16 :goto_0

    :sswitch_2
    const-string v3, "\u041a\u0430\u043a \u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u044c\u0441\u044f"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/16 v2, 0xc

    goto/16 :goto_0

    :sswitch_3
    const-string v3, "\u041f\u0440\u0430\u0432\u0438\u043b\u0430 \u0447\u0442\u0435\u043d\u0438\u044f"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v2, 0x4

    goto/16 :goto_0

    :sswitch_4
    const-string v3, "\u0428\u0440\u0438\u0444\u0442\u044b"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/16 v2, 0x9

    goto :goto_0

    :sswitch_5
    const-string v3, "C\u043c\u0435\u043d\u0438\u0442\u044c \u0442\u0435\u043ac\u0442"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v2, 0x5

    goto :goto_0

    :sswitch_6
    const-string v3, "\u041e \u043a\u043d\u0438\u0433\u0435"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v2, 0x6

    goto :goto_0

    :sswitch_7
    const-string v3, "\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0442\u0435\u043c\u0443"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v2, 0x7

    goto :goto_0

    :sswitch_8
    const-string v3, "\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u041c\u0443\u0441\u0445\u0430\u0444"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v2, 0x0

    goto :goto_0

    :sswitch_9
    const-string v3, "\u0414\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u043e"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/16 v2, 0xd

    goto :goto_0

    :sswitch_a
    const-string v3, "\u041a\u0440\u0430\u0441\u0438\u0432\u043e\u0435 \u0427\u0442\u0435\u043d\u0438\u0435"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :sswitch_b
    const-string v3, "\u0412\u0441\u0435 \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/16 v2, 0xa

    goto :goto_0

    :sswitch_c
    const-string v3, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0444\u043e\u043d"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/16 v2, 0x8

    goto :goto_0

    :sswitch_d
    const-string v3, "\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0442\u0435\u043a\u0441\u0442"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v2, 0x2

    :cond_2
    :goto_0
    packed-switch v2, :pswitch_data_0

    goto/16 :goto_1

    .line 1410
    :pswitch_0
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const p2, 0x800005

    invoke-virtual {p1, p2}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(I)V

    goto/16 :goto_1

    .line 1400
    :pswitch_1
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string p2, "vnd.youtube://Nht0uK_c_rQ"

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-direct {p1, v0, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    :catch_0
    move-exception p1

    .line 1402
    invoke-virtual {p1}, Landroid/content/ActivityNotFoundException;->printStackTrace()V

    .line 1403
    new-instance p1, Landroid/content/Intent;

    const-string p2, "https://youtu.be/Nht0uK_c_rQ"

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-direct {p1, v0, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 1394
    :pswitch_2
    iget p1, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-static {p1}, Ling/galgaev/quran/find/QSearchAll;->FIND_InOneSURA(I)V

    .line 1395
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->onSearchRequested()Z

    goto :goto_1

    .line 1381
    :pswitch_3
    new-instance p1, Landroid/content/Intent;

    const-class p2, Ling/galgaev/quran/menu/MenuMAIN;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1387
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 1375
    :pswitch_4
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->showPrefFastFonts()V

    goto :goto_1

    .line 1367
    :pswitch_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_preferences"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "otKogoPrishel"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1368
    const-class p1, Ling/galgaev/quran/activity/PrefFastBack;

    invoke-virtual {p2, p0, p1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 1369
    invoke-virtual {p0, p2}, Ling/galgaev/quran/Q_ListMiX;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 1361
    :pswitch_6
    const-class p1, Ling/galgaev/quran/activity/PreferThemeList;

    invoke-virtual {p2, p0, p1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 1362
    invoke-virtual {p0, p2}, Ling/galgaev/quran/Q_ListMiX;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 1355
    :pswitch_7
    invoke-direct {p0, v4}, Ling/galgaev/quran/Q_ListMiX;->fragBooksOpen(I)V

    goto :goto_1

    :pswitch_8
    const-string p1, "Choose_Tafsir"

    .line 1349
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->showDialogMushaf(Ljava/lang/String;)V

    goto :goto_1

    .line 1339
    :pswitch_9
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {p1}, Ling/galgaev/quran/common/ThemeFontsConfig;->quranImagesSwitch()V

    goto :goto_1

    :pswitch_a
    const-string p1, "Choose_Perevod"

    .line 1334
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->showDialogMushaf(Ljava/lang/String;)V

    goto :goto_1

    .line 1329
    :pswitch_b
    invoke-direct {p0, v5}, Ling/galgaev/quran/Q_ListMiX;->fragBooksOpen(I)V

    goto :goto_1

    :pswitch_c
    const-string p1, "Choose_Quran_text"

    .line 1325
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->showDialogMushaf(Ljava/lang/String;)V

    .line 1413
    :goto_1
    :pswitch_d
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1414
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object p2, p0, Ling/galgaev/quran/Q_ListMiX;->mDrawerCustomList:Landroid/widget/ListView;

    invoke-virtual {p1, p2}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawer(Landroid/view/View;)V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x50105b19 -> :sswitch_d
        -0x493d490b -> :sswitch_c
        -0x1efe1215 -> :sswitch_b
        -0x11d93e68 -> :sswitch_a
        0x801e032 -> :sswitch_9
        0xdf55920 -> :sswitch_8
        0x2ef736fb -> :sswitch_7
        0x400ff3f5 -> :sswitch_6
        0x513c0627 -> :sswitch_5
        0x5583b56d -> :sswitch_4
        0x56c6bf10 -> :sswitch_3
        0x6590cd69 -> :sswitch_2
        0x73351a2a -> :sswitch_1
        0x7b200cd3 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_d
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private setBarNight(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1136
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p1, v0, :cond_0

    .line 1137
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v0, 0x7f060029

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    :cond_0
    return-void
.end method

.method private setListMargins(I)V
    .locals 2

    .line 1143
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v1, 0x0

    .line 1144
    invoke-virtual {v0, p1, v1, p1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 1145
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private setNewTextCustomBokovoiHeader()V
    .locals 3

    .line 1271
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 1275
    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->aya_leftPanel:[Ljava/lang/String;

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 1278
    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->tvBokovoiHeader:Landroid/widget/TextView;

    iget-object v2, p0, Ling/galgaev/quran/Q_ListMiX;->aya_leftPanel:[Ljava/lang/String;

    aget-object v0, v2, v0

    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setTypeFace_Style(Landroid/widget/TextView;Landroid/graphics/Typeface;I)V
    .locals 1

    .line 515
    iget-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->bold_italic_ON:Z

    if-eqz v0, :cond_0

    .line 516
    invoke-virtual {p1, p2, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    goto :goto_0

    .line 519
    :cond_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :goto_0
    return-void
.end method

.method public static showAddReminder(Landroid/content/Context;IILjava/lang/String;)V
    .locals 2

    .line 2067
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2068
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " : "

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v1, "title"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p3, "reminder_format"

    const/4 v1, 0x0

    .line 2069
    invoke-virtual {v0, p3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2070
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "link"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2071
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static showAddStarDialog(Landroid/content/Context;II)V
    .locals 2

    .line 2135
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 2136
    const-class v1, Ling/galgaev/quran/activity/BookmarkDlg_Activity;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "nomerSuri"

    .line 2137
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    add-int/lit8 p2, p2, 0x1

    const-string p1, "nomerAya"

    .line 2138
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2139
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static showPapperPage(Landroid/content/Context;II)V
    .locals 2

    .line 2162
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 2163
    const-class v1, Ling/galgaev/quran/Q_PaperPage;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "nomerSuri"

    .line 2165
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    add-int/lit8 p2, p2, 0x1

    const-string p1, "nomerAya"

    .line 2166
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2167
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static showRememberAya(Landroid/content/Context;II)V
    .locals 2

    .line 2076
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 2077
    const-class v1, Ling/galgaev/quran/Q_Naizust;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "nomerSuri"

    .line 2078
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "nomerAya"

    .line 2079
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2080
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static showVisualAya(Landroid/content/Context;II)V
    .locals 2

    .line 2059
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 2060
    const-class v1, Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "nomerSuri"

    .line 2061
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "nomerAya"

    .line 2062
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2063
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private textAvailableCheck(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1892
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1894
    invoke-static {p0, v0}, Ling/galgaev/quran/dialog/DialogMushaf;->isExistDB(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1896
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    :cond_0
    move-object p2, v0

    :goto_0
    return-object p2
.end method

.method private zateretFonTextView(Landroid/view/View;I)V
    .locals 1

    .line 469
    iget-boolean p2, p0, Ling/galgaev/quran/Q_ListMiX;->podkrashivat_chitaemoe:Z

    if-eqz p2, :cond_0

    iget p2, p0, Ling/galgaev/quran/Q_ListMiX;->audioTextPlayer:I

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    const/4 p2, 0x0

    .line 471
    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public audioBottom_Next(I)V
    .locals 0

    .line 2518
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->scrollingListView(I)V

    return-void
.end method

.method public audioBottom_Previous(I)V
    .locals 0

    .line 2523
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->scrolLV(I)V

    return-void
.end method

.method public audioError(I)V
    .locals 1

    .line 2512
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const v0, 0x800005

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(I)V

    return-void
.end method

.method public audioNextStep(III)V
    .locals 0

    .line 2500
    iput p1, p0, Ling/galgaev/quran/Q_ListMiX;->audioTextPlayer:I

    .line 2501
    iput p3, p0, Ling/galgaev/quran/Q_ListMiX;->playerPosAya:I

    .line 2502
    invoke-direct {p0, p3}, Ling/galgaev/quran/Q_ListMiX;->scrollingListView(I)V

    .line 2503
    invoke-direct {p0, p3}, Ling/galgaev/quran/Q_ListMiX;->playingAyaColorBackground(I)V

    return-void
.end method

.method public audioStop(II)V
    .locals 0

    return-void
.end method

.method getSuraFromResourcesToString(I)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-gtz p1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x72

    if-le p1, v3, :cond_1

    const/4 v0, 0x1

    :cond_1
    or-int/2addr v0, v2

    if-eqz v0, :cond_2

    const/4 p1, 0x1

    .line 1906
    :cond_2
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->NomerSuri:Ljava/lang/String;

    .line 1907
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->NomerSuri:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->getSuraFromResourcesToString(Ljava/lang/String;)V

    return-void
.end method

.method getSuraFromResourcesToString(Ljava/lang/String;)V
    .locals 3

    .line 1912
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ListMix: \u0418\u041c\u042f \u0440\u0435\u0441\u0443\u0440\u0441\u0430 \u041a\u043e\u0440\u0430\u043d\u0430  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->verMushaf:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1914
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_ListMiX;->getArabicRes(I)V

    .line 1917
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->resInst:Ling/galgaev/quran/common/KoranResInst;

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->verPerevod:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/common/KoranResInst;->getTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->RUS:[Ljava/lang/String;

    .line 1919
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->TafsirVisibility:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1920
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->resInst:Ling/galgaev/quran/common/KoranResInst;

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->verTafsir:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, v1, p1}, Ling/galgaev/quran/common/KoranResInst;->getOneSuraTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->Tafsir:[Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1922
    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->Tafsir:[Ljava/lang/String;

    :goto_0
    return-void
.end method

.method public getWholeListViewItemsToBitmap(II)Landroid/graphics/Bitmap;
    .locals 9

    .line 1940
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    .line 1941
    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v1

    const/4 v2, 0x1

    sub-int/2addr p1, v2

    sub-int/2addr p2, v2

    .line 1946
    sget-object v3, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "itemscount "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " itemfirst "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1948
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-gt p1, p2, :cond_0

    const/4 v6, 0x0

    .line 1952
    invoke-interface {v1, p1, v6, v0}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v6

    .line 1953
    invoke-virtual {v0}, Landroid/widget/ListView;->getWidth()I

    move-result v7

    const/high16 v8, 0x40000000    # 2.0f

    invoke-static {v7, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    .line 1954
    invoke-static {v4, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    .line 1953
    invoke-virtual {v6, v7, v8}, Landroid/view/View;->measure(II)V

    .line 1956
    invoke-virtual {v6}, Landroid/view/View;->getMeasuredWidth()I

    move-result v7

    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v8

    invoke-virtual {v6, v4, v4, v7, v8}, Landroid/view/View;->layout(IIII)V

    .line 1957
    invoke-virtual {v6, v2}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 1958
    invoke-virtual {v6}, Landroid/view/View;->buildDrawingCache()V

    .line 1959
    invoke-direct {p0}, Ling/galgaev/quran/Q_ListMiX;->getBackgroundTheme()I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackgroundResource(I)V

    .line 1960
    invoke-virtual {v6}, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1961
    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    add-int/2addr v5, v6

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 1964
    :cond_0
    invoke-virtual {v0}, Landroid/widget/ListView;->getMeasuredWidth()I

    move-result p1

    sget-object p2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, v5, p2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 1965
    new-instance p2, Landroid/graphics/Canvas;

    invoke-direct {p2, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1967
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/4 v1, 0x0

    .line 1970
    :goto_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    if-ge v4, v2, :cond_2

    .line 1971
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    if-eqz v2, :cond_1

    const/4 v5, 0x0

    int-to-float v6, v1

    .line 1973
    invoke-virtual {p2, v2, v5, v6, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1974
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    add-int/2addr v1, v5

    .line 1975
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_2

    .line 1977
    :cond_1
    new-instance v2, Ling/galgaev/quran/saview/VaiToast;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "error pic. convertation "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v4, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, p0, v5}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    return-object p1
.end method

.method loadPref_MushafVer()V
    .locals 3

    .line 1879
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v2, "Choose_Quran_text"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->verMushaf:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1881
    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->isEveryWord:Z

    .line 1882
    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->isEveryWordTranslate:Z

    .line 1883
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->verMushaf:Ljava/lang/String;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 1884
    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->isEveryWord:Z

    :cond_0
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 2191
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    const-string v0, "myLogs"

    const-string v1, "onActivityResult "

    .line 2192
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, -0x1

    if-ne p2, v1, :cond_2

    const/16 p2, 0x37

    if-ne p1, p2, :cond_2

    const/4 p1, 0x1

    const-string p2, "dialogNum"

    .line 2198
    invoke-virtual {p3, p2, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    if-eq p2, p1, :cond_1

    const/4 p1, 0x2

    if-eq p2, p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "pereitiDialog 1 "

    .line 2207
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2208
    iget p1, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->showPereitiDialog(I)V

    goto :goto_0

    :cond_1
    const-string p2, "addStarDialog 1 "

    .line 2202
    invoke-static {v0, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "pereitiNA"

    .line 2203
    invoke-virtual {p3, p2, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 2204
    iget p2, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-static {p0, p2, p1}, Ling/galgaev/quran/Q_ListMiX;->showAddStarDialog(Landroid/content/Context;II)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 2267
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const v1, 0x800003

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->isDrawerOpen(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2268
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawer(I)V

    return-void

    .line 2273
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1159
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 1171
    :pswitch_0
    iget p1, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->showPereitiDialog(I)V

    goto :goto_0

    .line 1167
    :pswitch_1
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {p1}, Ling/galgaev/quran/common/ThemeFontsConfig;->dayNightSwitch()V

    goto :goto_0

    .line 1163
    :pswitch_2
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const v0, 0x800003

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(I)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f0900e7
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onContextItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    .line 1488
    invoke-interface {p1}, Landroid/view/MenuItem;->getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;

    move-result-object v0

    check-cast v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    .line 1489
    iget v0, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    .line 1491
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_0

    .line 1533
    :pswitch_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onContextItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    .line 1518
    :pswitch_1
    iget p1, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-static {p0, p1, v0}, Ling/galgaev/quran/Q_ListMiX;->showAddStarDialog(Landroid/content/Context;II)V

    goto :goto_0

    .line 1509
    :pswitch_2
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_ListMiX;->shareShare(I)V

    goto :goto_0

    .line 1513
    :pswitch_3
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    add-int/2addr v0, v2

    invoke-virtual {p1, v0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->playAyaNow(I)V

    goto :goto_0

    .line 1495
    :pswitch_4
    iget p1, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-static {p0, p1, v0}, Ling/galgaev/quran/Q_ListMiX;->showRememberAya(Landroid/content/Context;II)V

    goto :goto_0

    .line 1523
    :pswitch_5
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->showPrefFastFonts()V

    goto :goto_0

    .line 1503
    :pswitch_6
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_ListMiX;->shareCopy(I)V

    goto :goto_0

    .line 1527
    :pswitch_7
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {p1, v0}, Ling/galgaev/quran/common/KoranResInst;->setAyaIndex(I)V

    .line 1528
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->resInst:Ling/galgaev/quran/common/KoranResInst;

    iget v1, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    sub-int/2addr v1, v2

    invoke-virtual {p1, v1}, Ling/galgaev/quran/common/KoranResInst;->getSurTitleOne_Perevod(I)Ljava/lang/String;

    move-result-object p1

    .line 1529
    iget v1, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-static {p0, v1, v0, p1}, Ling/galgaev/quran/Q_ListMiX;->showAddReminder(Landroid/content/Context;IILjava/lang/String;)V

    goto :goto_0

    .line 1499
    :pswitch_8
    iget p1, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-static {p0, p1, v0}, Ling/galgaev/quran/Q_ListMiX;->showVisualAya(Landroid/content/Context;II)V

    :goto_0
    return v2

    :pswitch_data_0
    .packed-switch 0x7f0900b0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 997
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f0c008c

    .line 1004
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_ListMiX;->setContentView(I)V

    const-string v0, "myLogs"

    const-string v1, "ListMix onCreate"

    .line 1006
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1009
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "png/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->vaiQURANdirPNG:Ljava/lang/String;

    .line 1012
    new-instance v1, Ling/galgaev/quran/common/FABS_Common;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/FABS_Common;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->fabs:Ling/galgaev/quran/common/FABS_Common;

    .line 1014
    invoke-direct {p0}, Ling/galgaev/quran/Q_ListMiX;->bokovayaPanel()V

    const v1, 0x7f09019d

    .line 1018
    invoke-virtual {p0, v1}, Ling/galgaev/quran/Q_ListMiX;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->linLay_base:Landroid/widget/LinearLayout;

    .line 1020
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x1

    const-string v3, "nomerSuri"

    .line 1021
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    const/4 v3, 0x0

    const-string v4, "nomerAya"

    .line 1022
    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    const-string v5, "silka"

    .line 1023
    invoke-virtual {v1, v5, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v5

    iput-boolean v5, p0, Ling/galgaev/quran/Q_ListMiX;->isSilkaIzDrugihKnig:Z

    .line 1027
    :try_start_0
    invoke-virtual {v1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v5

    const-string v6, "sura"

    invoke-virtual {v5, v6}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    .line 1028
    invoke-virtual {v1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    const-string v5, "aya"

    invoke-virtual {v1, v5}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v4, v1, -0x1

    .line 1029
    iput-boolean v2, p0, Ling/galgaev/quran/Q_ListMiX;->isSilkaIzDrugihKnig:Z
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 1039
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041e\u0448\u0438\u0431\u043a\u0430: intent.getData().getQueryParameter  - NullPointerException "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    if-eqz p1, :cond_0

    const-string v1, "saveSuraNum"

    .line 1045
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1046
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    const-string v1, "saveAyaNum"

    .line 1047
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 1048
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCreate \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 \u043f\u0440\u0438 \u043f\u043e\u0432\u043e\u0440\u043e\u0442\u0435 \u044d\u043a\u0440\u0430\u043d\u0430"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1056
    :cond_0
    new-instance p1, Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget v1, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-direct {p1, p0, v1, v4, p0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;-><init>(Landroid/app/Activity;IILing/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;)V

    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    .line 1059
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    .line 1060
    new-instance p1, Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-direct {p1, p0}, Ling/galgaev/quran/common/ThemeFontsConfig;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

    .line 1061
    invoke-static {p0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->resInst:Ling/galgaev/quran/common/KoranResInst;

    .line 1062
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->zagruz()V

    .line 1065
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 1068
    iget-boolean p1, p0, Ling/galgaev/quran/Q_ListMiX;->screenOn:Z

    if-eqz p1, :cond_1

    .line 1069
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v1, 0x80

    invoke-virtual {p1, v1}, Landroid/view/Window;->addFlags(I)V

    .line 1071
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCreate nomerSuriInt "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1072
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCreate nomerAyaInt "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1075
    iget p1, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->getSuraFromResourcesToString(I)V

    .line 1079
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->verPerevod:Ljava/lang/String;

    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1080
    iput-boolean v3, p0, Ling/galgaev/quran/Q_ListMiX;->perevodNeedTochListner:Z

    goto :goto_1

    .line 1082
    :cond_2
    iput-boolean v2, p0, Ling/galgaev/quran/Q_ListMiX;->perevodNeedTochListner:Z

    .line 1084
    :goto_1
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->mInflater:Landroid/view/LayoutInflater;

    .line 1085
    new-instance p1, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;

    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-direct {p1, p0, p0, v0}, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;-><init>(Ling/galgaev/quran/Q_ListMiX;Landroid/content/Context;Landroid/content/SharedPreferences;)V

    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->effadapter:Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;

    const p1, 0x7f0901b2

    .line 1087
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    .line 1089
    iget p1, p0, Ling/galgaev/quran/Q_ListMiX;->txtOtstup:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->setListMargins(I)V

    .line 1091
    iget p1, p0, Ling/galgaev/quran/Q_ListMiX;->txtOtstup:I

    const/16 v0, 0xa

    if-le p1, v0, :cond_3

    .line 1092
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-virtual {p1, v3}, Landroid/widget/ListView;->setVerticalScrollBarEnabled(Z)V

    .line 1093
    :cond_3
    iget-boolean p1, p0, Ling/galgaev/quran/Q_ListMiX;->isFastScrollerOn:Z

    if-eqz p1, :cond_4

    .line 1094
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-virtual {p1, v2}, Landroid/widget/ListView;->setFastScrollEnabled(Z)V

    .line 1096
    :cond_4
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->effadapter:Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1098
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-static {v0, v4}, Ling/galgaev/quran/Q_ListMiX;->checkSuraNumber(II)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelection(I)V

    .line 1103
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 1107
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->itemListener:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 1109
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->registerForContextMenu(Landroid/view/View;)V

    .line 1111
    iget-boolean p1, p0, Ling/galgaev/quran/Q_ListMiX;->nightRead:Z

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->setBarNight(Z)V

    .line 1113
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->linLay_base:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ling/galgaev/quran/Q_ListMiX;->getBackgroundTheme()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 1115
    invoke-direct {p0}, Ling/galgaev/quran/Q_ListMiX;->dividerColor()V

    .line 1118
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->fragManager:Landroidx/fragment/app/FragmentManager;

    .line 1119
    new-instance p1, Ling/galgaev/quran/dialog/DialogGoTo;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogGoTo;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->dlgGoTo:Landroidx/appcompat/app/AppCompatDialogFragment;

    .line 1120
    new-instance p1, Ling/galgaev/quran/dialog/DialogMushaf;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogMushaf;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->dlgMushaf:Landroidx/appcompat/app/AppCompatDialogFragment;

    .line 1121
    new-instance p1, Ling/galgaev/quran/dialog/DialogChooseRange;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogChooseRange;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->dlgShareRange:Landroidx/appcompat/app/AppCompatDialogFragment;

    .line 1122
    new-instance p1, Ling/galgaev/quran/dialog/DialogAddStar;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogAddStar;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->dlgSaveStar:Landroidx/appcompat/app/AppCompatDialogFragment;

    .line 1125
    invoke-direct {p0, v4}, Ling/galgaev/quran/Q_ListMiX;->perviiPusk(I)V

    return-void
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 0

    .line 1479
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V

    .line 1481
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p2

    const p3, 0x7f0d0001

    .line 1482
    invoke-virtual {p2, p3, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "ListMix onDestroy"

    .line 2320
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2322
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 2327
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getApplication()Landroid/app/Application;

    move-result-object v0

    instance-of v0, v0, Ling/galgaev/quran/MyApp;

    if-eqz v0, :cond_0

    .line 2328
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    const/4 v1, 0x0

    iput-object v1, v0, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    .line 2330
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 3

    .line 1151
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onNewIntent(Landroid/content/Intent;)V

    const-string v0, "myLogs"

    const-string v1, "onNewIntent() --> someEvent"

    .line 1152
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "nomerSuri"

    const/4 v1, 0x1

    .line 1153
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "nomerAya"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/Q_ListMiX;->someEvent(II)V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 2297
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->toggle:Landroidx/appcompat/app/ActionBarDrawerToggle;

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->removeDrawerListener(Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;)V

    .line 2300
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ListMix: onPause() \u043f\u0435\u0440\u0432\u0430\u044f \u043f\u043e\u0437\u0438\u0446\u0438\u044f \u043b\u0438\u0441\u0442\u0430 - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2301
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/Q_ListMiX;->saveSuraAyaNum(II)V

    .line 2303
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    .line 2358
    aget p2, p3, p1

    if-nez p2, :cond_0

    goto :goto_0

    .line 2361
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-string p3, "\u041d\u0435\u0442 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u044f \u043d\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u0444\u0430\u0439\u043b\u043e\u0432, \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0434\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u044b\u0445 \u0444\u0430\u0439\u043b\u043e\u0432 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430"

    invoke-static {p2, p3, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 2364
    :cond_1
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    :goto_0
    return-void
.end method

.method protected onRestart()V
    .locals 2

    .line 2241
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onRestart()V

    const-string v0, "myLogs"

    const-string v1, "ListMix: onRestart()"

    .line 2242
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2246
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->getAudioSuraNum()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    .line 2247
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->getAudioSuraNum()I

    move-result v0

    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_ListMiX;->getSuraFromResourcesToString(I)V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 2277
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 2278
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getApplication()Landroid/app/Application;

    move-result-object v0

    instance-of v0, v0, Ling/galgaev/quran/MyApp;

    if-eqz v0, :cond_0

    .line 2279
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iput-object p0, v0, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    .line 2281
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->toggle:Landroidx/appcompat/app/ActionBarDrawerToggle;

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->addDrawerListener(Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;)V

    const-string v0, "myLogs"

    const-string v1, "ListMix onResume()"

    .line 2284
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 2285
    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->thIsActivityVISIBLE:Z

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 2221
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 2222
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->getAudioSuraNum()I

    move-result v0

    const-string v1, "saveSuraNum"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2223
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    const-string v1, "saveAyaNum"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "myLogs"

    const-string v0, "onSaveInstanceState"

    .line 2225
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 0

    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 8

    .line 693
    new-instance v0, Ling/galgaev/quran/Q_ListMiX$4;

    invoke-direct {v0, p0}, Ling/galgaev/quran/Q_ListMiX$4;-><init>(Ling/galgaev/quran/Q_ListMiX;)V

    invoke-virtual {p1, v0}, Landroid/widget/AbsListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 825
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->TafsirVisibility:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->pngVisibility:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    or-int/2addr v0, v1

    if-eqz v0, :cond_5

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eqz p2, :cond_2

    if-eq p2, v1, :cond_1

    if-eq p2, v0, :cond_0

    goto/16 :goto_1

    .line 870
    :cond_0
    iput-boolean v1, p0, Ling/galgaev/quran/Q_ListMiX;->krutim:Z

    goto/16 :goto_1

    .line 864
    :cond_1
    iput-boolean v1, p0, Ling/galgaev/quran/Q_ListMiX;->krutim:Z

    goto :goto_1

    :cond_2
    const/4 p2, 0x0

    .line 832
    iput-boolean p2, p0, Ling/galgaev/quran/Q_ListMiX;->krutim:Z

    .line 834
    invoke-virtual {p1}, Landroid/widget/AbsListView;->getFirstVisiblePosition()I

    move-result v2

    .line 835
    invoke-virtual {p1}, Landroid/widget/AbsListView;->getChildCount()I

    move-result v3

    :goto_0
    if-ge p2, v3, :cond_5

    .line 841
    iget-object v4, p0, Ling/galgaev/quran/Q_ListMiX;->pngVisibility:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_3

    .line 842
    invoke-virtual {p1, p2}, Landroid/widget/AbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    const v6, 0x7f090171

    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 843
    invoke-virtual {v4}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_3

    add-int v6, v2, p2

    add-int/2addr v6, v1

    .line 844
    invoke-direct {p0, v6}, Ling/galgaev/quran/Q_ListMiX;->makeBitmap(I)Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 845
    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 851
    :cond_3
    iget-object v4, p0, Ling/galgaev/quran/Q_ListMiX;->TafsirVisibility:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_4

    iget-object v4, p0, Ling/galgaev/quran/Q_ListMiX;->Tafsir:[Ljava/lang/String;

    add-int v6, v2, p2

    aget-object v4, v4, v6

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v0, :cond_4

    .line 852
    invoke-virtual {p1, p2}, Landroid/widget/AbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    const v7, 0x7f090367

    invoke-virtual {v4, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 853
    invoke-virtual {v4}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_4

    .line 854
    iget-object v7, p0, Ling/galgaev/quran/Q_ListMiX;->Tafsir:[Ljava/lang/String;

    aget-object v6, v7, v6

    invoke-static {v6}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v6

    sget-object v7, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v4, v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 855
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    :cond_4
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_5
    :goto_1
    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 6

    .line 1624
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ListMiX onSharedPreferenceChanged  key = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "lastSura"

    .line 1627
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "lastAya"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    const-string v2, "last_QuranMode"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    const-string v2, "lastSuraInQuranMode"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "indent_text_group"

    .line 1631
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 1632
    invoke-interface {p1, p2, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->setListMargins(I)V

    return-void

    :cond_1
    const-string v0, "isFastScrollerOn_InlistMix"

    .line 1636
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1637
    iget-object p2, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/ListView;->setFastScrollEnabled(Z)V

    return-void

    :cond_2
    const-string v0, "TransVisibilityChb"

    .line 1642
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_3

    .line 1643
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v3, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->TafsirVisibility:Ljava/lang/Boolean;

    .line 1647
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->NomerSuri:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_ListMiX;->getSuraFromResourcesToString(Ljava/lang/String;)V

    :cond_3
    const-string v0, "ScreenOnAlways"

    .line 1651
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 1652
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    const/16 p2, 0x80

    if-eqz p1, :cond_4

    .line 1654
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    .line 1656
    :cond_4
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/Window;->clearFlags(I)V

    :goto_0
    return-void

    :cond_5
    const-string v0, "fon_listmix"

    .line 1664
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 1665
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ListMiX fon_listmix  key = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1666
    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "quran_read_background_yellow"

    invoke-interface {v1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1668
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v3, "drawable"

    const-string v5, "ing.galgaev.quran"

    invoke-virtual {v1, v0, v3, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1669
    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->linLay_base:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    :cond_6
    const-string v0, "Choose_Quran_text"

    .line 1674
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1675
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->loadPref_MushafVer()V

    .line 1676
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_ListMiX;->getArabicRes(I)V

    :cond_7
    const-string v0, "Choose_Perevod"

    .line 1680
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1681
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->verPerevod:Ljava/lang/String;

    .line 1685
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->resInst:Ling/galgaev/quran/common/KoranResInst;

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->verPerevod:Ljava/lang/String;

    iget v3, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-virtual {v0, v1, v3}, Ling/galgaev/quran/common/KoranResInst;->getTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->RUS:[Ljava/lang/String;

    .line 1688
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->verPerevod:Ljava/lang/String;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1689
    iput-boolean v2, p0, Ling/galgaev/quran/Q_ListMiX;->perevodNeedTochListner:Z

    goto :goto_1

    .line 1691
    :cond_8
    iput-boolean v4, p0, Ling/galgaev/quran/Q_ListMiX;->perevodNeedTochListner:Z

    :cond_9
    :goto_1
    const-string v0, "Choose_Tafsir"

    .line 1695
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1696
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->verTafsir:Ljava/lang/String;

    .line 1699
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->resInst:Ling/galgaev/quran/common/KoranResInst;

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->verTafsir:Ljava/lang/String;

    iget v3, p0, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-virtual {v0, v1, v3}, Ling/galgaev/quran/common/KoranResInst;->getOneSuraTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->Tafsir:[Ljava/lang/String;

    :cond_a
    const-string v0, "nightRead"

    .line 1702
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_b

    .line 1703
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_b

    .line 1705
    invoke-direct {p0, v4}, Ling/galgaev/quran/Q_ListMiX;->setBarNight(Z)V

    :cond_b
    const-string p2, "Group_Loading"

    .line 1710
    invoke-interface {p1, p2, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_c

    return-void

    .line 1714
    :cond_c
    invoke-direct {p0}, Ling/galgaev/quran/Q_ListMiX;->refresh_list_View()V

    .line 1716
    invoke-direct {p0}, Ling/galgaev/quran/Q_ListMiX;->dividerColor()V

    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 2253
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    const-string v0, "myLogs"

    const-string v1, "ListMix: onStart()"

    .line 2254
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2256
    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX;->playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-virtual {v1}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->bindServicePlayer()V

    .line 2257
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getApplication()Landroid/app/Application;

    move-result-object v1

    instance-of v1, v1, Ling/galgaev/quran/MyApp;

    if-eqz v1, :cond_0

    const-string v1, "ListMix: onStart() instanceof MyApp"

    .line 2258
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2259
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iput-object p0, v0, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    :cond_0
    const/4 v0, 0x1

    .line 2261
    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->thIsActivityVISIBLE:Z

    return-void
.end method

.method protected onStop()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "ListMix onSTOP"

    .line 2308
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2310
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->unBindService()V

    const/4 v0, 0x0

    .line 2312
    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->thIsActivityVISIBLE:Z

    .line 2314
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    return-void
.end method

.method public playAudio(I)V
    .locals 1

    .line 2495
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->playAyaNow(I)V

    return-void
.end method

.method public rangeSelected(III)V
    .locals 3

    .line 2012
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x1

    if-eq p3, v1, :cond_3

    const/4 v2, 0x2

    if-eq p3, v2, :cond_1

    const/4 v0, 0x3

    if-eq p3, v0, :cond_0

    goto :goto_2

    .line 2030
    :cond_0
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/Q_ListMiX;->shareListElementsInPic(II)V

    goto :goto_2

    :cond_1
    sub-int/2addr p1, v1

    :goto_0
    add-int/lit8 p3, p2, -0x1

    if-gt p1, p3, :cond_2

    .line 2025
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->getShareModel(I)Ling/galgaev/quran/objects/ModelShareQuran;

    move-result-object p3

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 2026
    :cond_2
    new-instance p1, Ling/galgaev/quran/common/SharingCopyQuran;

    invoke-direct {p1, p0, v0}, Ling/galgaev/quran/common/SharingCopyQuran;-><init>(Landroid/content/Context;Ljava/util/List;)V

    invoke-virtual {p1}, Ling/galgaev/quran/common/SharingCopyQuran;->copyNow()V

    goto :goto_2

    :cond_3
    sub-int/2addr p1, v1

    :goto_1
    add-int/lit8 p3, p2, -0x1

    if-gt p1, p3, :cond_4

    .line 2019
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->getShareModel(I)Ling/galgaev/quran/objects/ModelShareQuran;

    move-result-object p3

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 2020
    :cond_4
    new-instance p1, Ling/galgaev/quran/common/SharingCopyQuran;

    invoke-direct {p1, p0, v0}, Ling/galgaev/quran/common/SharingCopyQuran;-><init>(Landroid/content/Context;Ljava/util/List;)V

    invoke-virtual {p1}, Ling/galgaev/quran/common/SharingCopyQuran;->shareNow()V

    :goto_2
    return-void
.end method

.method saveSuraAyaNum(II)V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "ListMix saveSuraAyaNum"

    .line 1760
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1762
    iget-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->isSilkaIzDrugihKnig:Z

    if-eqz v0, :cond_0

    return-void

    .line 1766
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "lastSura"

    .line 1767
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "lastAya"

    .line 1768
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string p2, "last_QuranMode"

    const-string v1, "ing.galgaev.quran_preferences"

    .line 1770
    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string p2, "lastSuraInQuranMode"

    .line 1771
    invoke-interface {v0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1772
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public scrolLV(I)V
    .locals 2

    .line 2173
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->TafsirVisibility:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2176
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setSelection(I)V

    goto :goto_0

    .line 2180
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/widget/ListView;->smoothScrollToPositionFromTop(II)V

    :goto_0
    return-void
.end method

.method public shareCopy(I)V
    .locals 1

    .line 1989
    new-instance v0, Ling/galgaev/quran/common/SharingCopyQuran;

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->getShareModel(I)Ling/galgaev/quran/objects/ModelShareQuran;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ling/galgaev/quran/common/SharingCopyQuran;-><init>(Landroid/content/Context;Ling/galgaev/quran/objects/ModelShareQuran;)V

    invoke-virtual {v0}, Ling/galgaev/quran/common/SharingCopyQuran;->copyNow()V

    return-void
.end method

.method public shareListElementsInPic(II)V
    .locals 1

    .line 1929
    new-instance v0, Landroid/os/StrictMode$VmPolicy$Builder;

    invoke-direct {v0}, Landroid/os/StrictMode$VmPolicy$Builder;-><init>()V

    .line 1930
    invoke-virtual {v0}, Landroid/os/StrictMode$VmPolicy$Builder;->build()Landroid/os/StrictMode$VmPolicy;

    move-result-object v0

    invoke-static {v0}, Landroid/os/StrictMode;->setVmPolicy(Landroid/os/StrictMode$VmPolicy;)V

    .line 1932
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/Q_ListMiX;->getWholeListViewItemsToBitmap(II)Landroid/graphics/Bitmap;

    move-result-object p1

    const-string p2, "other_share.png"

    .line 1934
    invoke-static {p0, p1, p2}, Ling/galgaev/quran/common/SharingCommon;->sharePic(Landroid/content/Context;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    return-void
.end method

.method public shareShare(I)V
    .locals 1

    .line 1984
    new-instance v0, Ling/galgaev/quran/common/SharingCopyQuran;

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_ListMiX;->getShareModel(I)Ling/galgaev/quran/objects/ModelShareQuran;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ling/galgaev/quran/common/SharingCopyQuran;-><init>(Landroid/content/Context;Ling/galgaev/quran/objects/ModelShareQuran;)V

    invoke-virtual {v0}, Ling/galgaev/quran/common/SharingCopyQuran;->shareNow()V

    return-void
.end method

.method public showDialogMushaf(Ljava/lang/String;)V
    .locals 3

    .line 2095
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "otKogoPrishel"

    const-string v2, "ing.galgaev.quran_preferences"

    .line 2096
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "audio_pref"

    const-string v2, "audio_nastr"

    .line 2097
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "whatext"

    .line 2098
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2100
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->dlgMushaf:Landroidx/appcompat/app/AppCompatDialogFragment;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatDialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 2101
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->dlgMushaf:Landroidx/appcompat/app/AppCompatDialogFragment;

    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->fragManager:Landroidx/fragment/app/FragmentManager;

    const-string v1, "dlgMushaf"

    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AppCompatDialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method public showDialogShareRange(II)V
    .locals 2

    .line 2039
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 2040
    new-instance v1, Ling/galgaev/quran/Q_ListMiX$10;

    invoke-direct {v1, p0, p1, p2}, Ling/galgaev/quran/Q_ListMiX$10;-><init>(Ling/galgaev/quran/Q_ListMiX;II)V

    const-wide/16 p1, 0x12c

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public showOther(II)V
    .locals 2

    .line 2086
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 2087
    const-class v1, Ling/galgaev/quran/activity/ShowOther;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "nomerSuri"

    .line 2088
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "nomerAya"

    .line 2089
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "otKogoPrishel"

    const-string p2, "ing.galgaev.quran_preferences"

    .line 2090
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 p1, 0x37

    .line 2091
    invoke-super {p0, v0, p1}, Landroidx/appcompat/app/AppCompatActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public showPereitiDialog(I)V
    .locals 2

    .line 2145
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "SuraNumber"

    .line 2146
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2147
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->dlgGoTo:Landroidx/appcompat/app/AppCompatDialogFragment;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatDialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 2148
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX;->dlgGoTo:Landroidx/appcompat/app/AppCompatDialogFragment;

    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->fragManager:Landroidx/fragment/app/FragmentManager;

    const-string v1, "dlgGoTo"

    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AppCompatDialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method public showPrefFastFonts()V
    .locals 3

    .line 2153
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 2154
    const-class v1, Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 2155
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_preferences"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "otKogoPrishel"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2156
    sget-object v1, Ling/galgaev/quran/Q_ListMiX;->imenaSHORT:[Ljava/lang/String;

    const-string v2, "imenaShort"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 2157
    sget-object v1, Ling/galgaev/quran/Q_ListMiX;->imenaFULL:[Ljava/lang/String;

    const-string v2, "imenaFull"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 2158
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_ListMiX;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method snackBarMessage(Landroid/view/View;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 1293
    invoke-static {p1, p2, v0}, Lcom/google/android/material/snackbar/Snackbar;->make(Landroid/view/View;Ljava/lang/CharSequence;I)Lcom/google/android/material/snackbar/Snackbar;

    move-result-object p1

    .line 1296
    invoke-virtual {p1}, Lcom/google/android/material/snackbar/Snackbar;->getView()Landroid/view/View;

    move-result-object p2

    const v0, 0x7f0902c6

    .line 1298
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    const/4 v0, -0x1

    .line 1299
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1300
    invoke-virtual {p1}, Lcom/google/android/material/snackbar/Snackbar;->show()V

    return-void
.end method

.method public someEvent(II)V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "ListMix someEvent \u041f\u0415\u0420\u0415\u0425\u041e\u0414"

    .line 1544
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1545
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->lvMain:Landroid/widget/ListView;

    new-instance v1, Ling/galgaev/quran/Q_ListMiX$7;

    invoke-direct {v1, p0, p2, p1}, Ling/galgaev/quran/Q_ListMiX$7;-><init>(Ling/galgaev/quran/Q_ListMiX;II)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public startDialogDelayedTime(IZ)V
    .locals 2

    .line 2112
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 2113
    new-instance v1, Ling/galgaev/quran/Q_ListMiX$11;

    invoke-direct {v1, p0, p2, p1}, Ling/galgaev/quran/Q_ListMiX$11;-><init>(Ling/galgaev/quran/Q_ListMiX;ZI)V

    const-wide/16 p1, 0x12c

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method zagruz()V
    .locals 8

    const-string v0, "myLogs"

    const-string v1, "ListMix zagruz"

    .line 1779
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1780
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "ScreenOnAlways"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->screenOn:Z

    .line 1782
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v2, 0x1

    const-string v3, "TransVisibilityChb"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->TafsirVisibility:Ljava/lang/Boolean;

    .line 1783
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "ArabVisibilityChb"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->ArabVisibility:Ljava/lang/Boolean;

    .line 1784
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "PerevodVisibilityChb"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->PerevodVisibility:Ljava/lang/Boolean;

    .line 1785
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "PNGVisibilityChb"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->pngVisibility:Ljava/lang/Boolean;

    .line 1789
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "ArabReshapeChb"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->ArabReshape:Ljava/lang/Boolean;

    .line 1791
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "sizeFont_arab"

    const/16 v4, 0x12

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {p0, v0}, Ling/galgaev/quran/common/KoranResInst;->convertSpToPixels(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmArabic:I

    .line 1792
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "typeFont_Arab"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->bold_italicArabic:I

    .line 1793
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "ArabCentre"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->ArabInCentre:I

    .line 1794
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const v3, -0xcdcdce

    const-string v4, "colorFont_arab"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->colorArabic:I

    .line 1795
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v4, "sizeInterval_arab"

    const/16 v5, 0xc

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v4, 0x41200000    # 10.0f

    div-float/2addr v0, v4

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->intervalArabic:F

    .line 1796
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->resInst:Ling/galgaev/quran/common/KoranResInst;

    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    sget-object v6, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    const-string v7, "ChooseFont_Arab"

    invoke-interface {v5, v7, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ling/galgaev/quran/common/KoranResInst;->getTahrirFontID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->idFontTL:I

    .line 1798
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const/16 v5, 0xf

    const-string v6, "sizeFont_Perevod"

    invoke-interface {v0, v6, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmPerevod:I

    .line 1799
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v6, "sizeFont_Tafsir"

    const/16 v7, 0x10

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmTafsir:I

    .line 1800
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v6, "sizeFont_Numerator"

    invoke-interface {v0, v6, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmNum:I

    .line 1802
    invoke-virtual {p0}, Ling/galgaev/quran/Q_ListMiX;->loadPref_MushafVer()V

    .line 1804
    iget-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->isEveryWord:Z

    const/4 v5, 0x3

    if-eqz v0, :cond_1

    .line 1805
    iput v2, p0, Ling/galgaev/quran/Q_ListMiX;->wordsMushafVer:I

    .line 1807
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->verMushaf:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v6, v6, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v6, 0x2

    if-eqz v0, :cond_0

    .line 1808
    iput v6, p0, Ling/galgaev/quran/Q_ListMiX;->wordsMushafVer:I

    goto :goto_0

    .line 1809
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->verMushaf:Ljava/lang/String;

    sget-object v7, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v7, v7, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1810
    iput-boolean v2, p0, Ling/galgaev/quran/Q_ListMiX;->isEveryWordTranslate:Z

    .line 1811
    iput v5, p0, Ling/galgaev/quran/Q_ListMiX;->wordsMushafVer:I

    .line 1812
    iget v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmPerevod:I

    add-int/2addr v0, v6

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->rzmPerevod:I

    .line 1813
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->words:Ling/galgaev/quran/common/WordByWordTahrir;

    if-eqz v0, :cond_1

    .line 1814
    invoke-virtual {v0}, Ling/galgaev/quran/common/WordByWordTahrir;->zagruz()V

    .line 1818
    :cond_1
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v6, "link_Switch"

    invoke-interface {v0, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->link:Z

    .line 1819
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v6, "open_Other_InListmix"

    invoke-interface {v0, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->isShowOther:Z

    .line 1820
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v6, "isFastScrollerOn_InlistMix"

    invoke-interface {v0, v6, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->isFastScrollerOn:Z

    .line 1821
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v6, "Sledovat_chtec"

    invoke-interface {v0, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->isSledovat_chtec:Z

    .line 1822
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v6, "Podkrashivat_za_chtecom"

    invoke-interface {v0, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->podkrashivat_chitaemoe:Z

    .line 1825
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v6, "Style_Number_Arabic"

    invoke-interface {v0, v6, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->numeratorDigits:Ljava/lang/Boolean;

    .line 1827
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v6, "dynamicTheme"

    invoke-interface {v0, v6, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->dynamicTheme:Z

    .line 1828
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v6, "nightRead"

    invoke-interface {v0, v6, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->nightRead:Z

    .line 1831
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v6, "two_fingers_work"

    invoke-interface {v0, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->isTwoFingersON:Z

    .line 1833
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v6, "Choose_Perevod"

    invoke-direct {p0, v6, v0}, Ling/galgaev/quran/Q_ListMiX;->textAvailableCheck(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->verPerevod:Ljava/lang/String;

    .line 1834
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v6, "Choose_Tafsir"

    invoke-direct {p0, v6, v0}, Ling/galgaev/quran/Q_ListMiX;->textAvailableCheck(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->verTafsir:Ljava/lang/String;

    .line 1838
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const v6, 0x78848484

    const-string v7, "colorDividerCentr"

    invoke-interface {v0, v7, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->colorDividerC:I

    .line 1839
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v7, "colorDividerLeft"

    invoke-interface {v0, v7, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->colorDividerL:I

    .line 1840
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v7, "colorDividerRight"

    invoke-interface {v0, v7, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->colorDividerR:I

    .line 1841
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v6, "heightDivider"

    invoke-interface {v0, v6, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->heightDivider:I

    .line 1845
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v6, "Fonts_style_on_off"

    invoke-interface {v0, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/Q_ListMiX;->bold_italic_ON:Z

    .line 1846
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v6, "typeFont_Tafsir"

    invoke-interface {v0, v6, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->bold_italicTafsir:I

    .line 1847
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v6, "typeFont_Perevod"

    invoke-interface {v0, v6, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->bold_italicPerevod:I

    .line 1848
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "typeFont_Numerator"

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->bold_italicNumerator:I

    .line 1853
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const/16 v2, 0x1e

    const-string v5, "indent_text_group"

    invoke-interface {v0, v5, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->txtOtstup:I

    .line 1856
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "TransCentre"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->TafsirInCentre:I

    .line 1857
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "PerevodCentre"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->PerevodInCentre:I

    .line 1858
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "NumeratorCentre"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->NumeratorInCentre:I

    .line 1860
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v1, "colorFont_Perevod"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->colorPerevod:I

    .line 1861
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v1, "colorFont_Tafsir"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->colorTafsir:I

    .line 1862
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const/high16 v1, 0x66000000

    const-string v2, "colorFont_Numerator"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->colorNum:I

    .line 1866
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const/16 v1, 0xa

    const-string v2, "sizeInterval_Perevod"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v4

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->intervalPerevod:F

    .line 1867
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "sizeInterval_Tafsir"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v4

    iput v0, p0, Ling/galgaev/quran/Q_ListMiX;->intervalTafsir:F

    .line 1872
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "ChooseFont_Perevod"

    invoke-static {p0, v0, v2, v1}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->shriftPerevod:Landroid/graphics/Typeface;

    .line 1873
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "ChooseFont_Tafsir"

    invoke-static {p0, v0, v2, v1}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->shriftTafsir:Landroid/graphics/Typeface;

    .line 1874
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->FONT_KEY_NUMERATOR:Ljava/lang/String;

    invoke-static {p0, v0, v2, v1}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_ListMiX;->shriftNum:Landroid/graphics/Typeface;

    return-void
.end method
