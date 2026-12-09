.class public Ling/galgaev/quran/dialog/DialogChooseRange;
.super Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;
.source "DialogChooseRange.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/dialog/DialogChooseRange$OnRangeSelectedListener;
    }
.end annotation


# static fields
.field public static final AYA_END:Ljava/lang/String; = "end_aya"

.field public static final AYA_START:Ljava/lang/String; = "bigin_aya"

.field public static final CONFIG:Ljava/lang/String; = "open_mode"

.field public static final LENGHT_VALUE:Ljava/lang/String; = "all_lenght"


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field arrayStars:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field config:I

.field etBegin:Landroid/widget/EditText;

.field etEnd:Landroid/widget/EditText;

.field private isMultiSliderToch:Z

.field private multiSlider:Lio/apptik/widget/MultiSlider;

.field sPref:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;-><init>()V

    const-string v0, "myLogs"

    .line 38
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->LOG_TAG:Ljava/lang/String;

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->arrayStars:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/dialog/DialogChooseRange;)Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->isMultiSliderToch:Z

    return p0
.end method

.method static synthetic access$002(Ling/galgaev/quran/dialog/DialogChooseRange;Z)Z
    .locals 0

    .line 31
    iput-boolean p1, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->isMultiSliderToch:Z

    return p1
.end method

.method static synthetic access$100(Ling/galgaev/quran/dialog/DialogChooseRange;)Lio/apptik/widget/MultiSlider;
    .locals 0

    .line 31
    iget-object p0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->multiSlider:Lio/apptik/widget/MultiSlider;

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/dialog/DialogChooseRange;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogChooseRange;->returnRangeToActivity()V

    return-void
.end method

.method private returnRangeToActivity()V
    .locals 4

    .line 202
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->etBegin:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->etEnd:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 203
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseRange;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v2, "\u0417\u0430\u0434\u0430\u0439\u0442\u0435 \u041e\u0431\u0430 \u0437\u043d\u0430\u0447\u0435\u043d\u0438\u044f"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    return-void

    .line 207
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->etBegin:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 208
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->etEnd:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sub-int v3, v2, v0

    if-gez v3, :cond_1

    .line 211
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseRange;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v2, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0435\u0435 \u0437\u043d\u0430\u0447\u0435\u043d\u0438\u0435, \u0434\u043e\u043b\u0436\u043d\u043e \u0431\u044b\u0442\u044c \u0431\u043e\u043b\u044c\u0448\u0435 \u043f\u0435\u0440\u0432\u043e\u0433\u043e"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    return-void

    .line 216
    :cond_1
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseRange;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/dialog/DialogChooseRange$OnRangeSelectedListener;

    iget v3, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->config:I

    invoke-interface {v1, v0, v2, v3}, Ling/galgaev/quran/dialog/DialogChooseRange$OnRangeSelectedListener;->rangeSelected(III)V

    .line 218
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseRange;->dismiss()V

    return-void
.end method

