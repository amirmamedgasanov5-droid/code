.class public Ling/galgaev/quran/activity/PrefFastFonts;
.super Landroidx/fragment/app/FragmentActivity;
.source "PrefFastFonts.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# static fields
.field private static final LAST_CHOOSED_TEXT:Ljava/lang/String; = "lastFontPrefChoose"

.field static final OT_KOGO:Ljava/lang/String; = "otKogoPrishel"

.field static final SWITCH_ARABIC:I = 0x64

.field static final SWITCH_PEREVOD:I = 0xc8

.field public static final TITLES_FULL:Ljava/lang/String; = "imenaFull"

.field public static final TITLES_SHORT:Ljava/lang/String; = "imenaShort"


# instance fields
.field ArabVisibility:Ljava/lang/Boolean;

.field final LOG_TAG:Ljava/lang/String;

.field PerevodVisibility:Ljava/lang/Boolean;

.field TransVisibility:Ljava/lang/Boolean;

.field private adresFont:Ljava/lang/String;

.field private arabicIsEnable:Z

.field private colorKey:Ljava/lang/String;

.field colors:[I

.field private gdeColorSpiner:Ljava/lang/String;

.field intervalArabic:F

.field intervalPerevod:F

.field intervalTrans:F

.field isCreatedUI:Z

.field private keyFont:Ljava/lang/String;

.field private perevodIsEnable:Z

.field private perviiPuskSpineraColor:Z

.field private perviiPuskSpineraFonts:Z

.field prefer_panel:Landroid/widget/LinearLayout;

.field prishol_Ot:Ljava/lang/String;

.field radioArabic:Landroid/widget/RadioButton;

.field radioPerevod:Landroid/widget/RadioButton;

.field radioTrans:Landroid/widget/RadioButton;

.field razdel:[Ljava/lang/String;

.field razdel_Names:[Ljava/lang/String;

.field rzmArabic:I

.field rzmPerevod:I

.field rzmTrans:I

.field sPref:Landroid/content/SharedPreferences;

.field seekBarLineSpace:Landroid/widget/SeekBar;

.field seekBarTextIndent:Landroid/widget/SeekBar;

.field seekBarTextSize:Landroid/widget/SeekBar;

.field shriftArabic:Landroid/graphics/Typeface;

.field shriftPerevod:Landroid/graphics/Typeface;

.field shriftTrans:Landroid/graphics/Typeface;

.field private spinColors:Landroid/widget/Spinner;

.field private spinFonts:Landroid/widget/Spinner;

.field private spinerColorAdapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "*>;"
        }
    .end annotation
.end field

.field private spinnerFontsAdapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "*>;"
        }
    .end annotation
.end field

.field switch_Visibil:Landroid/widget/Switch;

.field private transIsEnable:Z

.field tvTextIndent:Landroid/widget/TextView;

.field tvTextLineSpace:Landroid/widget/TextView;

.field tvTextSize:Landroid/widget/TextView;

.field valueFontInterval:I

.field valueFontSize:I

.field valueTextIndent:I

.field private verMushaf:Ljava/lang/String;

.field private verPerevod:Ljava/lang/String;

.field private verTafsir:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    const-string v0, "myLogs"

    .line 50
    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->LOG_TAG:Ljava/lang/String;

    .line 67
    sget-object v0, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_NN:Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->adresFont:Ljava/lang/String;

    const-string v0, "ChooseFont_Perevod"

    .line 68
    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->keyFont:Ljava/lang/String;

    const-string v0, "colorFont_Perevod"

    .line 69
    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->colorKey:Ljava/lang/String;

    const-string v0, "\u0421\u043c\u044b\u0441\u043b\u043e\u0432\u043e\u0439 \u043f\u0435\u0440\u0435\u0432\u043e\u0434"

    .line 70
    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->gdeColorSpiner:Ljava/lang/String;

    const/4 v0, 0x1

    .line 73
    iput-boolean v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->perviiPuskSpineraColor:Z

    iput-boolean v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->perviiPuskSpineraFonts:Z

    const/4 v0, 0x0

    .line 116
    iput-boolean v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->isCreatedUI:Z

    const/16 v0, 0x13

    new-array v0, v0, [I

    .line 807
    fill-array-data v0, :array_0

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->colors:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f060070
        0x7f060071
        0x7f06007b
        0x7f06007c
        0x7f06007e
        0x7f06007f
        0x7f060080
        0x7f060081
        0x7f060082
        0x7f060083
        0x7f060072
        0x7f060073
        0x7f060074
        0x7f060075
        0x7f060076
        0x7f060077
        0x7f060078
        0x7f060079
        0x7f06007a
    .end array-data
.end method

.method static synthetic access$000(Ling/galgaev/quran/activity/PrefFastFonts;)Ljava/lang/String;
    .locals 0

    .line 34
    iget-object p0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->colorKey:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/activity/PrefFastFonts;)Ljava/lang/String;
    .locals 0

    .line 34
    iget-object p0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->gdeColorSpiner:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/activity/PrefFastFonts;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->perviiPuskSpineraColor:Z

    return p0
.end method

.method static synthetic access$202(Ling/galgaev/quran/activity/PrefFastFonts;Z)Z
    .locals 0

    .line 34
    iput-boolean p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->perviiPuskSpineraColor:Z

    return p1
.end method

.method static synthetic access$300(Ling/galgaev/quran/activity/PrefFastFonts;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->perviiPuskSpineraFonts:Z

    return p0
.end method

.method static synthetic access$302(Ling/galgaev/quran/activity/PrefFastFonts;Z)Z
    .locals 0

    .line 34
    iput-boolean p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->perviiPuskSpineraFonts:Z

    return p1
.end method

.method static synthetic access$400(Ling/galgaev/quran/activity/PrefFastFonts;)Ljava/lang/String;
    .locals 0

    .line 34
    iget-object p0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->keyFont:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Ling/galgaev/quran/activity/PrefFastFonts;)Ljava/lang/String;
    .locals 0

    .line 34
    iget-object p0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->adresFont:Ljava/lang/String;

    return-object p0
.end method

.method private dostupnostElementovUI()V
    .locals 2

    .line 105
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->prishol_Ot:Ljava/lang/String;

    const-string v1, "pref_Quran_Visual"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->switch_Visibil:Landroid/widget/Switch;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setVisibility(I)V

    .line 109
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->spinColors:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 110
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->seekBarTextIndent:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 111
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->tvTextIndent:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public static isLocalWorkPref(Ljava/lang/String;)Z
    .locals 3

    .line 80
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    const v2, 0x6287cfff

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "lastFontPrefChoose"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_2

    return v1

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method private loadAllPref()V
    .locals 4

    .line 787
    invoke-direct {p0}, Ling/galgaev/quran/activity/PrefFastFonts;->loadVisibilPref()V

    .line 789
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "indent_text_group"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->valueTextIndent:I

    .line 792
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "sizeFont_arab"

    const/16 v2, 0x15

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->rzmArabic:I

    .line 793
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    const/16 v1, 0x11

    const-string v2, "sizeFont_Perevod"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->rzmPerevod:I

    .line 794
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "sizeFont_Tafsir"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->rzmTrans:I

    .line 797
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    const/16 v1, 0xa

    const-string v2, "sizeInterval_arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->intervalArabic:F

    .line 798
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "sizeInterval_Perevod"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->intervalPerevod:F

    .line 799
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "sizeInterval_Tafsir"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->intervalTrans:F

    .line 802
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    const-string v2, "ChooseFont_Arab"

    invoke-static {p0, v0, v2, v1}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->shriftArabic:Landroid/graphics/Typeface;

    .line 803
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "ChooseFont_Perevod"

    invoke-static {p0, v0, v2, v1}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->shriftPerevod:Landroid/graphics/Typeface;

    .line 804
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "ChooseFont_Tafsir"

    invoke-static {p0, v0, v2, v1}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->shriftTrans:Landroid/graphics/Typeface;

    return-void
.end method

.method private loadVisibilPref()V
    .locals 3

    .line 778
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "TransVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->TransVisibility:Ljava/lang/Boolean;

    .line 779
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "ArabVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->ArabVisibility:Ljava/lang/Boolean;

    .line 780
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "PerevodVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->PerevodVisibility:Ljava/lang/Boolean;

    return-void
.end method

.method private mejStrochInterval(F)V
    .locals 3

    .line 549
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->tvTextLineSpace:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041c\u0435\u0436\u0441\u0442\u0440\u043e\u0447\u043d\u044b\u0439 \u0438\u043d\u0442\u0435\u0440\u0432\u0430\u043b "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 551
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->seekBarLineSpace:Landroid/widget/SeekBar;

    const/high16 v1, 0x41200000    # 10.0f

    mul-float p1, p1, v1

    const/high16 v1, 0x40a00000    # 5.0f

    sub-float/2addr p1, v1

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method private otstupTexta(I)V
    .locals 2

    .line 556
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->tvTextIndent:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041e\u0442\u0441\u0442\u0443\u043f \u0442\u0435\u043a\u0441\u0442\u0430 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->valueTextIndent:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 557
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->seekBarTextIndent:Landroid/widget/SeekBar;

    iget v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->valueTextIndent:I

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method private pervayaUstanovkaDlyaUI()V
    .locals 7

    .line 281
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "ChooseFont_Perevod"

    const-string v2, "lastFontPrefChoose"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->keyFont:Ljava/lang/String;

    const/4 v0, 0x1

    .line 282
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 285
    iget v3, p0, Ling/galgaev/quran/activity/PrefFastFonts;->valueTextIndent:I

    .line 288
    iget-object v4, p0, Ling/galgaev/quran/activity/PrefFastFonts;->keyFont:Ljava/lang/String;

    const-string v5, "ChooseFont_Arab"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    .line 289
    iget-object v1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->radioArabic:Landroid/widget/RadioButton;

    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    const-string v0, "colorFont_arab"

    .line 290
    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->colorKey:Ljava/lang/String;

    .line 291
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->razdel_Names:[Ljava/lang/String;

    aget-object v0, v0, v5

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->gdeColorSpiner:Ljava/lang/String;

    .line 292
    iget-object v2, p0, Ling/galgaev/quran/activity/PrefFastFonts;->ArabVisibility:Ljava/lang/Boolean;

    .line 293
    iget v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->rzmArabic:I

    .line 294
    iget v1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->intervalArabic:F

    .line 295
    iget-object v4, p0, Ling/galgaev/quran/activity/PrefFastFonts;->verMushaf:Ljava/lang/String;

    invoke-direct {p0, v4}, Ling/galgaev/quran/activity/PrefFastFonts;->resetSpiners(Ljava/lang/String;)V

    goto :goto_0

    .line 299
    :cond_0
    iget-object v4, p0, Ling/galgaev/quran/activity/PrefFastFonts;->keyFont:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 300
    iget-object v1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->radioPerevod:Landroid/widget/RadioButton;

    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    const-string v1, "colorFont_Perevod"

    .line 303
    iput-object v1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->colorKey:Ljava/lang/String;

    .line 304
    iget-object v1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->razdel_Names:[Ljava/lang/String;

    aget-object v0, v1, v0

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->gdeColorSpiner:Ljava/lang/String;

    .line 305
    iget-object v2, p0, Ling/galgaev/quran/activity/PrefFastFonts;->PerevodVisibility:Ljava/lang/Boolean;

    .line 306
    iget v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->rzmPerevod:I

    .line 307
    iget v1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->intervalPerevod:F

    .line 308
    iget-object v4, p0, Ling/galgaev/quran/activity/PrefFastFonts;->verPerevod:Ljava/lang/String;

    invoke-direct {p0, v4}, Ling/galgaev/quran/activity/PrefFastFonts;->resetSpiners(Ljava/lang/String;)V

    goto :goto_0

    .line 312
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->keyFont:Ljava/lang/String;

    const-string v4, "ChooseFont_Tafsir"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 313
    iget-object v1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->radioTrans:Landroid/widget/RadioButton;

    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    const-string v0, "colorFont_Tafsir"

    .line 314
    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->colorKey:Ljava/lang/String;

    .line 315
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->razdel_Names:[Ljava/lang/String;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->gdeColorSpiner:Ljava/lang/String;

    .line 316
    iget-object v2, p0, Ling/galgaev/quran/activity/PrefFastFonts;->TransVisibility:Ljava/lang/Boolean;

    .line 317
    iget v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->rzmTrans:I

    .line 318
    iget v1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->intervalTrans:F

    .line 319
    iget-object v4, p0, Ling/galgaev/quran/activity/PrefFastFonts;->verTafsir:Ljava/lang/String;

    invoke-direct {p0, v4}, Ling/galgaev/quran/activity/PrefFastFonts;->resetSpiners(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const/16 v0, 0x10

    const/high16 v1, 0x3f800000    # 1.0f

    .line 324
    :goto_0
    iget-object v4, p0, Ling/galgaev/quran/activity/PrefFastFonts;->switch_Visibil:Landroid/widget/Switch;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/Switch;->setChecked(Z)V

    .line 326
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 328
    iget-object v2, p0, Ling/galgaev/quran/activity/PrefFastFonts;->prefer_panel:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 329
    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/PrefFastFonts;->razmerTexta(I)V

    .line 330
    invoke-direct {p0, v1}, Ling/galgaev/quran/activity/PrefFastFonts;->mejStrochInterval(F)V

    .line 331
    invoke-direct {p0, v3}, Ling/galgaev/quran/activity/PrefFastFonts;->otstupTexta(I)V

    goto :goto_1

    .line 335
    :cond_3
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->prefer_panel:Landroid/widget/LinearLayout;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 339
    :goto_1
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->switch_Visibil:Landroid/widget/Switch;

    invoke-virtual {v0, p0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private razmerTexta(I)V
    .locals 3

    .line 544
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->seekBarTextSize:Landroid/widget/SeekBar;

    add-int/lit8 v1, p1, -0xa

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 545
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->tvTextSize:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0420\u0430\u0437\u043c\u0435\u0440 \u0442\u0435\u043a\u0441\u0442\u0430 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private resetSpiners(Ljava/lang/String;)V
    .locals 7

    const-string v0, "myLogs"

    const-string v1, "resetSpiners() "

    .line 731
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 732
    iput-boolean v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->perviiPuskSpineraColor:Z

    .line 733
    iput-boolean v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->perviiPuskSpineraFonts:Z

    .line 735
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->spinColors:Landroid/widget/Spinner;

    iget-object v1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->spinerColorAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 743
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->isArabicText(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 744
    sget-object p1, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_NN:Ljava/lang/String;

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->adresFont:Ljava/lang/String;

    .line 745
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PrefFastFonts;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0334d5

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x64

    .line 746
    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/PrefFastFonts;->setDataAdapterFonts(I)V

    goto :goto_0

    .line 748
    :cond_0
    sget-object p1, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_NN:Ljava/lang/String;

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->adresFont:Ljava/lang/String;

    .line 749
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PrefFastFonts;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0334d6

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0xc8

    .line 750
    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/PrefFastFonts;->setDataAdapterFonts(I)V

    .line 755
    :goto_0
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_1
    if-ge v1, v0, :cond_2

    aget-object v3, p1, v1

    .line 756
    iget-object v4, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    iget-object v5, p0, Ling/galgaev/quran/activity/PrefFastFonts;->keyFont:Ljava/lang/String;

    const-string v6, ""

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 762
    :cond_2
    :goto_2
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->spinFonts:Landroid/widget/Spinner;

    invoke-virtual {p1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    return-void
.end method

.method private setDataAdapterFonts(I)V
    .locals 2

    const/16 v0, 0x64

    if-ne p1, v0, :cond_0

    .line 499
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PrefFastFonts;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0334d3

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 501
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PrefFastFonts;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0334d4

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    .line 503
    :goto_0
    new-instance v0, Ling/galgaev/quran/activity/PrefFastFonts$7;

    const v1, 0x7f0c00f9

    invoke-direct {v0, p0, p0, v1, p1}, Ling/galgaev/quran/activity/PrefFastFonts$7;-><init>(Ling/galgaev/quran/activity/PrefFastFonts;Landroid/content/Context;I[Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->spinnerFontsAdapter:Landroid/widget/ArrayAdapter;

    .line 536
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->spinnerFontsAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 537
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->spinFonts:Landroid/widget/Spinner;

    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->spinnerFontsAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method

.method private setSpinnerColorsUI()V
    .locals 3

    const v0, 0x7f0902d3

    .line 346
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/PrefFastFonts;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->spinColors:Landroid/widget/Spinner;

    .line 348
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PrefFastFonts;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0334b4

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 350
    new-instance v1, Ling/galgaev/quran/activity/PrefFastFonts$4;

    const v2, 0x7f0c00f8

    invoke-direct {v1, p0, p0, v2, v0}, Ling/galgaev/quran/activity/PrefFastFonts$4;-><init>(Ling/galgaev/quran/activity/PrefFastFonts;Landroid/content/Context;I[Ljava/lang/String;)V

    iput-object v1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->spinerColorAdapter:Landroid/widget/ArrayAdapter;

    .line 390
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->spinerColorAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0, v2}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 391
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->spinColors:Landroid/widget/Spinner;

    iget-object v1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->spinerColorAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 397
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->spinColors:Landroid/widget/Spinner;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 399
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->spinColors:Landroid/widget/Spinner;

    new-instance v1, Ling/galgaev/quran/activity/PrefFastFonts$5;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/PrefFastFonts$5;-><init>(Ling/galgaev/quran/activity/PrefFastFonts;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private setSpinnerFontsUI()V
    .locals 2

    const v0, 0x7f0902d4

    .line 451
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/PrefFastFonts;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->spinFonts:Landroid/widget/Spinner;

    .line 454
    invoke-direct {p0}, Ling/galgaev/quran/activity/PrefFastFonts;->pervayaUstanovkaDlyaUI()V

    .line 458
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->spinFonts:Landroid/widget/Spinner;

    new-instance v1, Ling/galgaev/quran/activity/PrefFastFonts$6;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/PrefFastFonts$6;-><init>(Ling/galgaev/quran/activity/PrefFastFonts;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private textShortNameTextEnanble(Landroid/widget/RadioButton;Ljava/lang/String;)Z
    .locals 2

    const-string v0, ""

    .line 90
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 91
    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x0

    .line 92
    invoke-virtual {p1, p2}, Landroid/widget/RadioButton;->setEnabled(Z)V

    return p2

    .line 96
    :cond_0
    invoke-virtual {p1, p2}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 97
    invoke-virtual {p1, p0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method isArabicText(Ljava/lang/String;)Z
    .locals 0

    .line 727
    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogMushaf;->isArabicText(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 5

    if-eqz p2, :cond_0

    .line 568
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->prefer_panel:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 570
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->prefer_panel:Landroid/widget/LinearLayout;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 573
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 575
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->radioArabic:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    const-string v1, "ArabVisibilityChb"

    if-eqz v0, :cond_1

    .line 576
    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 578
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->radioPerevod:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    const-string v2, "PerevodVisibilityChb"

    if-eqz v0, :cond_2

    .line 579
    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 581
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->radioTrans:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    const-string v3, "TransVisibilityChb"

    if-eqz v0, :cond_3

    .line 582
    invoke-interface {p1, v3, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 586
    :cond_3
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 590
    invoke-direct {p0}, Ling/galgaev/quran/activity/PrefFastFonts;->loadVisibilPref()V

    .line 593
    iget-object p2, p0, Ling/galgaev/quran/activity/PrefFastFonts;->razdel:[Ljava/lang/String;

    const/4 v0, 0x2

    aget-object p2, p2, v0

    const-string v0, "\u0422\u0430\u0444\u0441\u0438\u0440"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const-string v0, "ChooseFont_Arab"

    const/4 v4, 0x1

    if-eqz p2, :cond_6

    .line 596
    iget-object p2, p0, Ling/galgaev/quran/activity/PrefFastFonts;->ArabVisibility:Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    xor-int/2addr p2, v4

    iget-object v3, p0, Ling/galgaev/quran/activity/PrefFastFonts;->PerevodVisibility:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    xor-int/2addr v3, v4

    and-int/2addr p2, v3

    if-eqz p2, :cond_9

    .line 599
    iget-object p2, p0, Ling/galgaev/quran/activity/PrefFastFonts;->keyFont:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 601
    invoke-interface {p1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 604
    :cond_4
    iget-object p2, p0, Ling/galgaev/quran/activity/PrefFastFonts;->keyFont:Ljava/lang/String;

    const-string v0, "ChooseFont_Perevod"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 606
    invoke-interface {p1, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 609
    :cond_5
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_1

    .line 617
    :cond_6
    iget-object p2, p0, Ling/galgaev/quran/activity/PrefFastFonts;->ArabVisibility:Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    xor-int/2addr p2, v4

    iget-object v2, p0, Ling/galgaev/quran/activity/PrefFastFonts;->TransVisibility:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    xor-int/2addr v2, v4

    and-int/2addr p2, v2

    if-eqz p2, :cond_9

    .line 619
    iget-object p2, p0, Ling/galgaev/quran/activity/PrefFastFonts;->keyFont:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 621
    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 625
    :cond_7
    iget-object p2, p0, Ling/galgaev/quran/activity/PrefFastFonts;->keyFont:Ljava/lang/String;

    const-string v0, "ChooseFont_Tafsir"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8

    .line 626
    invoke-interface {p1, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 628
    :cond_8
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_9
    :goto_1
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    const-string v0, "myLogs"

    const-string v1, "\u0441\u0440\u0430\u0431\u043e\u0442\u0430\u043b \u043e\u043d\u041a\u043b\u0438\u043a"

    .line 639
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 641
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 643
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v1, 0x7f09023b

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-eq p1, v1, :cond_4

    const v1, 0x7f09024e

    if-eq p1, v1, :cond_2

    const v1, 0x7f090251

    if-eq p1, v1, :cond_0

    goto/16 :goto_0

    .line 692
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/activity/PrefFastFonts;->loadAllPref()V

    const-string p1, "ChooseFont_Tafsir"

    .line 693
    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->keyFont:Ljava/lang/String;

    const-string p1, "colorFont_Tafsir"

    .line 695
    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->colorKey:Ljava/lang/String;

    .line 696
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->razdel_Names:[Ljava/lang/String;

    const/4 v1, 0x2

    aget-object p1, p1, v1

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->gdeColorSpiner:Ljava/lang/String;

    .line 702
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->switch_Visibil:Landroid/widget/Switch;

    iget-object v1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->TransVisibility:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 704
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->verTafsir:Ljava/lang/String;

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->resetSpiners(Ljava/lang/String;)V

    .line 707
    iget p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->rzmTrans:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->razmerTexta(I)V

    .line 708
    iget p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->intervalTrans:F

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->mejStrochInterval(F)V

    .line 710
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->TransVisibility:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 711
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->prefer_panel:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto/16 :goto_0

    .line 714
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->prefer_panel:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto/16 :goto_0

    .line 670
    :cond_2
    invoke-direct {p0}, Ling/galgaev/quran/activity/PrefFastFonts;->loadAllPref()V

    const-string p1, "ChooseFont_Perevod"

    .line 671
    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->keyFont:Ljava/lang/String;

    const-string p1, "colorFont_Perevod"

    .line 673
    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->colorKey:Ljava/lang/String;

    .line 674
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->razdel_Names:[Ljava/lang/String;

    const/4 v1, 0x1

    aget-object p1, p1, v1

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->gdeColorSpiner:Ljava/lang/String;

    .line 676
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->switch_Visibil:Landroid/widget/Switch;

    iget-object v1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->PerevodVisibility:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 679
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->verPerevod:Ljava/lang/String;

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->resetSpiners(Ljava/lang/String;)V

    .line 682
    iget p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->rzmPerevod:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->razmerTexta(I)V

    .line 683
    iget p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->intervalPerevod:F

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->mejStrochInterval(F)V

    .line 685
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->PerevodVisibility:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 686
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->prefer_panel:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 688
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->prefer_panel:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 646
    :cond_4
    invoke-direct {p0}, Ling/galgaev/quran/activity/PrefFastFonts;->loadAllPref()V

    const-string p1, "ChooseFont_Arab"

    .line 647
    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->keyFont:Ljava/lang/String;

    const-string p1, "colorFont_arab"

    .line 649
    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->colorKey:Ljava/lang/String;

    .line 650
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->razdel_Names:[Ljava/lang/String;

    aget-object p1, p1, v3

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->gdeColorSpiner:Ljava/lang/String;

    .line 654
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->switch_Visibil:Landroid/widget/Switch;

    iget-object v1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->ArabVisibility:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 657
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->verMushaf:Ljava/lang/String;

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->resetSpiners(Ljava/lang/String;)V

    .line 660
    iget p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->rzmArabic:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->razmerTexta(I)V

    .line 661
    iget p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->intervalArabic:F

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->mejStrochInterval(F)V

    .line 663
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->ArabVisibility:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 664
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->prefer_panel:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 666
    :cond_5
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->prefer_panel:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 720
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->keyFont:Ljava/lang/String;

    const-string v1, "lastFontPrefChoose"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 721
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 119
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0051

    .line 120
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->setContentView(I)V

    .line 122
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PrefFastFonts;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "otKogoPrishel"

    .line 125
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->prishol_Ot:Ljava/lang/String;

    const-string v0, "imenaShort"

    .line 131
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->razdel:[Ljava/lang/String;

    const-string v0, "imenaFull"

    .line 132
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->razdel_Names:[Ljava/lang/String;

    .line 134
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->prishol_Ot:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ling/galgaev/quran/activity/PrefFastFonts;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    .line 135
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_ME:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v2, "Choose_Quran_text"

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->verMushaf:Ljava/lang/String;

    .line 136
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v2, "Choose_Perevod"

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->verPerevod:Ljava/lang/String;

    .line 137
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v2, "Choose_Tafsir"

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->verTafsir:Ljava/lang/String;

    .line 139
    invoke-direct {p0}, Ling/galgaev/quran/activity/PrefFastFonts;->loadAllPref()V

    const p1, 0x7f09000d

    .line 141
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->prefer_panel:Landroid/widget/LinearLayout;

    .line 143
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->prefer_panel:Landroid/widget/LinearLayout;

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const p1, 0x7f09023b

    .line 145
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->radioArabic:Landroid/widget/RadioButton;

    .line 146
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->radioArabic:Landroid/widget/RadioButton;

    iget-object v1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->razdel:[Ljava/lang/String;

    aget-object v0, v1, v0

    invoke-direct {p0, p1, v0}, Ling/galgaev/quran/activity/PrefFastFonts;->textShortNameTextEnanble(Landroid/widget/RadioButton;Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->arabicIsEnable:Z

    const p1, 0x7f09024e

    .line 148
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->radioPerevod:Landroid/widget/RadioButton;

    .line 149
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->radioPerevod:Landroid/widget/RadioButton;

    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->razdel:[Ljava/lang/String;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-direct {p0, p1, v0}, Ling/galgaev/quran/activity/PrefFastFonts;->textShortNameTextEnanble(Landroid/widget/RadioButton;Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->perevodIsEnable:Z

    const p1, 0x7f090251

    .line 151
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->radioTrans:Landroid/widget/RadioButton;

    .line 152
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->radioTrans:Landroid/widget/RadioButton;

    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts;->razdel:[Ljava/lang/String;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-direct {p0, p1, v0}, Ling/galgaev/quran/activity/PrefFastFonts;->textShortNameTextEnanble(Landroid/widget/RadioButton;Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->transIsEnable:Z

    const p1, 0x7f0902f9

    .line 154
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Switch;

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->switch_Visibil:Landroid/widget/Switch;

    .line 158
    iget p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->intervalPerevod:F

    float-to-int p1, p1

    iput p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->valueFontInterval:I

    const p1, 0x7f0902b6

    .line 160
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->seekBarLineSpace:Landroid/widget/SeekBar;

    const p1, 0x7f09036b

    .line 161
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->tvTextLineSpace:Landroid/widget/TextView;

    .line 163
    iget p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->intervalPerevod:F

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->mejStrochInterval(F)V

    .line 165
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->seekBarLineSpace:Landroid/widget/SeekBar;

    new-instance v0, Ling/galgaev/quran/activity/PrefFastFonts$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/PrefFastFonts$1;-><init>(Ling/galgaev/quran/activity/PrefFastFonts;)V

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const p1, 0x7f090294

    .line 200
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->seekBarTextSize:Landroid/widget/SeekBar;

    const p1, 0x7f09036c

    .line 201
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->tvTextSize:Landroid/widget/TextView;

    .line 203
    iget p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->rzmPerevod:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->razmerTexta(I)V

    .line 206
    iget p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->rzmPerevod:I

    iput p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->valueFontSize:I

    .line 208
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->seekBarTextSize:Landroid/widget/SeekBar;

    new-instance v0, Ling/galgaev/quran/activity/PrefFastFonts$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/PrefFastFonts$2;-><init>(Ling/galgaev/quran/activity/PrefFastFonts;)V

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const p1, 0x7f090393

    .line 244
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->tvTextIndent:Landroid/widget/TextView;

    const p1, 0x7f090293

    .line 245
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefFastFonts;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->seekBarTextIndent:Landroid/widget/SeekBar;

    .line 246
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts;->seekBarTextIndent:Landroid/widget/SeekBar;

    new-instance v0, Ling/galgaev/quran/activity/PrefFastFonts$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/PrefFastFonts$3;-><init>(Ling/galgaev/quran/activity/PrefFastFonts;)V

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 272
    invoke-direct {p0}, Ling/galgaev/quran/activity/PrefFastFonts;->setSpinnerColorsUI()V

    .line 273
    invoke-direct {p0}, Ling/galgaev/quran/activity/PrefFastFonts;->setSpinnerFontsUI()V

    .line 275
    invoke-direct {p0}, Ling/galgaev/quran/activity/PrefFastFonts;->dostupnostElementovUI()V

    return-void
.end method

.method startUserColorSelect(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 768
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 769
    const-class v1, Ling/galgaev/quran/activity/PrefColorChoose;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "otKogoPrishel"

    .line 770
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "newColorView"

    .line 771
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 772
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/PrefFastFonts;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
