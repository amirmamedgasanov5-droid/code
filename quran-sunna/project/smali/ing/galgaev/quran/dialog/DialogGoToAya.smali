.class public Ling/galgaev/quran/dialog/DialogGoToAya;
.super Landroidx/appcompat/app/AppCompatDialogFragment;
.source "DialogGoToAya.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field kolAya:[I

.field private maxAya:I

.field npAya:Landroid/widget/NumberPicker;

.field pos:I

.field rukus:[I

.field snisPoslan:[I

.field tvTextSuraName:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatDialogFragment;-><init>()V

    const-string v0, "myLogs"

    .line 28
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->LOG_TAG:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method getAyaFromCoordinate(F)I
    .locals 2

    .line 177
    iget v0, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->maxAya:I

    int-to-float v1, v0

    mul-float v1, v1, p1

    float-to-int p1, v1

    add-int/lit8 p1, p1, 0x1

    if-le p1, v0, :cond_0

    move p1, v0

    .line 184
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {v0, p1}, Landroid/widget/NumberPicker;->setValue(I)V

    return p1
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 144
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialogFragment;->onCancel(Landroid/content/DialogInterface;)V

    const-string p1, "myLogs"

    const-string v0, "Dialog 1: onCancel"

    .line 145
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 104
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {v0}, Landroid/widget/NumberPicker;->clearFocus()V

    .line 106
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 109
    :sswitch_0
    const-class p1, Ling/galgaev/quran/Q_ListMiX;

    iget v0, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->pos:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {v1}, Landroid/widget/NumberPicker;->getValue()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, p1, v0, v1}, Ling/galgaev/quran/dialog/DialogGoToAya;->startAct(Ljava/lang/Class;II)V

    goto :goto_0

    .line 117
    :sswitch_1
    const-class p1, Ling/galgaev/quran/Q_VisualAya;

    iget v0, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->pos:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {v1}, Landroid/widget/NumberPicker;->getValue()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, p1, v0, v1}, Ling/galgaev/quran/dialog/DialogGoToAya;->startAct(Ljava/lang/Class;II)V

    goto :goto_0

    .line 113
    :sswitch_2
    const-class p1, Ling/galgaev/quran/Q_PaperPage;

    iget v0, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->pos:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {v1}, Landroid/widget/NumberPicker;->getValue()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Ling/galgaev/quran/dialog/DialogGoToAya;->startAct(Ljava/lang/Class;II)V

    goto :goto_0

    .line 121
    :sswitch_3
    const-class p1, Ling/galgaev/quran/Q_Naizust;

    iget v0, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->pos:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {v1}, Landroid/widget/NumberPicker;->getValue()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, p1, v0, v1}, Ling/galgaev/quran/dialog/DialogGoToAya;->startAct(Ljava/lang/Class;II)V

    .line 126
    :goto_0
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoToAya;->dismiss()V

    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f09006f -> :sswitch_3
        0x7f090074 -> :sswitch_2
        0x7f090075 -> :sswitch_1
        0x7f090078 -> :sswitch_0
    .end sparse-switch
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 4

    .line 43
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoToAya;->getDialog()Landroid/app/Dialog;

    move-result-object p3

    const-string v0, "\u041f\u0435\u0440\u0435\u0439\u0442\u0438 \u043d\u0430 \u0410\u044f\u0442"

    invoke-virtual {p3, v0}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    const p3, 0x7f0c0053

    const/4 v0, 0x0

    .line 45
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 47
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoToAya;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const/4 p3, 0x1

    const-string v0, "SuraNumber"

    .line 48
    invoke-virtual {p2, v0, p3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->pos:I

    .line 49
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0414\u0438\u0430\u043b\u043e\u0433 \u043f\u0435\u0440\u0435\u0434\u0430\u043d\u043d\u043e\u0435 \u0437\u043d\u0430\u0447\u0435\u043d\u0438\u0435 = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->pos:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "myLogs"

    invoke-static {v0, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoToAya;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0335e6

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->kolAya:[I

    .line 57
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->kolAya:[I

    iget v0, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->pos:I

    aget p2, p2, v0

    iput p2, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->maxAya:I

    .line 59
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoToAya;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0338b0

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    .line 60
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoToAya;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f033a18

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->snisPoslan:[I

    .line 61
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoToAya;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0335e8

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->rukus:[I

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<font face=\"sans\"><small>\u041f\u043e\u0440\u044f\u0434\u043e\u043a \u0441\u043d\u0438\u0441\u043f\u043ec\u043b\u0430\u043d\u0438\u044f - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->snisPoslan:[I

    iget v2, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->pos:I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "<br/>\u0422\u0435\u043c\u044b <i>(\u0440\u0443\u043a\u0443)</i> - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->rukus:[I

    iget v2, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->pos:I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "</small></font>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f090365

    .line 67
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->tvTextSuraName:Landroid/widget/TextView;

    const v1, 0x7f090013

    .line 69
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/NumberPicker;

    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->npAya:Landroid/widget/NumberPicker;

    .line 71
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->tvTextSuraName:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "<b><u>"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->pos:I

    aget-object p2, p2, v3

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "</u><br/><i>"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoToAya;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-static {p2}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p2

    invoke-virtual {p2}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object p2

    iget v3, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->pos:I

    aget-object p2, p2, v3

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "</b> - "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoToAya;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-static {p2}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p2

    invoke-virtual {p2}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Perevod()[Ljava/lang/String;

    move-result-object p2

    iget v3, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->pos:I

    aget-object p2, p2, v3

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "</i><br/>"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 71
    invoke-static {p2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 77
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {p2, p3}, Landroid/widget/NumberPicker;->setMinValue(I)V

    .line 78
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->npAya:Landroid/widget/NumberPicker;

    iget v0, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->maxAya:I

    invoke-virtual {p2, v0}, Landroid/widget/NumberPicker;->setMaxValue(I)V

    .line 79
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {p2, p3}, Landroid/widget/NumberPicker;->setValue(I)V

    .line 80
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {p2, p3}, Landroid/widget/NumberPicker;->setWrapSelectorWheel(Z)V

    const p2, 0x7f09033b

    .line 82
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 83
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, ""

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/dialog/DialogGoToAya;->maxAya:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, 0x7f090078

    .line 84
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    const p3, 0x7f090075

    .line 85
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/Button;

    const v0, 0x7f09006f

    .line 86
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    const v1, 0x7f090074

    .line 87
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 89
    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 90
    invoke-virtual {p3, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 92
    invoke-virtual {v1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0903b9

    .line 94
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 95
    invoke-virtual {p2, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object p1
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 139
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    .line 151
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    .line 152
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v1, 0x1

    if-eqz p2, :cond_0

    const/4 v2, 0x2

    if-eq p2, v2, :cond_0

    goto :goto_1

    .line 159
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    .line 160
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " X="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " suraHeight="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v2, "myLogs"

    invoke-static {v2, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " \u041f\u0440\u043e\u0446\u0435\u043d\u0442="

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-float p1, p1

    div-float v3, v0, p1

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float v4, v4, v3

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x0

    cmpg-float p1, v0, p1

    if-gtz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2

    const/4 p2, 0x1

    :cond_2
    and-int/2addr p1, p2

    if-eqz p1, :cond_3

    .line 166
    invoke-virtual {p0, v3}, Ling/galgaev/quran/dialog/DialogGoToAya;->getAyaFromCoordinate(F)I

    :cond_3
    :goto_1
    return v1
.end method

.method startAct(Ljava/lang/Class;II)V
    .locals 2

    .line 131
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 132
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoToAya;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string p1, "nomerSuri"

    .line 133
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "nomerAya"

    .line 134
    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 135
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogGoToAya;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
