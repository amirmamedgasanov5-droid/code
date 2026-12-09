.class public Ling/galgaev/quran/activity/Common_Page_Activity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Common_Page_Activity.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final COMMON:Ljava/lang/String; = "pref_Common"

.field static final SALAVAT:Ljava/lang/String; = "(\u0441\u0430\u0301\u043b\u043b\u044f \u041b\u043b\u0430\u0301\u0445\u0443 \u2018\u0430\u043b\u0435\u0301\u0439\u0445\u0438 \u0432\u0430 \u0441\u0430\u0301\u043b\u043b\u044f\u043c)"

.field static final SALAVAT_RU:Ljava/lang/String; = "\u0434\u0430 \u0431\u043b\u0430\u0433\u043e\u0441\u043b\u043e\u0432\u0438\u0442 \u0435\u0433\u043e \u0410\u043b\u043b\u0430\u0445 \u0438 \u043f\u0440\u0438\u0432\u0435\u0442\u0441\u0442\u0432\u0443\u0435\u0442, "

.field public static final imenaFULL:[Ljava/lang/String;

.field public static final imenaSHORT:[Ljava/lang/String;


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field collapsingToolbarLayout:Lcom/google/android/material/appbar/CollapsingToolbarLayout;

.field private coordinatorLayout:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

.field private fabs:Ling/galgaev/quran/common/FABS_Common;

.field private fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

.field imenaSytanic:[Ljava/lang/String;

.field isMovingDetectCount:I

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;

.field private pageAdapter:Ling/galgaev/quran/adapters/CommonPageObjectAdapter;

.field propuskTochChangeFontSize:I

.field sPref:Landroid/content/SharedPreferences;

.field start_X:F

.field start_Y:F

.field private textFromPage:Ljava/lang/StringBuilder;

.field private toolbar:Landroidx/appcompat/widget/Toolbar;

.field tts:Ling/galgaev/quran/common/RU_TTS;

.field x:F

.field y:F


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

    const-string v4, ""

    const/4 v5, 0x2

    aput-object v4, v1, v5

    .line 46
    sput-object v1, Ling/galgaev/quran/activity/Common_Page_Activity;->imenaSHORT:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u0410\u0440\u0430\u0431\u0441\u043a\u0438\u0439"

    aput-object v1, v0, v2

    const-string v1, "\u041f\u0435\u0440\u0435\u0432\u043e\u0434"

    aput-object v1, v0, v3

    aput-object v4, v0, v5

    .line 47
    sput-object v0, Ling/galgaev/quran/activity/Common_Page_Activity;->imenaFULL:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const-string v0, "myLogs"

    .line 44
    iput-object v0, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method private crutimDownActions()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "\u0438\u0434\u0435\u043c Down - \u043b\u0438\u0441\u0442\u0430\u0435\u043c \u0432\u043d\u0438\u0437 "

    .line 579
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 580
    iget-object v0, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->fabs:Ling/galgaev/quran/common/FABS_Common;

    invoke-virtual {v0}, Ling/galgaev/quran/common/FABS_Common;->scrollShow()V

    return-void
.end method

.method private crutimUpActions()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "\u0438\u0434\u0435\u043c UP - \u043b\u0438\u0441\u0442\u0430\u0435\u043c \u0432\u0432\u0435\u0440\u0445  "

    .line 573
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 574
    iget-object v0, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->fabs:Ling/galgaev/quran/common/FABS_Common;

    invoke-virtual {v0}, Ling/galgaev/quran/common/FABS_Common;->scrollClose()V

    return-void
.end method

.method private fontSizeChange(F)V
    .locals 1

    .line 584
    iget-object v0, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->pageAdapter:Ling/galgaev/quran/adapters/CommonPageObjectAdapter;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->fontSizeTwoFingers(F)V

    return-void
.end method

.method private getText()Ljava/lang/String;
    .locals 6

    .line 105
    iget-object v0, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nPager"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v2}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 107
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->textFromPage:Ljava/lang/StringBuilder;

    .line 108
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Common_Page_Activity;->getTextFromPage(Landroid/view/ViewGroup;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    const-string v2, "[\\p{InArabic}]"

    .line 111
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "(\u0441\u0430\u0301\u043b\u043b\u044f \u041b\u043b\u0430\u0301\u0445\u0443 \u2018\u0430\u043b\u0435\u0301\u0439\u0445\u0438 \u0432\u0430 \u0441\u0430\u0301\u043b\u043b\u044f\u043c)"

    const-string v3, "\u0434\u0430 \u0431\u043b\u0430\u0433\u043e\u0441\u043b\u043e\u0432\u0438\u0442 \u0435\u0433\u043e \u0410\u043b\u043b\u0430\u0445 \u0438 \u043f\u0440\u0438\u0432\u0435\u0442\u0441\u0442\u0432\u0443\u0435\u0442, "

    .line 112
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u25e2"

    .line 113
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u25b2"

    .line 114
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "#"

    .line 115
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 117
    iget-object v2, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->tts:Ling/galgaev/quran/common/RU_TTS;

    invoke-virtual {v2}, Ling/galgaev/quran/common/RU_TTS;->isYandexTTS()Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, " \u0442.\u043f."

    const-string v3, " \u0442\u043e\u043c\u0443 \u043f\u043e\u0434\u043e\u0431\u043d\u043e\u0435 "

    .line 119
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, " \u0442.\u0434."

    const-string v3, " \u0442\u0430\u043a \u0434\u0430\u043b\u0435\u0435 "

    .line 120
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, " \u043f\u0440."

    const-string v3, " \u043f\u0440\u043e\u0447\u0435\u0435 "

    .line 121
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, " \u0433. "

    const-string v3, " \u0433\u043e\u0434 "

    .line 122
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, " \u0433.\u0445. "

    const-string v3, " \u0433\u043e\u0434 \u0445\u0438\u0434\u0436\u0440\u044b "

    .line 123
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, " \u0434\u0440. "

    const-string v3, " \u0434\u0440\u0443\u0433\u043e\u0435 "

    .line 124
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, " \u0441\u043c. "

    const-string v3, " \u0441\u043c\u043e\u0442\u0440\u0438 "

    .line 125
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u0445\u0430\u0434\u0438\u0441"

    const-string v3, "\u0425\u0430 \u0434\u0438\u0441"

    .line 126
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u2116"

    const-string v3, " \u043d\u043e\u043c\u0435\u0440 "

    .line 127
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "."

    const-string v3, "("

    .line 128
    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v3, ","

    const-string v4, ")"

    .line 129
    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "\u0413\u043e\u0441\u043f\u043e\u0434\u043e\u043c"

    const-string v5, "\u0413\u043e\u0441\u043f\u0430 \u0434\u0430\u043c"

    .line 130
    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "XI"

    const-string v5, "11"

    .line 132
    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "IX"

    const-string v5, "9"

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "X"

    const-string v5, "10"

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "VIII"

    const-string v5, "8"

    .line 133
    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "VII"

    const-string v5, "7"

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "VI"

    const-string v5, "6"

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "IV"

    const-string v5, "4"

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "V"

    const-string v5, "5"

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "III"

    const-string v5, "3"

    .line 134
    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "II"

    const-string v5, "2"

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "I"

    const-string v5, "1"

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "["

    .line 136
    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "]"

    .line 137
    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\u00ab"

    .line 138
    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u00bb"

    .line 139
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 142
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "     "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private perviiPuskCheck()V
    .locals 4

    .line 87
    iget-object v0, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "perviipusk"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_0

    .line 89
    iget-object v0, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v3, 0x1

    .line 90
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "fon_listmix"

    const-string v3, "back_24"

    .line 92
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "nightRead"

    .line 93
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 94
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method private setBarNight(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 376
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p1, v0, :cond_0

    .line 377
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Common_Page_Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v0, 0x7f060029

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    :cond_0
    return-void
.end method

.method private shareApp()V
    .locals 0

    .line 455
    invoke-static {p0}, Ling/galgaev/quran/common/SharingCommon;->shareAPP(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 496
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->y:F

    .line 497
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->x:F

    .line 498
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 499
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_5

    .line 502
    iget-object v1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->coordinatorLayout:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v1, p1}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    if-eqz v0, :cond_4

    if-eq v0, v4, :cond_3

    if-eq v0, v2, :cond_0

    goto/16 :goto_0

    .line 514
    :cond_0
    iget p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->start_Y:F

    iget v0, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->y:F

    iget v1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->start_X:F

    iget v5, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->x:F

    invoke-static {p1, v0, v1, v5}, Ling/galgaev/quran/common/FingerDirection;->get(FFFF)Ling/galgaev/quran/common/FingerDirection;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 519
    sget-object v0, Ling/galgaev/quran/activity/Common_Page_Activity$2;->$SwitchMap$ing$galgaev$quran$common$FingerDirection:[I

    invoke-virtual {p1}, Ling/galgaev/quran/common/FingerDirection;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/high16 v0, 0x42480000    # 50.0f

    if-eq p1, v4, :cond_1

    if-eq p1, v2, :cond_2

    goto :goto_0

    .line 522
    :cond_1
    iget p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->start_Y:F

    sub-float/2addr p1, v0

    iget v1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->y:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_2

    .line 523
    invoke-direct {p0}, Ling/galgaev/quran/activity/Common_Page_Activity;->crutimUpActions()V

    .line 526
    :cond_2
    iget p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->start_Y:F

    add-float/2addr p1, v0

    iget v0, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->y:F

    cmpg-float p1, p1, v0

    if-gez p1, :cond_8

    .line 527
    invoke-direct {p0}, Ling/galgaev/quran/activity/Common_Page_Activity;->crutimDownActions()V

    goto :goto_0

    .line 536
    :cond_3
    iput v3, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->isMovingDetectCount:I

    goto :goto_0

    .line 508
    :cond_4
    iget p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->y:F

    iput p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->start_Y:F

    .line 509
    iget p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->x:F

    iput p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->start_X:F

    goto :goto_0

    :cond_5
    if-ne v1, v2, :cond_8

    .line 542
    iget v1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->isMovingDetectCount:I

    add-int/2addr v1, v4

    iput v1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->isMovingDetectCount:I

    const/16 v5, 0x17

    if-ge v1, v5, :cond_6

    return v3

    .line 545
    :cond_6
    iget v1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->propuskTochChangeFontSize:I

    add-int/2addr v1, v4

    iput v1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->propuskTochChangeFontSize:I

    .line 546
    iget v1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->propuskTochChangeFontSize:I

    if-le v1, v4, :cond_7

    .line 547
    iput v3, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->propuskTochChangeFontSize:I

    return v3

    :cond_7
    and-int/lit8 v1, v0, 0x8

    .line 552
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    if-ne v0, v2, :cond_8

    const/4 v0, -0x1

    if-eq v1, v0, :cond_8

    .line 560
    :try_start_0
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sub-float/2addr v0, p1

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Common_Page_Activity;->fontSizeChange(F)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "myLogs"

    const-string v0, ", IllegalArgumentException"

    .line 563
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    :goto_0
    return v3
.end method

.method public getTextFromPage(Landroid/view/ViewGroup;)Ljava/lang/String;
    .locals 6

    .line 154
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_5

    .line 157
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 158
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_3

    .line 161
    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getId()I

    move-result v3

    const v4, 0x7f090338

    if-ne v3, v4, :cond_0

    goto/16 :goto_1

    .line 164
    :cond_0
    invoke-virtual {v2}, Landroid/widget/TextView;->getId()I

    move-result v3

    const v4, 0x7f0903c3

    if-ne v3, v4, :cond_1

    .line 166
    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ":"

    .line 169
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_4

    .line 170
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0421\u0443\u0440\u0430,"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". ."

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 171
    iget-object v4, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->textFromPage:Ljava/lang/StringBuilder;

    const-string v5, " \u0430\u044f\u0442 "

    invoke-virtual {v2, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, " - "

    const-string v5, "."

    invoke-virtual {v2, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 174
    :cond_1
    invoke-virtual {v2}, Landroid/widget/TextView;->getId()I

    move-result v3

    const v4, 0x7f09033c

    if-ne v3, v4, :cond_2

    goto :goto_1

    .line 180
    :cond_2
    iget-object v3, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->textFromPage:Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n \n"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 183
    :cond_3
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_4

    .line 184
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Ling/galgaev/quran/activity/Common_Page_Activity;->getTextFromPage(Landroid/view/ViewGroup;)Ljava/lang/String;

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 189
    :cond_5
    iget-object p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->textFromPage:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 61
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 77
    :pswitch_0
    iget-object p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->tts:Ling/galgaev/quran/common/RU_TTS;

    invoke-direct {p0}, Ling/galgaev/quran/activity/Common_Page_Activity;->getText()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Ling/galgaev/quran/common/RU_TTS;->speech(Ljava/lang/String;I)V

    goto :goto_0

    .line 68
    :pswitch_1
    iget-object p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {p1}, Ling/galgaev/quran/common/ThemeFontsConfig;->dayNightSwitch()V

    goto :goto_0

    .line 64
    :pswitch_2
    invoke-direct {p0}, Ling/galgaev/quran/activity/Common_Page_Activity;->shareApp()V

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

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 237
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 239
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Common_Page_Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    const p1, 0x7f0c0030

    .line 245
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Common_Page_Activity;->setContentView(I)V

    const p1, 0x7f0900bd

    .line 247
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Common_Page_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    iput-object p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->collapsingToolbarLayout:Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    const p1, 0x7f0900c4

    .line 248
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Common_Page_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iput-object p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->coordinatorLayout:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    const p1, 0x7f090329

    .line 250
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Common_Page_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    iput-object p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    .line 251
    iget-object p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Common_Page_Activity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 253
    new-instance p1, Ling/galgaev/quran/common/FABS_Common;

    invoke-direct {p1, p0}, Ling/galgaev/quran/common/FABS_Common;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->fabs:Ling/galgaev/quran/common/FABS_Common;

    .line 255
    new-instance p1, Ling/galgaev/quran/common/ThemeFontsConfig;

    const-string v0, "pref_Common"

    invoke-direct {p1, p0, v0}, Ling/galgaev/quran/common/ThemeFontsConfig;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    const/4 p1, 0x0

    .line 257
    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/activity/Common_Page_Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->sPref:Landroid/content/SharedPreferences;

    .line 258
    iget-object v1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "nightRead"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 259
    invoke-direct {p0, v1}, Ling/galgaev/quran/activity/Common_Page_Activity;->setBarNight(Z)V

    .line 261
    invoke-direct {p0}, Ling/galgaev/quran/activity/Common_Page_Activity;->perviiPuskCheck()V

    .line 266
    new-instance v1, Ling/galgaev/quran/common/RU_TTS;

    invoke-direct {v1, p0, v0}, Ling/galgaev/quran/common/RU_TTS;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->tts:Ling/galgaev/quran/common/RU_TTS;

    .line 278
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Common_Page_Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "page"

    .line 279
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "id_res_names"

    .line 280
    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 282
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Common_Page_Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    .line 284
    new-instance v3, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;

    invoke-direct {v3, p0, v2}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    iput-object v3, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->pageAdapter:Ling/galgaev/quran/adapters/CommonPageObjectAdapter;

    const v2, 0x7f0900be

    .line 286
    invoke-virtual {p0, v2}, Ling/galgaev/quran/activity/Common_Page_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/viewpager/widget/ViewPager;

    iput-object v2, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 289
    iget-object v2, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v3, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->pageAdapter:Ling/galgaev/quran/adapters/CommonPageObjectAdapter;

    invoke-virtual {v2, v3}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 290
    iget-object v2, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v2, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    const-string v2, "glavi"

    .line 293
    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 295
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Common_Page_Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->imenaSytanic:[Ljava/lang/String;

    .line 298
    iget-object p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->collapsingToolbarLayout:Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    iget-object v0, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->imenaSytanic:[Ljava/lang/String;

    aget-object v0, v0, v1

    invoke-virtual {p1, v0}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    .line 301
    iget-object p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v0, Ling/galgaev/quran/activity/Common_Page_Activity$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Common_Page_Activity$1;-><init>(Ling/galgaev/quran/activity/Common_Page_Activity;)V

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 322
    iget-object p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v0, Lcom/ToxicBakery/viewpager/transforms/CubeOutTransformer;

    invoke-direct {v0}, Lcom/ToxicBakery/viewpager/transforms/CubeOutTransformer;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Landroidx/viewpager/widget/ViewPager;->setPageTransformer(ZLandroidx/viewpager/widget/ViewPager$PageTransformer;)V

    .line 323
    iget-object p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 384
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Common_Page_Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const/high16 v1, 0x7f0d0000

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 386
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method protected onDestroy()V
    .locals 1

    .line 590
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 592
    iget-object v0, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 593
    iget-object v0, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->tts:Ling/galgaev/quran/common/RU_TTS;

    invoke-virtual {v0}, Ling/galgaev/quran/common/RU_TTS;->kill_TTS()V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    .line 393
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const-string v1, "pref_Common"

    const-string v2, "otKogoPrishel"

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    .line 409
    :sswitch_0
    invoke-direct {p0}, Ling/galgaev/quran/activity/Common_Page_Activity;->shareApp()V

    goto :goto_0

    .line 398
    :sswitch_1
    iget-object v0, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->tts:Ling/galgaev/quran/common/RU_TTS;

    invoke-virtual {v0}, Ling/galgaev/quran/common/RU_TTS;->switch_TTS()V

    goto :goto_0

    .line 415
    :sswitch_2
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 416
    const-class v3, Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-virtual {v0, p0, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 417
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 418
    sget-object v1, Ling/galgaev/quran/activity/Common_Page_Activity;->imenaSHORT:[Ljava/lang/String;

    const-string v2, "imenaShort"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 419
    sget-object v1, Ling/galgaev/quran/activity/Common_Page_Activity;->imenaFULL:[Ljava/lang/String;

    const-string v2, "imenaFull"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 420
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Common_Page_Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 430
    :sswitch_3
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 431
    const-class v3, Ling/galgaev/quran/activity/PrefFastBack;

    invoke-virtual {v0, p0, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 432
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 433
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Common_Page_Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 442
    :sswitch_4
    iget-object v0, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {v0}, Ling/galgaev/quran/common/ThemeFontsConfig;->dayNightSwitch()V

    .line 451
    :goto_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    :sswitch_data_0
    .sparse-switch
        0x7f090124 -> :sswitch_4
        0x7f09013f -> :sswitch_3
        0x7f090141 -> :sswitch_2
        0x7f090145 -> :sswitch_1
        0x7f090148 -> :sswitch_0
    .end sparse-switch
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 2

    .line 460
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Krepost onSharedPreferenceChanged  key = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "TTS_ver"

    .line 462
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 463
    iget-object p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->tts:Ling/galgaev/quran/common/RU_TTS;

    invoke-virtual {p1}, Ling/galgaev/quran/common/RU_TTS;->reload()V

    return-void

    :cond_0
    const-string v0, "nightRead"

    .line 468
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 p2, 0x0

    .line 469
    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    .line 471
    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/Common_Page_Activity;->setBarNight(Z)V

    .line 474
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->pageAdapter:Ling/galgaev/quran/adapters/CommonPageObjectAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->changeVISIBILITY()V

    .line 476
    iget-object p1, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    .line 477
    iget-object p2, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->pageAdapter:Ling/galgaev/quran/adapters/CommonPageObjectAdapter;

    invoke-virtual {p2, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 478
    iget-object p2, p0, Ling/galgaev/quran/activity/Common_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p2, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method
