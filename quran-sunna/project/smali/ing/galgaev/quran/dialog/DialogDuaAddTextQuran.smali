.class public Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;
.super Landroidx/appcompat/app/AppCompatDialogFragment;
.source "DialogDuaAddTextQuran.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/ViewSwitcher$ViewFactory;
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field kolAya:[I

.field maxAya:I

.field mesto:[Ljava/lang/String;

.field npAya:Landroid/widget/NumberPicker;

.field npSura:Landroid/widget/NumberPicker;

.field posAya:I

.field posSura:I

.field rukus:[I

.field scroll:Landroid/widget/ScrollView;

.field snisPoslan:[I

.field textVer:I

.field private tvEndAya:Landroid/widget/TextView;

.field tvTextSuraName:Landroid/widget/TextSwitcher;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatDialogFragment;-><init>()V

    const-string v0, "myLogs"

    .line 31
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;I)Ljava/lang/String;
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getSuraInfo(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;I)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->setTochVieAyawMax(I)V

    return-void
.end method

.method private getSuraInfo(I)Ljava/lang/String;
    .locals 2

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<b>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v1

    invoke-virtual {v1}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "</b> - <i>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 293
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v1

    invoke-virtual {v1}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Perevod()[Ljava/lang/String;

    move-result-object v1

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method static newInstance(II)Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;
    .locals 3

    .line 43
    new-instance v0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;

    invoke-direct {v0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;-><init>()V

    .line 45
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "nomerSuri"

    .line 46
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p0, "nomerAya"

    .line 47
    invoke-virtual {v1, p0, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 48
    invoke-virtual {v0, v1}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method private setTochVieAyawMax(I)V
    .locals 2

    .line 190
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->kolAya:[I

    aget p1, v0, p1

    iput p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->maxAya:I

    .line 191
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npAya:Landroid/widget/NumberPicker;

    iget v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->maxAya:I

    invoke-virtual {p1, v0}, Landroid/widget/NumberPicker;->setMaxValue(I)V

    .line 192
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->tvEndAya:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->maxAya:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method getAyaFromCoordinate(F)I
    .locals 2

    .line 211
    iget v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->maxAya:I

    int-to-float v1, v0

    mul-float v1, v1, p1

    float-to-int p1, v1

    add-int/lit8 p1, p1, 0x1

    if-le p1, v0, :cond_0

    move p1, v0

    .line 218
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {v0, p1}, Landroid/widget/NumberPicker;->setValue(I)V

    return p1
.end method

.method getSuraFromCoordinate(F)I
    .locals 1

    const/high16 v0, 0x42e40000    # 114.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    add-int/lit8 p1, p1, 0x1

    const/16 v0, 0x72

    if-le p1, v0, :cond_0

    const/16 p1, 0x72

    .line 204
    :cond_0
    iput p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->posSura:I

    add-int/lit8 v0, p1, -0x1

    .line 205
    invoke-direct {p0, v0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->setTochVieAyawMax(I)V

    return p1
.end method

.method public makeView()Landroid/view/View;
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "makeView"

    .line 300
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x11

    .line 302
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 304
    sget-object v1, Landroid/graphics/Typeface;->SERIF:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object v0
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 281
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialogFragment;->onCancel(Landroid/content/DialogInterface;)V

    const-string p1, "myLogs"

    const-string v0, "Dialog 1: onCancel"

    .line 282
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 160
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {v0}, Landroid/widget/NumberPicker;->clearFocus()V

    .line 161
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {v0}, Landroid/widget/NumberPicker;->clearFocus()V

    .line 162
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 164
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v1, 0x7f090066

    if-eq p1, v1, :cond_1

    const v1, 0x7f090069

    if-eq p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "myLogs"

    const-string v1, " \u041e\u0422\u041c\u0415\u041d\u0410 "

    .line 179
    invoke-static {p1, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getTargetFragment()Landroidx/fragment/app/Fragment;

    move-result-object p1

    iget v1, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->textVer:I

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v0}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 181
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->dismiss()V

    goto :goto_0

    .line 169
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {p1}, Landroid/widget/NumberPicker;->getValue()I

    move-result p1

    const-string v1, "nomerSuri"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 170
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {p1}, Landroid/widget/NumberPicker;->getValue()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    const-string v1, "nomerAya"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 172
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getTargetFragment()Landroidx/fragment/app/Fragment;

    move-result-object p1

    iget v1, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->textVer:I

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2, v0}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 173
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->dismiss()V

    .line 186
    :goto_0
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->dismiss()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 55
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialogFragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 5

    .line 61
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getDialog()Landroid/app/Dialog;

    move-result-object p3

    const-string v0, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0410\u044f\u0442"

    invoke-virtual {p3, v0}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    const p3, 0x7f0c004a

    const/4 v0, 0x0

    .line 63
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 65
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const/4 p3, 0x1

    const-string v0, "nomerSuri"

    .line 66
    invoke-virtual {p2, v0, p3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, -0x1

    const-string v2, "nomerAya"

    .line 67
    invoke-virtual {p2, v2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    .line 69
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0335e6

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->kolAya:[I

    .line 71
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0338b0

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->mesto:[Ljava/lang/String;

    .line 72
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f033a18

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->snisPoslan:[I

    .line 73
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0335e8

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->rukus:[I

    const v2, 0x7f09029c

    .line 76
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ScrollView;

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->scroll:Landroid/widget/ScrollView;

    .line 79
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->scroll:Landroid/widget/ScrollView;

    new-instance v3, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran$1;

    invoke-direct {v3, p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran$1;-><init>(Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;)V

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    const v2, 0x7f090366

    .line 87
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextSwitcher;

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->tvTextSuraName:Landroid/widget/TextSwitcher;

    .line 88
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->tvTextSuraName:Landroid/widget/TextSwitcher;

    invoke-virtual {v2, p0}, Landroid/widget/TextSwitcher;->setFactory(Landroid/widget/ViewSwitcher$ViewFactory;)V

    .line 90
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const v3, 0x10a0002

    invoke-static {v2, v3}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v2

    .line 91
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    const v4, 0x10a0003

    invoke-static {v3, v4}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v3

    .line 93
    iget-object v4, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->tvTextSuraName:Landroid/widget/TextSwitcher;

    invoke-virtual {v4, v2}, Landroid/widget/TextSwitcher;->setInAnimation(Landroid/view/animation/Animation;)V

    .line 94
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->tvTextSuraName:Landroid/widget/TextSwitcher;

    invoke-virtual {v2, v3}, Landroid/widget/TextSwitcher;->setOutAnimation(Landroid/view/animation/Animation;)V

    const v2, 0x7f090015

    .line 96
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/NumberPicker;

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npSura:Landroid/widget/NumberPicker;

    const v2, 0x7f090014

    .line 97
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/NumberPicker;

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npAya:Landroid/widget/NumberPicker;

    .line 100
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {v2, p3}, Landroid/widget/NumberPicker;->setMinValue(I)V

    .line 101
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npSura:Landroid/widget/NumberPicker;

    const/16 v3, 0x72

    invoke-virtual {v2, v3}, Landroid/widget/NumberPicker;->setMaxValue(I)V

    .line 102
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {v2, v0}, Landroid/widget/NumberPicker;->setValue(I)V

    .line 103
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {v2, p3}, Landroid/widget/NumberPicker;->setWrapSelectorWheel(Z)V

    .line 105
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->tvTextSuraName:Landroid/widget/TextSwitcher;

    sub-int/2addr v0, p3

    invoke-direct {p0, v0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getSuraInfo(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V

    const v2, 0x7f09033b

    .line 108
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->tvEndAya:Landroid/widget/TextView;

    .line 109
    invoke-direct {p0, v0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->setTochVieAyawMax(I)V

    .line 111
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {v0, p3}, Landroid/widget/NumberPicker;->setMinValue(I)V

    .line 113
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {v0, p3}, Landroid/widget/NumberPicker;->setWrapSelectorWheel(Z)V

    .line 115
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npSura:Landroid/widget/NumberPicker;

    new-instance v2, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran$2;

    invoke-direct {v2, p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran$2;-><init>(Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;)V

    invoke-virtual {v0, v2}, Landroid/widget/NumberPicker;->setOnValueChangedListener(Landroid/widget/NumberPicker$OnValueChangeListener;)V

    .line 126
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getTargetRequestCode()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->textVer:I

    const v0, 0x7f090066

    .line 128
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 130
    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    invoke-virtual {v0}, Landroid/widget/Button;->requestFocus()Z

    const v0, 0x7f090069

    .line 133
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 134
    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eq p2, v1, :cond_0

    .line 140
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {v0}, Landroid/widget/NumberPicker;->clearFocus()V

    .line 141
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {v0}, Landroid/widget/NumberPicker;->clearFocus()V

    .line 142
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npAya:Landroid/widget/NumberPicker;

    add-int/2addr p2, p3

    invoke-virtual {v0, p2}, Landroid/widget/NumberPicker;->setValue(I)V

    :cond_0
    const p2, 0x7f0903bb

    .line 146
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 147
    invoke-virtual {p2, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const p2, 0x7f0903b9

    .line 149
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 150
    invoke-virtual {p2, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object p1
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 276
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 227
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    .line 228
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v1, 0x1

    if-eqz p2, :cond_5

    const v2, 0x7f0903bb

    if-eq p2, v1, :cond_4

    const/4 v3, 0x2

    if-eq p2, v3, :cond_0

    const/4 v0, 0x5

    if-eq p2, v0, :cond_5

    const/4 v0, 0x6

    if-eq p2, v0, :cond_4

    goto/16 :goto_1

    .line 251
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    .line 252
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " X="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " suraHeight="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "myLogs"

    invoke-static {v4, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " \u041f\u0440\u043e\u0446\u0435\u043d\u0442="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-float p2, p2

    div-float v5, v0, p2

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float v6, v6, v5

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    cmpg-float p2, v0, p2

    if-gtz p2, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    const/4 v4, 0x0

    cmpl-float v0, v0, v4

    if-lez v0, :cond_2

    const/4 v3, 0x1

    :cond_2
    and-int/2addr p2, v3

    if-eqz p2, :cond_5

    .line 258
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    if-ne p1, v2, :cond_3

    .line 259
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {p0, v5}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getSuraFromCoordinate(F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/NumberPicker;->setValue(I)V

    goto :goto_1

    .line 261
    :cond_3
    invoke-virtual {p0, v5}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getAyaFromCoordinate(F)I

    goto :goto_1

    .line 244
    :cond_4
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    if-ne p1, v2, :cond_5

    .line 245
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->tvTextSuraName:Landroid/widget/TextSwitcher;

    iget p2, p0, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->posSura:I

    sub-int/2addr p2, v1

    invoke-direct {p0, p2}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->getSuraInfo(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    :goto_1
    return v1
.end method
