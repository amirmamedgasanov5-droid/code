.class public Ling/galgaev/quran/Q_VisualAya$Content;
.super Landroid/widget/ScrollView;
.source "Q_VisualAya.java"

# interfaces
.implements Landroid/view/View$OnSystemUiVisibilityChangeListener;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/ViewSwitcher$ViewFactory;
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/Q_VisualAya;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Content"
.end annotation


# instance fields
.field anim:Ling/galgaev/quran/saview/SAnimator;

.field chekAndRunScroller:Ljava/lang/Runnable;

.field private childHeight:I

.field private colorThread:Ljava/lang/Thread;

.field ctx:Landroid/content/Context;

.field defSaturation:F

.field handlerAutoScroll:Landroid/os/Handler;

.field hsvColor:[F

.field private isAnimationDemoON:Z

.field private isAnimationOn_StopAya:Z

.field isClipNiceMode:Z

.field public isDynColor:Z

.field isNavigationHide:Z

.field public isTextUIChangesON:Z

.field lpText:Landroid/widget/RelativeLayout$LayoutParams;

.field mAyaNumAudio:I

.field mAyaNumText:I

.field mBaseSystemUiVisibility:I

.field mKolAya:[I

.field mLastSystemUiVis:I

.field mNavHider:Ljava/lang/Runnable;

.field mNavVisible:Z

.field mPlayerBts:Landroid/widget/LinearLayout;

.field mPlayerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

.field mSeekView:Landroid/widget/SeekBar;

.field mSuraNum:I

.field mTextSwitch:Landroid/widget/TextSwitcher;

.field mTvSeekView:Landroid/widget/TextView;

.field nomerAyaCont:I

.field nomerSuriCont:I

.field nowColor:I

.field private nowMenuIsVisible:Z

.field private nowSaturation:F

.field private nowValue:F

.field relLayoutText:Landroid/widget/RelativeLayout;

.field rootClass:Ling/galgaev/quran/Q_VisualAya;

.field scrollChetchik:I

.field scrolling:Ljava/lang/Runnable;

.field shakeanimation:Landroid/view/animation/Animation;

.field tfKaligraf:Landroid/graphics/Typeface;

.field private thisScrollView:Landroid/widget/ScrollView;

.field private vremyAyta:I

.field private waitStartScroll:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5

    .line 1790
    invoke-direct {p0, p1, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x1

    .line 1759
    iput-boolean p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isTextUIChangesON:Z

    const/4 v0, 0x0

    .line 1769
    iput-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isNavigationHide:Z

    iput-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isClipNiceMode:Z

    const/16 v1, 0x500

    .line 1773
    iput v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mBaseSystemUiVisibility:I

    .line 1775
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->handlerAutoScroll:Landroid/os/Handler;

    .line 1776
    new-instance v1, Ling/galgaev/quran/Q_VisualAya$Content$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/Q_VisualAya$Content$1;-><init>(Ling/galgaev/quran/Q_VisualAya$Content;)V

    iput-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mNavHider:Ljava/lang/Runnable;

    .line 1786
    iput-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isAnimationOn_StopAya:Z

    .line 1787
    iput-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isAnimationDemoON:Z

    const/16 v1, 0x3e8

    .line 2141
    iput v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->waitStartScroll:I

    const/16 v1, 0xb3

    .line 2343
    iput v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowColor:I

    const v1, 0x3f59999a    # 0.85f

    .line 2344
    iput v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->defSaturation:F

    .line 2345
    iget v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->defSaturation:F

    iput v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowSaturation:F

    const/high16 v2, 0x3f800000    # 1.0f

    .line 2346
    iput v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowValue:F

    const/4 v3, 0x3

    new-array v3, v3, [F

    const/high16 v4, 0x432e0000    # 174.0f

    aput v4, v3, v0

    aput v1, v3, p2

    const/4 p2, 0x2

    aput v2, v3, p2

    .line 2348
    iput-object v3, p0, Ling/galgaev/quran/Q_VisualAya$Content;->hsvColor:[F

    .line 2655
    new-instance p2, Ling/galgaev/quran/Q_VisualAya$Content$3;

    invoke-direct {p2, p0}, Ling/galgaev/quran/Q_VisualAya$Content$3;-><init>(Ling/galgaev/quran/Q_VisualAya$Content;)V

    iput-object p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->chekAndRunScroller:Ljava/lang/Runnable;

    .line 2673
    new-instance p2, Ling/galgaev/quran/Q_VisualAya$Content$4;

    invoke-direct {p2, p0}, Ling/galgaev/quran/Q_VisualAya$Content$4;-><init>(Ling/galgaev/quran/Q_VisualAya$Content;)V

    iput-object p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->scrolling:Ljava/lang/Runnable;

    .line 1791
    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->ctx:Landroid/content/Context;

    .line 1792
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->ctx:Landroid/content/Context;

    check-cast p1, Ling/galgaev/quran/Q_VisualAya;

    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    .line 1794
    iput-object p0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->thisScrollView:Landroid/widget/ScrollView;

    .line 1795
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya$Content;->napolnitel()V

    .line 1797
    invoke-virtual {p0, p0}, Ling/galgaev/quran/Q_VisualAya$Content;->setOnSystemUiVisibilityChangeListener(Landroid/view/View$OnSystemUiVisibilityChangeListener;)V

    .line 1799
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string p2, "fonts/Islamic.ttf"

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->tfKaligraf:Landroid/graphics/Typeface;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/Q_VisualAya$Content;IZ)V
    .locals 0

    .line 1746
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/Q_VisualAya$Content;->textSetShadow(IZ)V

    return-void
.end method

.method static synthetic access$1800(Ling/galgaev/quran/Q_VisualAya$Content;)Ljava/lang/Thread;
    .locals 0

    .line 1746
    iget-object p0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->colorThread:Ljava/lang/Thread;

    return-object p0
.end method

.method static synthetic access$1900(Ling/galgaev/quran/Q_VisualAya$Content;)F
    .locals 0

    .line 1746
    iget p0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowValue:F

    return p0
.end method

.method static synthetic access$2100(Ling/galgaev/quran/Q_VisualAya$Content;)Z
    .locals 0

    .line 1746
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya$Content;->canScroll()Z

    move-result p0

    return p0
.end method

.method static synthetic access$2200(Ling/galgaev/quran/Q_VisualAya$Content;)I
    .locals 0

    .line 1746
    iget p0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->vremyAyta:I

    return p0
.end method

.method static synthetic access$2202(Ling/galgaev/quran/Q_VisualAya$Content;I)I
    .locals 0

    .line 1746
    iput p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->vremyAyta:I

    return p1
.end method

.method static synthetic access$2300(Ling/galgaev/quran/Q_VisualAya$Content;)I
    .locals 0

    .line 1746
    iget p0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->childHeight:I

    return p0
.end method

.method static synthetic access$2400(Ling/galgaev/quran/Q_VisualAya$Content;)I
    .locals 0

    .line 1746
    iget p0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->waitStartScroll:I

    return p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/Q_VisualAya$Content;)F
    .locals 0

    .line 1746
    iget p0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowSaturation:F

    return p0
.end method

.method static synthetic access$302(Ling/galgaev/quran/Q_VisualAya$Content;F)F
    .locals 0

    .line 1746
    iput p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowSaturation:F

    return p1
.end method

.method static synthetic access$700(Ling/galgaev/quran/Q_VisualAya$Content;)Z
    .locals 0

    .line 1746
    iget-boolean p0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isAnimationOn_StopAya:Z

    return p0
.end method

.method static synthetic access$800(Ling/galgaev/quran/Q_VisualAya$Content;)Z
    .locals 0

    .line 1746
    iget-boolean p0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isAnimationDemoON:Z

    return p0
.end method

.method static synthetic access$900(Ling/galgaev/quran/Q_VisualAya$Content;)Z
    .locals 0

    .line 1746
    iget-boolean p0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowMenuIsVisible:Z

    return p0
.end method

.method private canScroll()Z
    .locals 4

    const/4 v0, 0x0

    .line 2643
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya$Content;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 2646
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->childHeight:I

    .line 2647
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya$Content;->getHeight()I

    move-result v1

    iget v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->childHeight:I

    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya$Content;->getPaddingTop()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya$Content;->getPaddingBottom()I

    move-result v3

    add-int/2addr v2, v3

    if-ge v1, v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private gotovimCaligraph(I)V
    .locals 4

    .line 2004
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextSwitcher;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 2005
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->tfKaligraf:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    int-to-float p1, p1

    .line 2006
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    .line 2007
    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2009
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/TextSwitcher;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 2010
    iget-object v3, p0, Ling/galgaev/quran/Q_VisualAya$Content;->tfKaligraf:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2011
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2012
    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    return-void
.end method

.method private napolnitel()V
    .locals 6

    const/4 v0, 0x0

    .line 1850
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya$Content;->setVerticalScrollBarEnabled(Z)V

    const/4 v1, 0x1

    .line 1854
    invoke-virtual {p0, v1}, Ling/galgaev/quran/Q_VisualAya$Content;->setFillViewport(Z)V

    .line 1856
    new-instance v2, Landroid/widget/RelativeLayout;

    iget-object v3, p0, Ling/galgaev/quran/Q_VisualAya$Content;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->relLayoutText:Landroid/widget/RelativeLayout;

    .line 1864
    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->relLayoutText:Landroid/widget/RelativeLayout;

    invoke-virtual {v2, p0}, Landroid/widget/RelativeLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1867
    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->ctx:Landroid/content/Context;

    const/high16 v3, 0x10a0000

    invoke-static {v2, v3}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v2

    .line 1868
    iget-object v3, p0, Ling/galgaev/quran/Q_VisualAya$Content;->ctx:Landroid/content/Context;

    const v4, 0x10a0001

    invoke-static {v3, v4}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v3

    .line 1870
    iget-object v4, p0, Ling/galgaev/quran/Q_VisualAya$Content;->ctx:Landroid/content/Context;

    const v5, 0x7f01001f

    invoke-static {v4, v5}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v4

    iput-object v4, p0, Ling/galgaev/quran/Q_VisualAya$Content;->shakeanimation:Landroid/view/animation/Animation;

    .line 1872
    new-instance v4, Landroid/widget/TextSwitcher;

    iget-object v5, p0, Ling/galgaev/quran/Q_VisualAya$Content;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/TextSwitcher;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    .line 1873
    iget-object v4, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    invoke-virtual {v4, p0}, Landroid/widget/TextSwitcher;->setFactory(Landroid/widget/ViewSwitcher$ViewFactory;)V

    .line 1874
    iget-object v4, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    invoke-virtual {v4, v2}, Landroid/widget/TextSwitcher;->setInAnimation(Landroid/view/animation/Animation;)V

    .line 1875
    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    invoke-virtual {v2, v3}, Landroid/widget/TextSwitcher;->setOutAnimation(Landroid/view/animation/Animation;)V

    .line 1877
    new-instance v2, Ling/galgaev/quran/saview/SAnimator;

    iget-object v3, p0, Ling/galgaev/quran/Q_VisualAya$Content;->ctx:Landroid/content/Context;

    iget-object v4, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    invoke-direct {v2, v3, v4}, Ling/galgaev/quran/saview/SAnimator;-><init>(Landroid/content/Context;Landroid/widget/TextSwitcher;)V

    iput-object v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->anim:Ling/galgaev/quran/saview/SAnimator;

    .line 1882
    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    invoke-virtual {v2, v0}, Landroid/widget/TextSwitcher;->setMeasureAllChildren(Z)V

    .line 1884
    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    invoke-virtual {v2, v0}, Landroid/widget/TextSwitcher;->setClickable(Z)V

    .line 1887
    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextSwitcher;->setTag(Ljava/lang/Object;)V

    .line 1893
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iput-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->lpText:Landroid/widget/RelativeLayout$LayoutParams;

    .line 1895
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->lpText:Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v4, 0xd

    invoke-virtual {v1, v4, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 1896
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->lpText:Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v4, 0x3c

    invoke-virtual {v1, v4, v0, v4, v0}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 1898
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->relLayoutText:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    iget-object v4, p0, Ling/galgaev/quran/Q_VisualAya$Content;->lpText:Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v0, v1, v4}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1901
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1902
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->relLayoutText:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/Q_VisualAya$Content;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private newAYA_TEXTpos(I)V
    .locals 3

    .line 2087
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "*** Q_VisualAya newAYA_TEXTpos "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2091
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->handlerAutoScroll:Landroid/os/Handler;

    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->scrolling:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2092
    iput p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumText:I

    add-int/lit8 v0, p1, -0x1

    .line 2094
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya$Content;->setBaseTEXT(I)V

    .line 2096
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_VisualAya$Content;->synchTextAudio(I)V

    .line 2101
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-static {v0}, Ling/galgaev/quran/Q_VisualAya;->access$1300(Ling/galgaev/quran/Q_VisualAya;)Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_VisualAya$Content;->makeTitleText(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    .line 2106
    iget v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumText:I

    iget v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumAudio:I

    if-ne v0, v2, :cond_0

    const/4 v0, 0x0

    .line 2109
    invoke-virtual {p0, v0, v0}, Ling/galgaev/quran/Q_VisualAya$Content;->scrollTo(II)V

    .line 2111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "* Q_VisualAya mAyaNumText==mAyaNumAudio "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2115
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->chekAndRunScroller:Ljava/lang/Runnable;

    iget v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->waitStartScroll:I

    int-to-long v0, v0

    invoke-virtual {p0, p1, v0, v1}, Ling/galgaev/quran/Q_VisualAya$Content;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2118
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya$Content;->removeANIMationData()V

    return-void
.end method

.method private replaceSpace(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "&nbsp;&nbsp; "

    const-string v1, "\u200c"

    .line 2069
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private setBaseTEXT(I)V
    .locals 2

    .line 2075
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    sget-object v1, Ling/galgaev/quran/Q_VisualAya;->GlavniiText:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_VisualAya$Content;->replaceSpace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2077
    invoke-virtual {p1}, Ljava/lang/ArrayIndexOutOfBoundsException;->printStackTrace()V

    .line 2079
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    sget-object v0, Ling/galgaev/quran/Q_VisualAya;->GlavniiText:[Ljava/lang/String;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya$Content;->replaceSpace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method private setTextPrefs(Landroid/widget/TextView;)V
    .locals 2

    .line 1965
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    iget v0, v0, Ling/galgaev/quran/Q_VisualAya;->rzmTexta:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1966
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-static {v0}, Ling/galgaev/quran/Q_VisualAya;->access$1000(Ling/galgaev/quran/Q_VisualAya;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1967
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    iget v0, v0, Ling/galgaev/quran/Q_VisualAya;->basarTxt:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1968
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    iget v0, v0, Ling/galgaev/quran/Q_VisualAya;->intervalTexta:F

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setLineSpacing(FF)V

    return-void
.end method

.method private setUiVisibilityKitKat(Z)I
    .locals 0

    if-nez p1, :cond_0

    const/16 p1, 0xf07

    goto :goto_0

    :cond_0
    const/16 p1, 0x700

    :goto_0
    return p1
.end method

.method private setUiVisibilityOld(Z)I
    .locals 0

    if-nez p1, :cond_0

    const/16 p1, 0x505

    goto :goto_0

    :cond_0
    const/16 p1, 0x500

    :goto_0
    return p1
.end method

.method private synchTextAudio(I)V
    .locals 3

    const-string v0, "myLogs"

    const-string v1, " Q_VisualAya  synchTextAudio"

    .line 2129
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2130
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mPlayerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget v1, v1, Ling/galgaev/quran/common/PlayQuran_Visual;->mediaPlayerState:I

    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mPlayerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v1, :cond_0

    iget-boolean v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isClipNiceMode:Z

    if-nez v1, :cond_0

    const-string v1, " Q_VisualAya  synchTextAudio  if !mPlayerSD.mpIsPlaying() & !mPlayerSD.mpIsPausing() "

    .line 2131
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2132
    iput p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumAudio:I

    .line 2133
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mPlayerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mSuraNum:I

    invoke-virtual {v0, v1, p1}, Ling/galgaev/quran/common/PlayQuran_Visual;->setNewPOSITION(II)V

    .line 2134
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mSeekView:Landroid/widget/SeekBar;

    add-int/lit8 v1, p1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 2136
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    iput p1, v0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    :cond_0
    return-void
.end method

.method private textSetColor(I)V
    .locals 2

    .line 2565
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextSwitcher;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 2566
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2568
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextSwitcher;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 2569
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private textSetColor([F)V
    .locals 0

    .line 2559
    invoke-static {p1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_VisualAya$Content;->textSetColor(I)V

    return-void
.end method

.method private textSetShadow(IZ)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    .line 2543
    iget-object p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    invoke-virtual {p2, v1}, Landroid/widget/TextSwitcher;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    .line 2544
    invoke-virtual {p2, v1, v1, v1, p1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 2546
    iget-object p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    invoke-virtual {p2, v0}, Landroid/widget/TextSwitcher;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 2547
    invoke-virtual {p2, v1, v1, v1, p1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    goto :goto_0

    .line 2549
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    invoke-virtual {p1, v1}, Landroid/widget/TextSwitcher;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p2, p2, v1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 2550
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    invoke-virtual {p1, v0}, Landroid/widget/TextSwitcher;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p2, p2, p2, v1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    :goto_0
    return-void
.end method

.method private viewFirstSetData()V
    .locals 3

    .line 1933
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mSeekView:Landroid/widget/SeekBar;

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mKolAya:[I

    iget v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mSuraNum:I

    add-int/lit8 v2, v2, -0x1

    aget v1, v1, v2

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 1934
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mSeekView:Landroid/widget/SeekBar;

    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1939
    iget v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumAudio:I

    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya$Content;->newAyaPos(I)V

    .line 1943
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya$Content;->changeTextPref()V

    return-void
.end method


# virtual methods
.method animCalligraphyDemo()V
    .locals 3

    .line 2034
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya$Content;->removeANIMationData()V

    .line 2037
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V

    .line 2040
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    const/16 v1, 0x45

    .line 2041
    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 2042
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->anim:Ling/galgaev/quran/saview/SAnimator;

    iget-object v2, v2, Ling/galgaev/quran/saview/SAnimator;->caligAr:[Ljava/lang/String;

    aget-object v0, v2, v0

    invoke-virtual {v1, v0}, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V

    const/16 v0, 0x91

    .line 2044
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya$Content;->gotovimCaligraph(I)V

    .line 2051
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->anim:Ling/galgaev/quran/saview/SAnimator;

    invoke-virtual {v0}, Ling/galgaev/quran/saview/SAnimator;->caligraphyDemo()V

    const/4 v0, 0x1

    .line 2053
    iput-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isAnimationDemoON:Z

    return-void
.end method

.method public changeTextColorRealTime(I)V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Q_VisualAya***********changeTextColorRealTime "

    .line 2580
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2582
    iget-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isDynColor:Z

    if-eqz v0, :cond_0

    .line 2583
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ling/galgaev/quran/Q_VisualAya$Content$2;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/Q_VisualAya$Content$2;-><init>(Ling/galgaev/quran/Q_VisualAya$Content;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->colorThread:Ljava/lang/Thread;

    .line 2629
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->colorThread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 2633
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->colorThread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    :goto_0
    return-void
.end method

.method public changeTextPref()V
    .locals 2

    .line 1947
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextSwitcher;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 1948
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya$Content;->setTextPrefs(Landroid/widget/TextView;)V

    .line 1949
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextSwitcher;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 1950
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya$Content;->setTextPrefs(Landroid/widget/TextView;)V

    return-void
.end method

.method clickedPlay()V
    .locals 2

    .line 1972
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->shakeanimation:Landroid/view/animation/Animation;

    invoke-virtual {v0, v1}, Landroid/widget/TextSwitcher;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method hideSystemUi()V
    .locals 4

    .line 2064
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya$Content;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mNavHider:Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public init(Landroid/widget/LinearLayout;Landroid/widget/SeekBar;Landroid/widget/TextView;Z)V
    .locals 0

    .line 1809
    iput-object p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mSeekView:Landroid/widget/SeekBar;

    .line 1810
    iput-object p3, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTvSeekView:Landroid/widget/TextView;

    .line 1811
    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mPlayerBts:Landroid/widget/LinearLayout;

    .line 1812
    iput-boolean p4, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isNavigationHide:Z

    .line 1813
    iput-boolean p4, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isClipNiceMode:Z

    const/4 p1, 0x1

    .line 1833
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_VisualAya$Content;->setNavVisibility(Z)V

    return-void
.end method

.method makeTitleText(I)Ljava/lang/String;
    .locals 3

    .line 2156
    iget v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumAudio:I

    iget v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumText:I

    if-ne v0, v1, :cond_0

    .line 2157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->ctx:Landroid/content/Context;

    invoke-static {v1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v1

    invoke-virtual {v1}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mSuraNum:I

    add-int/lit8 v2, v2, -0x1

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " : <font color=\"#7FCAC3\"><u>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "</u></font> / "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mKolAya:[I

    iget v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mSuraNum:I

    add-int/lit8 v1, v1, -0x1

    aget p1, p1, v1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2162
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->ctx:Landroid/content/Context;

    invoke-static {v0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v0

    invoke-virtual {v0}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mSuraNum:I

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " : "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumAudio:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " - \u0430\u0443\u0434\u0438\u043e | <font color=\"#7FCAC3\"><u>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumText:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "</u></font> - \u0442\u0435\u043a\u0441\u0442"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public makeView()Landroid/view/View;
    .locals 3

    .line 1908
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1911
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1912
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Q_VisualAya rootClass.rzmPerevod "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    iget v2, v2, Ling/galgaev/quran/Q_VisualAya;->rzmPerevod:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method newAyaPos(I)V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "*** Q_VisualAya newAyaPos "

    .line 2144
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2146
    iput p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumAudio:I

    .line 2147
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mSeekView:Landroid/widget/SeekBar;

    add-int/lit8 v1, p1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 2149
    iget-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isAnimationDemoON:Z

    if-nez v0, :cond_0

    .line 2150
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_VisualAya$Content;->newAYA_TEXTpos(I)V

    :cond_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 2230
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    goto :goto_1

    .line 2246
    :cond_0
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 2247
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->ctx:Landroid/content/Context;

    const-class v2, Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 2248
    iget v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mSuraNum:I

    const-string v2, "nomerSuri"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2249
    iget v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumText:I

    sub-int/2addr v1, v0

    const-string v0, "nomerAya"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2250
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->ctx:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 2235
    :cond_1
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya$Content;->getSystemUiVisibility()I

    move-result p1

    and-int/2addr p1, v0

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 2236
    :goto_0
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya$Content;->setNavVisibility(Z)V

    :goto_1
    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    const-string p1, "myLogs"

    const-string p3, "Q_VisualAya onProgressChanged "

    .line 2354
    invoke-static {p1, p3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2355
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTvSeekView:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ""

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected onScrollChanged(IIII)V
    .locals 0

    .line 2221
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/ScrollView;->onScrollChanged(IIII)V

    const/4 p1, 0x0

    .line 2224
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_VisualAya$Content;->setNavVisibility(Z)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "Q_VisualAya onStartTrackingTouch "

    .line 2360
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2361
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTvSeekView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 3

    .line 2366
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTvSeekView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    const-string v0, "myLogs"

    const-string v1, "Q_VisualAya onStopTrackingTouch "

    .line 2369
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2370
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumText:I

    iput v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumAudio:I

    .line 2373
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya$Content;->setBaseTEXT(I)V

    .line 2377
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-static {v0}, Ling/galgaev/quran/Q_VisualAya;->access$1300(Ling/galgaev/quran/Q_VisualAya;)Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ling/galgaev/quran/Q_VisualAya$Content;->makeTitleText(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    .line 2379
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mPlayerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mSuraNum:I

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/common/PlayQuran_Visual;->setNewPOSITION(II)V

    .line 2380
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    .line 2381
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya$Content;->removeANIMationData()V

    return-void
.end method

.method public onSystemUiVisibilityChange(I)V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, " Q_VisualAya onSystemUiVisibilityChange "

    .line 2174
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2179
    iget v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mLastSystemUiVis:I

    xor-int/2addr v0, p1

    .line 2180
    iput p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mLastSystemUiVis:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    and-int/2addr p1, v1

    if-nez p1, :cond_0

    .line 2184
    invoke-virtual {p0, v1}, Ling/galgaev/quran/Q_VisualAya$Content;->setNavVisibility(Z)V

    :cond_0
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 11

    .line 2388
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->handlerAutoScroll:Landroid/os/Handler;

    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->scrolling:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2390
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    .line 2391
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    .line 2395
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-static {v1}, Ling/galgaev/quran/Q_VisualAya;->access$1500(Ling/galgaev/quran/Q_VisualAya;)I

    move-result v1

    .line 2396
    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-static {v2}, Ling/galgaev/quran/Q_VisualAya;->access$1600(Ling/galgaev/quran/Q_VisualAya;)I

    move-result v2

    .line 2398
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 v3, 0x1

    if-eqz p2, :cond_14

    const/4 v4, 0x2

    const/4 v5, 0x3

    const/4 v6, 0x0

    if-eq p2, v3, :cond_6

    if-eq p2, v4, :cond_0

    goto/16 :goto_8

    .line 2411
    :cond_0
    iget-boolean p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isDynColor:Z

    xor-int/2addr p2, v3

    iget-boolean v7, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isTextUIChangesON:Z

    and-int/2addr p2, v7

    if-eqz p2, :cond_1

    .line 2412
    div-int/lit8 p2, v2, 0x4

    int-to-float p2, p2

    cmpg-float p2, v0, p2

    if-gez p2, :cond_1

    int-to-float p2, v1

    div-float p2, p1, p2

    const/high16 v7, 0x43b40000    # 360.0f

    mul-float p2, p2, v7

    float-to-int p2, p2

    .line 2413
    iput p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowColor:I

    new-array p2, v5, [F

    .line 2414
    iget v7, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowColor:I

    int-to-float v7, v7

    aput v7, p2, v6

    iget v7, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowSaturation:F

    aput v7, p2, v3

    iget v7, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowValue:F

    aput v7, p2, v4

    iput-object p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->hsvColor:[F

    .line 2415
    iget-object p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->hsvColor:[F

    invoke-direct {p0, p2}, Ling/galgaev/quran/Q_VisualAya$Content;->textSetColor([F)V

    .line 2419
    :cond_1
    iget-boolean p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isTextUIChangesON:Z

    if-eqz p2, :cond_14

    mul-int/lit8 v2, v2, 0x3

    .line 2420
    div-int/lit8 v2, v2, 0x4

    int-to-float p2, v2

    cmpl-float p2, v0, p2

    if-lez p2, :cond_14

    mul-int/lit8 p2, v1, 0x1

    .line 2423
    div-int/lit8 v0, p2, 0x4

    int-to-float v0, v0

    cmpl-float v2, p1, v0

    if-lez v2, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    mul-int/lit8 v7, v1, 0x3

    div-int/lit8 v7, v7, 0x4

    int-to-float v7, v7

    cmpg-float v8, p1, v7

    if-gez v8, :cond_3

    const/4 v8, 0x1

    goto :goto_1

    :cond_3
    const/4 v8, 0x0

    :goto_1
    and-int/2addr v2, v8

    const/high16 v8, 0x3f800000    # 1.0f

    if-eqz v2, :cond_4

    .line 2426
    div-int/2addr p2, v4

    sub-int/2addr v1, p2

    sub-float/2addr p1, v0

    int-to-float p2, v1

    div-float/2addr p1, p2

    const/high16 p2, 0x437f0000    # 255.0f

    mul-float p1, p1, p2

    float-to-int p1, p1

    .line 2435
    iget-object p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-static {p2, p1}, Ling/galgaev/quran/Q_VisualAya;->access$1700(Ling/galgaev/quran/Q_VisualAya;I)V

    new-array p1, v5, [F

    .line 2437
    iget p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowColor:I

    int-to-float p2, p2

    aput p2, p1, v6

    iget p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->defSaturation:F

    aput p2, p1, v3

    aput v8, p1, v4

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_VisualAya$Content;->textSetColor([F)V

    .line 2439
    iget p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->defSaturation:F

    iput p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowSaturation:F

    .line 2440
    iput v8, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowValue:F

    goto/16 :goto_8

    :cond_4
    const-string p2, "myLogs"

    cmpl-float v1, p1, v7

    if-lez v1, :cond_5

    sub-float v1, p1, v7

    div-float/2addr v1, v0

    .line 2449
    iget v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->defSaturation:F

    mul-float v1, v1, v2

    sub-float/2addr v2, v1

    .line 2452
    iput v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowSaturation:F

    .line 2454
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Q_VisualAya nowSaturation "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowSaturation:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-array v1, v5, [F

    .line 2456
    iget v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowColor:I

    int-to-float v2, v2

    aput v2, v1, v6

    iget v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowSaturation:F

    aput v2, v1, v3

    aput v8, v1, v4

    iput-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->hsvColor:[F

    .line 2458
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->hsvColor:[F

    invoke-direct {p0, v1}, Ling/galgaev/quran/Q_VisualAya$Content;->textSetColor([F)V

    .line 2461
    iput v8, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowValue:F

    :cond_5
    cmpg-float v1, p1, v0

    if-gez v1, :cond_14

    div-float/2addr p1, v0

    .line 2469
    iput p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowValue:F

    .line 2470
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Q_VisualAya nowValue "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowValue:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-array p1, v5, [F

    .line 2472
    iget p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowColor:I

    int-to-float p2, p2

    aput p2, p1, v6

    iget p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->defSaturation:F

    aput p2, p1, v3

    iget p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowValue:F

    aput p2, p1, v4

    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->hsvColor:[F

    .line 2474
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->hsvColor:[F

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_VisualAya$Content;->textSetColor([F)V

    .line 2477
    iget p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->defSaturation:F

    iput p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowSaturation:F

    goto/16 :goto_8

    .line 2487
    :cond_6
    div-int/lit8 p2, v2, 0x4

    int-to-float v7, p2

    cmpl-float v8, v0, v7

    if-lez v8, :cond_7

    const/4 v8, 0x1

    goto :goto_2

    :cond_7
    const/4 v8, 0x0

    :goto_2
    mul-int/lit8 v9, v2, 0x3

    div-int/lit8 v9, v9, 0x4

    int-to-float v9, v9

    cmpg-float v9, v0, v9

    if-gez v9, :cond_8

    const/4 v9, 0x1

    goto :goto_3

    :cond_8
    const/4 v9, 0x0

    :goto_3
    and-int/2addr v8, v9

    if-eqz v8, :cond_c

    .line 2491
    div-int/lit8 v8, v1, 0x4

    int-to-float v8, v8

    cmpg-float v8, p1, v8

    if-gez v8, :cond_a

    .line 2492
    iget-boolean v8, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isClipNiceMode:Z

    if-eqz v8, :cond_9

    goto/16 :goto_8

    .line 2495
    :cond_9
    iget v8, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumText:I

    add-int/lit8 v9, v8, -0x1

    if-lez v9, :cond_a

    sub-int/2addr v8, v3

    .line 2496
    invoke-direct {p0, v8}, Ling/galgaev/quran/Q_VisualAya$Content;->newAYA_TEXTpos(I)V

    :cond_a
    mul-int/lit8 v8, v1, 0x3

    .line 2500
    div-int/lit8 v8, v8, 0x4

    int-to-float v8, v8

    cmpl-float v8, p1, v8

    if-lez v8, :cond_c

    .line 2501
    iget-boolean v8, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isClipNiceMode:Z

    if-eqz v8, :cond_b

    goto :goto_8

    .line 2504
    :cond_b
    iget v8, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumText:I

    add-int/2addr v8, v3

    .line 2505
    iget-object v9, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mKolAya:[I

    iget v10, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mSuraNum:I

    sub-int/2addr v10, v3

    aget v9, v9, v10

    if-lt v9, v8, :cond_c

    .line 2506
    invoke-direct {p0, v8}, Ling/galgaev/quran/Q_VisualAya$Content;->newAYA_TEXTpos(I)V

    .line 2514
    :cond_c
    div-int/lit8 v8, v1, 0x3

    int-to-float v8, v8

    cmpl-float v8, p1, v8

    if-lez v8, :cond_d

    const/4 v8, 0x1

    goto :goto_4

    :cond_d
    const/4 v8, 0x0

    :goto_4
    mul-int/lit8 v1, v1, 0x2

    div-int/2addr v1, v5

    int-to-float v1, v1

    cmpg-float p1, p1, v1

    if-gez p1, :cond_e

    const/4 p1, 0x1

    goto :goto_5

    :cond_e
    const/4 p1, 0x0

    :goto_5
    and-int/2addr p1, v8

    if-eqz p1, :cond_14

    .line 2515
    div-int/2addr v2, v4

    add-int/2addr v2, p2

    cmpl-float p1, v0, v7

    if-lez p1, :cond_f

    const/4 p1, 0x1

    goto :goto_6

    :cond_f
    const/4 p1, 0x0

    :goto_6
    int-to-float p2, v2

    cmpg-float p2, v0, p2

    if-gez p2, :cond_10

    const/4 p2, 0x1

    goto :goto_7

    :cond_10
    const/4 p2, 0x0

    :goto_7
    and-int/2addr p1, p2

    if-eqz p1, :cond_14

    .line 2522
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya$Content;->getSystemUiVisibility()I

    move-result p1

    .line 2523
    iget-boolean p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isNavigationHide:Z

    if-nez p2, :cond_12

    and-int/2addr p1, v3

    if-eqz p1, :cond_11

    const/4 v6, 0x1

    .line 2524
    :cond_11
    invoke-virtual {p0, v6}, Ling/galgaev/quran/Q_VisualAya$Content;->setNavVisibility(Z)V

    goto :goto_8

    :cond_12
    and-int/2addr p1, v4

    if-eqz p1, :cond_13

    const/4 v6, 0x1

    .line 2526
    :cond_13
    invoke-virtual {p0, v6}, Ling/galgaev/quran/Q_VisualAya$Content;->setNavVisibility(Z)V

    :cond_14
    :goto_8
    return v3
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 1

    .line 2198
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onWindowVisibilityChanged(I)V

    .line 2208
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-static {p1}, Ling/galgaev/quran/Q_VisualAya;->access$1400(Ling/galgaev/quran/Q_VisualAya;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2209
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {p1}, Ling/galgaev/quran/Q_VisualAya;->showHelp()V

    .line 2210
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ling/galgaev/quran/Q_VisualAya;->access$1402(Ling/galgaev/quran/Q_VisualAya;Z)Z

    :cond_0
    const-string p1, "myLogs"

    const-string v0, "Q_VisualAya ** onWindowVisibilityChanged "

    .line 2216
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method playerEnd()V
    .locals 2

    .line 1977
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya$Content;->removeANIMationData()V

    .line 1979
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V

    .line 1981
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    const-string v1, "i"

    invoke-virtual {v0, v1}, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V

    const/16 v0, 0xaa

    .line 1987
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya$Content;->gotovimCaligraph(I)V

    const/4 v0, 0x1

    .line 1993
    iput-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isAnimationOn_StopAya:Z

    .line 1996
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->anim:Ling/galgaev/quran/saview/SAnimator;

    invoke-virtual {v0}, Ling/galgaev/quran/saview/SAnimator;->stopSuraAnimation()V

    .line 1998
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-static {v0}, Ling/galgaev/quran/Q_VisualAya;->access$1100(Ling/galgaev/quran/Q_VisualAya;)V

    return-void
.end method

.method removeANIMationData()V
    .locals 2

    .line 2019
    iget-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isAnimationOn_StopAya:Z

    iget-boolean v1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isAnimationDemoON:Z

    or-int/2addr v0, v1

    if-eqz v0, :cond_0

    const-string v0, "myLogs"

    const-string v1, "Q_VisualAya Anamtion TURN OFF "

    .line 2020
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2022
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->anim:Ling/galgaev/quran/saview/SAnimator;

    invoke-virtual {v0}, Ling/galgaev/quran/saview/SAnimator;->removeAnimListeners()V

    .line 2023
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya$Content;->changeTextPref()V

    const/4 v0, 0x0

    .line 2024
    iput-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isAnimationOn_StopAya:Z

    .line 2025
    iput-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->isAnimationDemoON:Z

    .line 2026
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-static {v0}, Ling/galgaev/quran/Q_VisualAya;->access$1200(Ling/galgaev/quran/Q_VisualAya;)V

    :cond_0
    return-void
.end method

.method setBaseSystemUiVisibility(I)V
    .locals 0

    .line 2257
    iput p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mBaseSystemUiVisibility:I

    return-void
.end method

.method setData(II[ILing/galgaev/quran/common/PlayQuran_Visual;)V
    .locals 0

    .line 1923
    iput p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mSuraNum:I

    .line 1924
    iput p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumText:I

    iput p2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumAudio:I

    .line 1925
    iput-object p3, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mKolAya:[I

    .line 1926
    iput-object p4, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mPlayerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    .line 1928
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya$Content;->viewFirstSetData()V

    return-void
.end method

.method public setNavVisibility(Z)V
    .locals 4

    .line 2261
    iput-boolean p1, p0, Ling/galgaev/quran/Q_VisualAya$Content;->nowMenuIsVisible:Z

    .line 2264
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_0

    .line 2265
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_VisualAya$Content;->setUiVisibilityKitKat(Z)I

    move-result v0

    goto :goto_0

    .line 2267
    :cond_0
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_VisualAya$Content;->setUiVisibilityOld(Z)I

    move-result v0

    .line 2290
    :goto_0
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya$Content;->getSystemUiVisibility()I

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    if-nez v1, :cond_2

    if-eqz p1, :cond_3

    .line 2297
    :cond_2
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya$Content;->getHandler()Landroid/os/Handler;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 2299
    iget-object v3, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mNavHider:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2304
    :cond_3
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya$Content;->setSystemUiVisibility(I)V

    .line 2307
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mPlayerBts:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    const/4 v2, 0x4

    :goto_2
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public textLanguageChanged()V
    .locals 4

    .line 1955
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "myLogs"

    .line 1956
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Q_VisualAya "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ling/galgaev/quran/Q_VisualAya;->GlavniiText:[Ljava/lang/String;

    iget v3, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumText:I

    add-int/lit8 v3, v3, -0x1

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1957
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    sget-object v1, Ling/galgaev/quran/Q_VisualAya;->GlavniiText:[Ljava/lang/String;

    iget v2, p0, Ling/galgaev/quran/Q_VisualAya$Content;->mAyaNumText:I

    add-int/lit8 v2, v2, -0x1

    aget-object v1, v1, v2

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1959
    :catch_0
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "error 311"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method