.method private savePref()V
    .locals 5

    .line 225
    new-instance v0, Ljava/util/ArrayList;

    new-instance v1, Ljava/util/LinkedHashSet;

    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->arrayStars:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 229
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v2, 0x1

    const-string v3, "keyStarsChanged"

    .line 230
    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 233
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const-string v3, "Stars_size"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/4 v2, 0x0

    .line 236
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 239
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Star_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 241
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 243
    :cond_0
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 252
    invoke-super {p0, p1}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->onCancel(Landroid/content/DialogInterface;)V

    const-string p1, "myLogs"

    const-string v0, "Dialog 1: onCancel"

    .line 253
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 189
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f090058

    if-eq p1, v0, :cond_1

    const v0, 0x7f090065

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 191
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogChooseRange;->returnRangeToActivity()V

    goto :goto_0

    .line 195
    :cond_1
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseRange;->dismiss()V

    :goto_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    .line 60
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseRange;->getDialog()Landroid/app/Dialog;

    move-result-object p3

    const-string v0, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0434\u0438\u0430\u043f\u0430\u0437\u043e\u043d"

    invoke-virtual {p3, v0}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    const p3, 0x7f0c00dc

    const/4 v0, 0x0

    .line 61
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 63
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseRange;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-static {p2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->sPref:Landroid/content/SharedPreferences;

    const p2, 0x7f090065

    .line 71
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    const p3, 0x7f090058

    .line 72
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/Button;

    const v0, 0x7f0900e1

    .line 74
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->etBegin:Landroid/widget/EditText;

    const v0, 0x7f0900e0

    .line 75
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->etEnd:Landroid/widget/EditText;

    const v0, 0x7f090254

    .line 81
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lio/apptik/widget/MultiSlider;

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->multiSlider:Lio/apptik/widget/MultiSlider;

    .line 82
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->multiSlider:Lio/apptik/widget/MultiSlider;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lio/apptik/widget/MultiSlider;->setMin(I)V

    .line 88
    iput-boolean v1, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->isMultiSliderToch:Z

    .line 89
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->multiSlider:Lio/apptik/widget/MultiSlider;

    new-instance v1, Ling/galgaev/quran/dialog/DialogChooseRange$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/DialogChooseRange$1;-><init>(Ling/galgaev/quran/dialog/DialogChooseRange;)V

    invoke-virtual {v0, v1}, Lio/apptik/widget/MultiSlider;->setOnThumbValueChangeListener(Lio/apptik/widget/MultiSlider$OnThumbValueChangeListener;)V

    .line 105
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->etEnd:Landroid/widget/EditText;

    new-instance v1, Ling/galgaev/quran/dialog/DialogChooseRange$2;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/DialogChooseRange$2;-><init>(Ling/galgaev/quran/dialog/DialogChooseRange;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 124
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->etBegin:Landroid/widget/EditText;

    new-instance v1, Ling/galgaev/quran/dialog/DialogChooseRange$3;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/DialogChooseRange$3;-><init>(Ling/galgaev/quran/dialog/DialogChooseRange;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 145
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->etEnd:Landroid/widget/EditText;

    new-instance v1, Ling/galgaev/quran/dialog/DialogChooseRange$4;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/DialogChooseRange$4;-><init>(Ling/galgaev/quran/dialog/DialogChooseRange;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 157
    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    invoke-virtual {p3, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method public onDestroyView()V
    .locals 2

    .line 52
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseRange;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseRange;->getRetainInstance()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 53
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseRange;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setDismissMessage(Landroid/os/Message;)V

    .line 55
    :cond_0
    invoke-super {p0}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->onDestroyView()V

    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 248
    invoke-super {p0, p1}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public onResume()V
    .locals 7

    .line 169
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseRange;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "all_lenght"

    const/4 v2, 0x3

    .line 170
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    const-string v3, "bigin_aya"

    .line 171
    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v4, "end_aya"

    .line 172
    invoke-virtual {v0, v4, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v5, 0x0

    const-string v6, "open_mode"

    .line 173
    invoke-virtual {v0, v6, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->config:I

    .line 175
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->etBegin:Landroid/widget/EditText;

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 176
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->etEnd:Landroid/widget/EditText;

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 178
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->multiSlider:Lio/apptik/widget/MultiSlider;

    invoke-virtual {v0, v1}, Lio/apptik/widget/MultiSlider;->setMax(I)V

    .line 180
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->multiSlider:Lio/apptik/widget/MultiSlider;

    invoke-virtual {v0, v5}, Lio/apptik/widget/MultiSlider;->getThumb(I)Lio/apptik/widget/MultiSlider$Thumb;

    move-result-object v0

    invoke-virtual {v0, v3}, Lio/apptik/widget/MultiSlider$Thumb;->setValue(I)Lio/apptik/widget/MultiSlider$Thumb;

    .line 181
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseRange;->multiSlider:Lio/apptik/widget/MultiSlider;

    invoke-virtual {v0, v2}, Lio/apptik/widget/MultiSlider;->getThumb(I)Lio/apptik/widget/MultiSlider$Thumb;

    move-result-object v0

    invoke-virtual {v0, v4}, Lio/apptik/widget/MultiSlider$Thumb;->setValue(I)Lio/apptik/widget/MultiSlider$Thumb;

    .line 183
    invoke-super {p0}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->onResume()V

    return-void
.end method
