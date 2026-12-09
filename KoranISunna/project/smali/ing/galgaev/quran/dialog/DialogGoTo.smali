.class public Ling/galgaev/quran/dialog/DialogGoTo;
.super Landroidx/appcompat/app/AppCompatDialogFragment;
.source "DialogGoTo.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/ViewSwitcher$ViewFactory;
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/dialog/DialogGoTo$onSomeEventListener;
    }
.end annotation


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field kolAya:[I

.field maxAya:I

.field mesto:[Ljava/lang/String;

.field npAya:Landroid/widget/NumberPicker;

.field npSura:Landroid/widget/NumberPicker;

.field posSura:I

.field rukus:[I

.field scroll:Landroid/widget/ScrollView;

.field snisPoslan:[I

.field someEventListener:Ling/galgaev/quran/dialog/DialogGoTo$onSomeEventListener;

.field tochAya:Landroid/view/View;

.field tochSura:Landroid/view/View;

.field private tvEndAya:Landroid/widget/TextView;

.field tvTextSuraName:Landroid/widget/TextSwitcher;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatDialogFragment;-><init>()V

    const-string v0, "myLogs"

    .line 35
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogGoTo;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/dialog/DialogGoTo;I)Ljava/lang/String;
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Ling/galgaev/quran/dialog/DialogGoTo;->getSuraInfo(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/dialog/DialogGoTo;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Ling/galgaev/quran/dialog/DialogGoTo;->setTochVieAyawMax(I)V

    return-void
.end method

.method private getSuraInfo(I)Ljava/lang/String;
    .locals 3

    .line 354
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<font face=\"sans\"><small>\u041f\u043e\u0440\u044f\u0434\u043e\u043a \u0441\u043d\u0438\u0441\u043f\u043ec\u043b\u0430\u043d\u0438\u044f - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->snisPoslan:[I

    aget v1, v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "<br/>\u0422\u0435\u043c\u044b <i>(\u0440\u0443\u043a\u0443)</i> - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->rukus:[I

    aget v1, v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "</small></font>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 358
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "<b>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoTo;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v2

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "</b> - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->mesto:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "<br/><i>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 360
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoTo;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v2

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Perevod()[Ljava/lang/String;

    move-result-object v2

    aget-object p1, v2, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "</i><br/>"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private setTochVieAyawMax(I)V
    .locals 2

    .line 48
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogGoTo;->kolAya:[I

    aget p1, v0, p1

    iput p1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->maxAya:I

    .line 49
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npAya:Landroid/widget/NumberPicker;

    iget v0, p0, Ling/galgaev/quran/dialog/DialogGoTo;->maxAya:I

    invoke-virtual {p1, v0}, Landroid/widget/NumberPicker;->setMaxValue(I)V

    .line 50
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->tvEndAya:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->maxAya:I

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

    .line 69
    iget v0, p0, Ling/galgaev/quran/dialog/DialogGoTo;->maxAya:I

    int-to-float v1, v0

    mul-float v1, v1, p1

    float-to-int p1, v1

    add-int/lit8 p1, p1, 0x1

    if-le p1, v0, :cond_0

    move p1, v0

    .line 76
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npAya:Landroid/widget/NumberPicker;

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

    .line 62
    :cond_0
    iput p1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->posSura:I

    add-int/lit8 v0, p1, -0x1

    .line 63
    invoke-direct {p0, v0}, Ling/galgaev/quran/dialog/DialogGoTo;->setTochVieAyawMax(I)V

    return p1
.end method

.method public makeView()Landroid/view/View;
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "makeView"

    .line 367
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 368
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoTo;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x11

    .line 369
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 371
    sget-object v1, Landroid/graphics/Typeface;->SERIF:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object v0
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 347
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialogFragment;->onCancel(Landroid/content/DialogInterface;)V

    const-string p1, "myLogs"

    const-string v0, "Dialog 1: onCancel"

    .line 348
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 284
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {v0}, Landroid/widget/NumberPicker;->clearFocus()V

    .line 285
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {v0}, Landroid/widget/NumberPicker;->clearFocus()V

    .line 287
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 289
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v1, "nomerAya"

    const-string v2, "nomerSuri"

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_0

    .line 293
    :sswitch_0
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoTo;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    .line 295
    instance-of v3, p1, Ling/galgaev/quran/dialog/DialogGoTo$onSomeEventListener;

    const-string v4, "myLogs"

    if-eqz v3, :cond_0

    .line 296
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSomeEventListener \u0435\u0441\u0442\u044c \u0442\u0430\u043a\u043e\u0439 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441. \u0430\u044f\u0442="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {v1}, Landroid/widget/NumberPicker;->getValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    check-cast p1, Ling/galgaev/quran/dialog/DialogGoTo$onSomeEventListener;

    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {v0}, Landroid/widget/NumberPicker;->getValue()I

    move-result v0

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {v1}, Landroid/widget/NumberPicker;->getValue()I

    move-result v1

    invoke-interface {p1, v0, v1}, Ling/galgaev/quran/dialog/DialogGoTo$onSomeEventListener;->someEvent(II)V

    goto/16 :goto_0

    :cond_0
    const-string p1, "\u041d\u0435\u0442\u0443 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0430 \u0437\u043d\u0430\u0447\u0438\u0442 \u043d\u0435 \u043b\u0438\u0441\u0442\u043c\u0438\u043a\u0441 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441"

    .line 300
    invoke-static {v4, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoTo;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-class v3, Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {v0, p1, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 302
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {p1}, Landroid/widget/NumberPicker;->getValue()I

    move-result p1

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 303
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {p1}, Landroid/widget/NumberPicker;->getValue()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 304
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogGoTo;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 328
    :sswitch_1
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoTo;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-class v3, Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v0, p1, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 329
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {p1}, Landroid/widget/NumberPicker;->getValue()I

    move-result p1

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 330
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {p1}, Landroid/widget/NumberPicker;->getValue()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 331
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogGoTo;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 320
    :sswitch_2
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoTo;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-class v3, Ling/galgaev/quran/Q_PaperPage;

    invoke-virtual {v0, p1, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 321
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {p1}, Landroid/widget/NumberPicker;->getValue()I

    move-result p1

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 322
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {p1}, Landroid/widget/NumberPicker;->getValue()I

    move-result p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 323
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogGoTo;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 313
    :sswitch_3
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoTo;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-class v3, Ling/galgaev/quran/Q_Naizust;

    invoke-virtual {v0, p1, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 314
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {p1}, Landroid/widget/NumberPicker;->getValue()I

    move-result p1

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 315
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {p1}, Landroid/widget/NumberPicker;->getValue()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 316
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogGoTo;->startActivity(Landroid/content/Intent;)V

    .line 336
    :goto_0
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoTo;->dismiss()V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f09006f -> :sswitch_3
        0x7f090074 -> :sswitch_2
        0x7f090075 -> :sswitch_1
        0x7f090078 -> :sswitch_0
    .end sparse-switch
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 5

    .line 157
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoTo;->getDialog()Landroid/app/Dialog;

    move-result-object p3

    const-string v0, "\u041f\u0435\u0440\u0435\u0439\u0442\u0438"

    invoke-virtual {p3, v0}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    const p3, 0x7f0c0052

    const/4 v0, 0x0

    .line 159
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 161
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoTo;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const/4 p3, 0x1

    const-string v0, "SuraNumber"

    .line 162
    invoke-virtual {p2, v0, p3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, -0x1

    const-string v2, "AyaNumber"

    .line 163
    invoke-virtual {p2, v2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    .line 164
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0414\u0438\u0430\u043b\u043e\u0433 \u043f\u0435\u0440\u0435\u0434\u0430\u043d\u043d\u043e\u0435 \u0437\u043d\u0430\u0447\u0435\u043d\u0438\u0435 \u0421\u0423\u0420\u0410 = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "myLogs"

    invoke-static {v3, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0414\u0438\u0430\u043b\u043e\u0433 \u043f\u0435\u0440\u0435\u0434\u0430\u043d\u043d\u043e\u0435 \u0437\u043d\u0430\u0447\u0435\u043d\u0438\u0435 AYA = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoTo;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0335e6

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->kolAya:[I

    .line 169
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoTo;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0338b0

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->mesto:[Ljava/lang/String;

    .line 170
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoTo;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f033a18

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->snisPoslan:[I

    .line 171
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoTo;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0335e8

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->rukus:[I

    const v2, 0x7f09029c

    .line 176
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ScrollView;

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->scroll:Landroid/widget/ScrollView;

    .line 179
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->scroll:Landroid/widget/ScrollView;

    new-instance v3, Ling/galgaev/quran/dialog/DialogGoTo$1;

    invoke-direct {v3, p0}, Ling/galgaev/quran/dialog/DialogGoTo$1;-><init>(Ling/galgaev/quran/dialog/DialogGoTo;)V

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    const v2, 0x7f090366

    .line 187
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextSwitcher;

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->tvTextSuraName:Landroid/widget/TextSwitcher;

    .line 188
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->tvTextSuraName:Landroid/widget/TextSwitcher;

    invoke-virtual {v2, p0}, Landroid/widget/TextSwitcher;->setFactory(Landroid/widget/ViewSwitcher$ViewFactory;)V

    .line 190
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoTo;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const v3, 0x10a0002

    invoke-static {v2, v3}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v2

    .line 192
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogGoTo;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    const v4, 0x10a0003

    invoke-static {v3, v4}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v3

    .line 195
    iget-object v4, p0, Ling/galgaev/quran/dialog/DialogGoTo;->tvTextSuraName:Landroid/widget/TextSwitcher;

    invoke-virtual {v4, v2}, Landroid/widget/TextSwitcher;->setInAnimation(Landroid/view/animation/Animation;)V

    .line 196
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->tvTextSuraName:Landroid/widget/TextSwitcher;

    invoke-virtual {v2, v3}, Landroid/widget/TextSwitcher;->setOutAnimation(Landroid/view/animation/Animation;)V

    const v2, 0x7f090015

    .line 198
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/NumberPicker;

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npSura:Landroid/widget/NumberPicker;

    const v2, 0x7f090014

    .line 199
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/NumberPicker;

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npAya:Landroid/widget/NumberPicker;

    .line 212
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {v2, p3}, Landroid/widget/NumberPicker;->setMinValue(I)V

    .line 213
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npSura:Landroid/widget/NumberPicker;

    const/16 v3, 0x72

    invoke-virtual {v2, v3}, Landroid/widget/NumberPicker;->setMaxValue(I)V

    .line 214
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {v2, v0}, Landroid/widget/NumberPicker;->setValue(I)V

    .line 215
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {v2, p3}, Landroid/widget/NumberPicker;->setWrapSelectorWheel(Z)V

    .line 218
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->tvTextSuraName:Landroid/widget/TextSwitcher;

    sub-int/2addr v0, p3

    invoke-direct {p0, v0}, Ling/galgaev/quran/dialog/DialogGoTo;->getSuraInfo(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V

    const v2, 0x7f09033b

    .line 221
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->tvEndAya:Landroid/widget/TextView;

    .line 222
    invoke-direct {p0, v0}, Ling/galgaev/quran/dialog/DialogGoTo;->setTochVieAyawMax(I)V

    .line 224
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {v0, p3}, Landroid/widget/NumberPicker;->setMinValue(I)V

    .line 229
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {v0, p3}, Landroid/widget/NumberPicker;->setWrapSelectorWheel(Z)V

    .line 231
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npSura:Landroid/widget/NumberPicker;

    new-instance v2, Ling/galgaev/quran/dialog/DialogGoTo$2;

    invoke-direct {v2, p0}, Ling/galgaev/quran/dialog/DialogGoTo$2;-><init>(Ling/galgaev/quran/dialog/DialogGoTo;)V

    invoke-virtual {v0, v2}, Landroid/widget/NumberPicker;->setOnValueChangedListener(Landroid/widget/NumberPicker$OnValueChangeListener;)V

    const v0, 0x7f090078

    .line 247
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    const v2, 0x7f09006f

    .line 248
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    const v3, 0x7f090075

    .line 249
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    const v4, 0x7f090074

    .line 250
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 253
    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 254
    invoke-virtual {v2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 255
    invoke-virtual {v3, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 256
    invoke-virtual {v4, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eq p2, v1, :cond_0

    .line 260
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {v1}, Landroid/widget/NumberPicker;->clearFocus()V

    .line 261
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npAya:Landroid/widget/NumberPicker;

    invoke-virtual {v1}, Landroid/widget/NumberPicker;->clearFocus()V

    .line 262
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npAya:Landroid/widget/NumberPicker;

    add-int/2addr p2, p3

    invoke-virtual {v1, p2}, Landroid/widget/NumberPicker;->setValue(I)V

    .line 263
    invoke-virtual {v0}, Landroid/widget/Button;->requestFocus()Z

    :cond_0
    const p2, 0x7f0903bb

    .line 266
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 267
    invoke-virtual {p2, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const p2, 0x7f0903b9

    .line 269
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 270
    invoke-virtual {p2, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object p1
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 342
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 85
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    .line 86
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

    .line 109
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    .line 110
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

    .line 111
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

    .line 116
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    if-ne p1, v2, :cond_3

    .line 117
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->npSura:Landroid/widget/NumberPicker;

    invoke-virtual {p0, v5}, Ling/galgaev/quran/dialog/DialogGoTo;->getSuraFromCoordinate(F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/NumberPicker;->setValue(I)V

    goto :goto_1

    .line 119
    :cond_3
    invoke-virtual {p0, v5}, Ling/galgaev/quran/dialog/DialogGoTo;->getAyaFromCoordinate(F)I

    goto :goto_1

    .line 102
    :cond_4
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    if-ne p1, v2, :cond_5

    .line 103
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogGoTo;->tvTextSuraName:Landroid/widget/TextSwitcher;

    iget p2, p0, Ling/galgaev/quran/dialog/DialogGoTo;->posSura:I

    sub-int/2addr p2, v1

    invoke-direct {p0, p2}, Ling/galgaev/quran/dialog/DialogGoTo;->getSuraInfo(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    :goto_1
    return v1
.end method
