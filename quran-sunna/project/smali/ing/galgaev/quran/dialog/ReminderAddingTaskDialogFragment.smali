.class public Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;
.super Landroidx/fragment/app/DialogFragment;
.source "ReminderAddingTaskDialogFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$AddingTaskListener;
    }
.end annotation


# static fields
.field public static final DIALOG_FRAGMENT_DATA:I = 0x1

.field public static final DIALOG_FRAGMENT_TIME:I = 0x2

.field public static final KEY_LINK:Ljava/lang/String; = "link"

.field public static final KEY_TITLE:Ljava/lang/String; = "title"

.field public static final TYPE_KEY:Ljava/lang/String; = "reminder_format"


# instance fields
.field private addingTaskListener:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$AddingTaskListener;

.field private calendar:Ljava/util/Calendar;

.field etDate:Landroid/widget/EditText;

.field etTime:Landroid/widget/EditText;

.field private isFirstSpinners_Initialization:Z

.field mStackLevel:I

.field task:Ling/galgaev/quran/objects/ModelTask;

.field private tilDate:Lcom/google/android/material/textfield/TextInputLayout;

.field private tvHijra:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    const/4 v0, 0x0

    .line 54
    iput v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->mStackLevel:I

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->showDialogSelect_Time()V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)Ljava/util/Calendar;
    .locals 0

    .line 40
    iget-object p0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->calendar:Ljava/util/Calendar;

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$AddingTaskListener;
    .locals 0

    .line 40
    iget-object p0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->addingTaskListener:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$AddingTaskListener;

    return-object p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)Z
    .locals 0

    .line 40
    iget-boolean p0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->isFirstSpinners_Initialization:Z

    return p0
.end method

.method static synthetic access$302(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;Z)Z
    .locals 0

    .line 40
    iput-boolean p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->isFirstSpinners_Initialization:Z

    return p1
.end method

.method static synthetic access$400(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;I)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->setRepeatValues(I)V

    return-void
.end method

.method private dateOff()V
    .locals 3

    .line 517
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->tvHijra:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 518
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->etTime:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 519
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->etDate:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 520
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/objects/ModelTask;->setDate(J)V

    return-void
.end method

.method private firstValuesUI()V
    .locals 2

    .line 297
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->tvHijra:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static newInstance(Ljava/lang/CharSequence;ILjava/lang/String;)Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;
    .locals 2

    .line 62
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "title"

    .line 63
    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string p0, "reminder_format"

    .line 64
    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p0, "link"

    .line 65
    invoke-virtual {v0, p0, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    new-instance p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;-><init>()V

    .line 68
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method

.method private setNewPreferenceValue(ZI)V
    .locals 1

    .line 346
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelTask;->getPreferences()I

    move-result v0

    invoke-static {v0, p2, p1}, Ling/galgaev/quran/Notif/Notif_loader;->modifyBit(III)I

    move-result p1

    .line 347
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/objects/ModelTask;->setPreferences(I)V

    return-void
.end method

.method private setRepeatValues(I)V
    .locals 5

    .line 442
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->tilDate:Lcom/google/android/material/textfield/TextInputLayout;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputLayout;->setVisibility(I)V

    if-nez p1, :cond_0

    .line 445
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->dateOff()V

    .line 446
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->weekOff()V

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 451
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->dateOff()V

    .line 452
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->setWeekText()V

    .line 453
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->showDialogSelectDaysInWeek()V

    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 457
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->showDialogSelect_Data()V

    .line 459
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->weekOff()V

    .line 460
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->tilDate:Lcom/google/android/material/textfield/TextInputLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputLayout;->setVisibility(I)V

    .line 462
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2

    .line 463
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->etDate:Landroid/widget/EditText;

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v1

    invoke-static {v1, v2}, Ling/galgaev/quran/common/UtilsTime;->getDate(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 464
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->etTime:Landroid/widget/EditText;

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v1

    invoke-static {v1, v2}, Ling/galgaev/quran/common/UtilsTime;->getTime(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 465
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->tvHijra:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v1

    const-string v3, " "

    invoke-static {v1, v2, v3}, Ling/galgaev/quran/common/UtilsTime;->getDateHijraDMY(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 468
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/objects/ModelTask;->setRepeatMode(I)V

    return-void
.end method

.method private setWeekText()V
    .locals 2

    .line 472
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->tvHijra:Landroid/widget/TextView;

    const-string v1, "<b>\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0414\u043d\u0438</b>"

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private showDialogSelect_Data()V
    .locals 3

    .line 286
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->etDate:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 287
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->etDate:Landroid/widget/EditText;

    const-string v1, " "

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 289
    :cond_0
    new-instance v0, Ling/galgaev/quran/dialog/DialogDatePicker;

    invoke-direct {v0}, Ling/galgaev/quran/dialog/DialogDatePicker;-><init>()V

    const/4 v1, 0x1

    .line 290
    invoke-virtual {v0, p0, v1}, Landroidx/fragment/app/DialogFragment;->setTargetFragment(Landroidx/fragment/app/Fragment;I)V

    .line 291
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    const-string v2, "DatePickerFragment"

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method private showDialogSelect_Time()V
    .locals 3

    .line 276
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->etTime:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 277
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->etTime:Landroid/widget/EditText;

    const-string v1, " "

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 279
    :cond_0
    new-instance v0, Ling/galgaev/quran/dialog/DialogTimePicker;

    invoke-direct {v0}, Ling/galgaev/quran/dialog/DialogTimePicker;-><init>()V

    const/4 v1, 0x2

    .line 280
    invoke-virtual {v0, p0, v1}, Landroidx/fragment/app/DialogFragment;->setTargetFragment(Landroidx/fragment/app/Fragment;I)V

    .line 281
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    const-string v2, "TimePickerFragment"

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method private uiOtherPreferences(Landroid/view/View;)V
    .locals 4

    .line 357
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0438\u0437 \u0431\u0430\u0437\u044b "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/ModelTask;->getPreferences()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x7f0902f4

    .line 359
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    .line 360
    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getPreferences()I

    move-result v1

    const/4 v2, 0x7

    invoke-static {v1, v2}, Ling/galgaev/quran/Notif/Notif_loader;->getBitInPos(II)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 361
    new-instance v1, Ling/galgaev/quran/dialog/-$$Lambda$ReminderAddingTaskDialogFragment$K8ddVUXSdZU9txANEKI6xxP5Qpo;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/-$$Lambda$ReminderAddingTaskDialogFragment$K8ddVUXSdZU9txANEKI6xxP5Qpo;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v0, 0x7f0902f3

    .line 363
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    .line 364
    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getPreferences()I

    move-result v1

    const/16 v2, 0x8

    invoke-static {v1, v2}, Ling/galgaev/quran/Notif/Notif_loader;->getBitInPos(II)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 365
    new-instance v1, Ling/galgaev/quran/dialog/-$$Lambda$ReminderAddingTaskDialogFragment$8FTHT21Ur9SPNNd5WkmxbgRCTRE;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/-$$Lambda$ReminderAddingTaskDialogFragment$8FTHT21Ur9SPNNd5WkmxbgRCTRE;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v0, 0x7f0902cb

    .line 367
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    .line 368
    new-instance v0, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget-object v2, Ling/galgaev/quran/objects/ModelTask;->IMPORTANCE_LEVELS:[Ljava/lang/String;

    const v3, 0x1090009

    invoke-direct {v0, v1, v3, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 371
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 372
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelTask;->getPreferences()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x5

    invoke-static {v0, v1, v2}, Ling/galgaev/quran/Notif/Notif_loader;->getTrueBitPosInRange(III)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 374
    new-instance v0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$5;

    invoke-direct {v0, p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$5;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private uiSpinnerColor(Landroid/view/View;)V
    .locals 4

    const v0, 0x7f0902ca

    .line 320
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    .line 322
    new-instance v0, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget-object v2, Ling/galgaev/quran/objects/ModelTask;->COLOR_BOX:[Ljava/lang/String;

    const v3, 0x1090009

    invoke-direct {v0, v1, v3, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 325
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 326
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelTask;->getPriority()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 328
    new-instance v0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$4;

    invoke-direct {v0, p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$4;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private uiSpinnerRepeat(Landroid/view/View;)V
    .locals 4

    const v0, 0x7f0902c9

    .line 399
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    const v1, 0x7f09034e

    .line 401
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->tvHijra:Landroid/widget/TextView;

    .line 402
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->tvHijra:Landroid/widget/TextView;

    new-instance v1, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$6;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$6;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 411
    new-instance p1, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget-object v2, Ling/galgaev/quran/objects/ModelTask;->REPEAT_MODE:[Ljava/lang/String;

    const v3, 0x1090009

    invoke-direct {p1, v1, v3, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 414
    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 415
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 417
    new-instance p1, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$7;

    invoke-direct {p1, p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$7;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)V

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private uiSpinnerType(Landroid/view/View;)V
    .locals 4

    const v0, 0x7f09026a

    .line 476
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    const v1, 0x7f090356

    .line 478
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 479
    new-instance v2, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$8;

    invoke-direct {v2, p0, v0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$8;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;Landroid/widget/RelativeLayout;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090353

    .line 489
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v1, "\u0441\u0441\u044b\u043b\u043a\u0430"

    .line 491
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0902cd

    .line 493
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    .line 494
    new-instance v0, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget-object v2, Ling/galgaev/quran/objects/ModelTask;->REMINDER_TYPS:[Ljava/lang/String;

    const v3, 0x1090009

    invoke-direct {v0, v1, v3, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 497
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 498
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelTask;->getType()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 500
    new-instance v0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$9;

    invoke-direct {v0, p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$9;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private weekOff()V
    .locals 2

    .line 524
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->tvHijra:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 525
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/ModelTask;->setIntDaysWeek(I)V

    .line 526
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/ModelTask;->setBuffWeekDay(I)V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 2

    .line 680
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->dismiss()V

    .line 681
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v1, "ReminderAddingTaskDialogFragment dismiss()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public dismissAllowingStateLoss()V
    .locals 2

    .line 686
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->dismissAllowingStateLoss()V

    .line 688
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v1, "ReminderAddingTaskDialogFragment dismissAllowingStateLoss()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$onCreateDialog$0$ReminderAddingTaskDialogFragment(Landroid/view/View;)V
    .locals 0

    .line 163
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->showDialogSelect_Data()V

    return-void
.end method

.method public synthetic lambda$onCreateDialog$1$ReminderAddingTaskDialogFragment(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 202
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 203
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$AddingTaskListener;

    invoke-interface {p1}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$AddingTaskListener;->onTaskAddingCancel()V

    return-void
.end method

.method public synthetic lambda$uiOtherPreferences$2$ReminderAddingTaskDialogFragment(Landroid/widget/CompoundButton;Z)V
    .locals 0

    const/4 p1, 0x7

    .line 361
    invoke-direct {p0, p2, p1}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->setNewPreferenceValue(ZI)V

    return-void
.end method

.method public synthetic lambda$uiOtherPreferences$3$ReminderAddingTaskDialogFragment(Landroid/widget/CompoundButton;Z)V
    .locals 0

    const/16 p1, 0x8

    .line 365
    invoke-direct {p0, p2, p1}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->setNewPreferenceValue(ZI)V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eq p1, v1, :cond_1

    if-eq p1, v0, :cond_0

    goto/16 :goto_0

    :cond_0
    if-ne p2, v2, :cond_2

    const-string p1, "hourOfDay"

    .line 657
    invoke-virtual {p3, p1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const-string p2, "minute"

    .line 658
    invoke-virtual {p3, p2, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    .line 660
    iget-object p3, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->calendar:Ljava/util/Calendar;

    const/16 v0, 0xb

    invoke-virtual {p3, v0, p1}, Ljava/util/Calendar;->set(II)V

    .line 661
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->calendar:Ljava/util/Calendar;

    const/16 p3, 0xc

    invoke-virtual {p1, p3, p2}, Ljava/util/Calendar;->set(II)V

    .line 662
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->calendar:Ljava/util/Calendar;

    const/16 p2, 0xd

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Ljava/util/Calendar;->set(II)V

    .line 665
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->etTime:Landroid/widget/EditText;

    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->calendar:Ljava/util/Calendar;

    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p2

    invoke-static {p2, p3}, Ling/galgaev/quran/common/UtilsTime;->getTime(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 667
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->calendar:Ljava/util/Calendar;

    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Ling/galgaev/quran/objects/ModelTask;->setDate(J)V

    goto :goto_0

    :cond_1
    if-ne p2, v2, :cond_2

    const-string p1, "year"

    .line 635
    invoke-virtual {p3, p1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const-string p2, "monthOfYear"

    .line 636
    invoke-virtual {p3, p2, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    const-string v3, "dayOfMonth"

    .line 637
    invoke-virtual {p3, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p3

    .line 639
    iget-object v2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->calendar:Ljava/util/Calendar;

    invoke-virtual {v2, v1, p1}, Ljava/util/Calendar;->set(II)V

    .line 640
    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->calendar:Ljava/util/Calendar;

    invoke-virtual {v1, v0, p2}, Ljava/util/Calendar;->set(II)V

    .line 641
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->calendar:Ljava/util/Calendar;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p3}, Ljava/util/Calendar;->set(II)V

    .line 643
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->etDate:Landroid/widget/EditText;

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->calendar:Ljava/util/Calendar;

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ling/galgaev/quran/common/UtilsTime;->getDate(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 645
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->tvHijra:Landroid/widget/TextView;

    invoke-static {p1, p2, p3}, Ling/galgaev/quran/common/UtilsTime;->getDateHijraDMY(III)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 646
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->calendar:Ljava/util/Calendar;

    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Ling/galgaev/quran/objects/ModelTask;->setDate(J)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 10

    .line 89
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$AddingTaskListener;

    iput-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->addingTaskListener:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$AddingTaskListener;

    if-eqz p1, :cond_0

    const-string v0, "level"

    .line 92
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->mStackLevel:I

    .line 96
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    const-string v0, "reminder_format"

    .line 104
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v2, "title"

    .line 105
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "link"

    .line 106
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    move-object p1, v1

    move-object v2, p1

    .line 109
    :goto_0
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v4, 0x7f1000f5

    .line 111
    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 113
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/fragment/app/FragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v4

    const v5, 0x7f0c004b

    .line 115
    invoke-virtual {v4, v5, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    const v4, 0x7f090321

    .line 117
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/google/android/material/textfield/TextInputLayout;

    .line 118
    invoke-virtual {v4}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v5

    .line 119
    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const v6, 0x7f09031f

    .line 122
    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/google/android/material/textfield/TextInputLayout;

    iput-object v6, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->tilDate:Lcom/google/android/material/textfield/TextInputLayout;

    .line 123
    iget-object v6, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->tilDate:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {v6}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v6

    iput-object v6, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->etDate:Landroid/widget/EditText;

    .line 125
    iget-object v6, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->tilDate:Lcom/google/android/material/textfield/TextInputLayout;

    const/4 v7, 0x4

    invoke-virtual {v6, v7}, Lcom/google/android/material/textfield/TextInputLayout;->setVisibility(I)V

    const v6, 0x7f090320

    .line 127
    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/google/android/material/textfield/TextInputLayout;

    .line 128
    invoke-virtual {v6}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v7

    iput-object v7, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->etTime:Landroid/widget/EditText;

    .line 130
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f1001be

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/google/android/material/textfield/TextInputLayout;->setHint(Ljava/lang/CharSequence;)V

    .line 131
    iget-object v7, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->tilDate:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f1001bc

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/google/android/material/textfield/TextInputLayout;->setHint(Ljava/lang/CharSequence;)V

    .line 132
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f1001bd

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/google/android/material/textfield/TextInputLayout;->setHint(Ljava/lang/CharSequence;)V

    .line 134
    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 137
    new-instance v7, Ling/galgaev/quran/objects/ModelTask;

    invoke-direct {v7}, Ling/galgaev/quran/objects/ModelTask;-><init>()V

    iput-object v7, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    .line 138
    iget-object v7, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v7, v2}, Ling/galgaev/quran/objects/ModelTask;->setTitle(Ljava/lang/String;)V

    .line 139
    iget-object v2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v2, v0}, Ling/galgaev/quran/objects/ModelTask;->setType(I)V

    .line 140
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/objects/ModelTask;->setLink(Ljava/lang/String;)V

    .line 142
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    const/16 v0, 0x190

    invoke-virtual {p1, v0}, Ling/galgaev/quran/objects/ModelTask;->setPreferences(I)V

    .line 145
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->calendar:Ljava/util/Calendar;

    const/4 p1, 0x1

    .line 149
    iput-boolean p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->isFirstSpinners_Initialization:Z

    .line 152
    invoke-direct {p0, v1}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->uiSpinnerRepeat(Landroid/view/View;)V

    .line 153
    invoke-direct {p0, v1}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->uiSpinnerType(Landroid/view/View;)V

    .line 154
    invoke-direct {p0, v1}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->uiSpinnerColor(Landroid/view/View;)V

    .line 155
    invoke-direct {p0, v1}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->uiOtherPreferences(Landroid/view/View;)V

    .line 161
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->firstValuesUI()V

    .line 163
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->etDate:Landroid/widget/EditText;

    new-instance v0, Ling/galgaev/quran/dialog/-$$Lambda$ReminderAddingTaskDialogFragment$bdyFYZMBlCEdF00_PS57PRNa8Ww;

    invoke-direct {v0, p0}, Ling/galgaev/quran/dialog/-$$Lambda$ReminderAddingTaskDialogFragment$bdyFYZMBlCEdF00_PS57PRNa8Ww;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 165
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->etTime:Landroid/widget/EditText;

    new-instance v0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$1;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f1000f2

    .line 176
    new-instance v0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;

    invoke-direct {v0, p0, v5}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;Landroid/widget/EditText;)V

    invoke-virtual {v3, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const p1, 0x7f1000ed

    .line 200
    new-instance v0, Ling/galgaev/quran/dialog/-$$Lambda$ReminderAddingTaskDialogFragment$-I9-PekcreVMG7DUKrDrbeduL-w;

    invoke-direct {v0, p0}, Ling/galgaev/quran/dialog/-$$Lambda$ReminderAddingTaskDialogFragment$-I9-PekcreVMG7DUKrDrbeduL-w;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)V

    invoke-virtual {v3, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 208
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 209
    new-instance v0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;

    invoke-direct {v0, p0, v5, v4, v6}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;Landroid/widget/EditText;Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/textfield/TextInputLayout;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    return-object p1
.end method

.method public onDestroyView()V
    .locals 2

    .line 717
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onDestroyView()V

    .line 719
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v1, "ReminderAddingTaskDialogFragment onDestroyView()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDetach()V
    .locals 2

    .line 693
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onDetach()V

    .line 695
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v0, v0, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;

    if-eqz v0, :cond_0

    .line 696
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->finish()V

    .line 698
    :cond_0
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v1, "ReminderAddingTaskDialogFragment onDetach()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 79
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 80
    iget v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->mStackLevel:I

    const-string v1, "level"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 703
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onStart()V

    .line 705
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v1, "ReminderAddingTaskDialogFragment onStart()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStop()V
    .locals 2

    .line 710
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onStop()V

    .line 712
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v1, "ReminderAddingTaskDialogFragment onStop()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public showDialogSelectDaysInWeek()V
    .locals 6

    .line 531
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelTask;->getBoolArrWeekDays()[Z

    move-result-object v0

    .line 533
    sget-object v1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v3}, Ling/galgaev/quran/objects/ModelTask;->getIntDaysWeek()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u041f\u0435\u0440\u0435\u0434 \u043e\u0442\u043a\u0440\u044b\u0442\u0438\u0435\u043c \u043d\u0435\u0434\u0435\u043b\u0438 \u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u043b\u0438 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/util/Arrays;->toString([Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 535
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0434\u043d\u0438"

    .line 537
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 539
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f0c0055

    const/4 v4, 0x0

    .line 540
    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 542
    new-instance v3, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$10;

    invoke-direct {v3, p0, v0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$10;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;[Z)V

    const v4, 0x7f090087

    .line 570
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    const/4 v5, 0x1

    .line 571
    aget-boolean v5, v0, v5

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 572
    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v4, 0x7f090088

    .line 574
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    const/4 v5, 0x2

    .line 575
    aget-boolean v5, v0, v5

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 576
    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v4, 0x7f090089

    .line 578
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    const/4 v5, 0x3

    .line 579
    aget-boolean v5, v0, v5

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 580
    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v4, 0x7f09008a

    .line 582
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    const/4 v5, 0x4

    .line 583
    aget-boolean v5, v0, v5

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 584
    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v4, 0x7f09008b

    .line 586
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    const/4 v5, 0x5

    .line 587
    aget-boolean v5, v0, v5

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 588
    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v4, 0x7f09008c

    .line 590
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    const/4 v5, 0x6

    .line 591
    aget-boolean v5, v0, v5

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 592
    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v4, 0x7f09008d

    .line 594
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    const/4 v5, 0x0

    .line 595
    aget-boolean v5, v0, v5

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 596
    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 598
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 601
    new-instance v2, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$11;

    invoke-direct {v2, p0, v0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$11;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;[Z)V

    const v3, 0x7f1000f2

    invoke-virtual {v1, v3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 614
    new-instance v2, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$12;

    invoke-direct {v2, p0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$12;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)V

    const v3, 0x7f1000ed

    invoke-virtual {v1, v3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 621
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    .line 622
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 624
    sget-object v1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v3}, Ling/galgaev/quran/objects/ModelTask;->getIntDaysWeek()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u041f\u043e\u0441\u043b\u0435 \u043e\u0442\u043a\u0440\u044b\u0442\u0438 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/util/Arrays;->toString([Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
