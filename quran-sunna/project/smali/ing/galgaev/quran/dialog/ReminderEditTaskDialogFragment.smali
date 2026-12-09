.class public Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;
.super Landroidx/fragment/app/DialogFragment;
.source "ReminderEditTaskDialogFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$EditingTaskListener;
    }
.end annotation


# instance fields
.field private calendar:Ljava/util/Calendar;

.field private editingTaskListener:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$EditingTaskListener;

.field private etDate:Landroid/widget/EditText;

.field private etTime:Landroid/widget/EditText;

.field private isFirstSpinners_Initialization:Z

.field private task:Ling/galgaev/quran/objects/ModelTask;

.field private tilDate:Lcom/google/android/material/textfield/TextInputLayout;

.field private tvHijra:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->showDialogSelect_Data()V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->showDialogSelect_Time()V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/objects/ModelTask;
    .locals 0

    .line 42
    iget-object p0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    return-object p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ljava/util/Calendar;
    .locals 0

    .line 42
    iget-object p0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    return-object p0
.end method

.method static synthetic access$400(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$EditingTaskListener;
    .locals 0

    .line 42
    iget-object p0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->editingTaskListener:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$EditingTaskListener;

    return-object p0
.end method

.method static synthetic access$500(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Z
    .locals 0

    .line 42
    iget-boolean p0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->isFirstSpinners_Initialization:Z

    return p0
.end method

.method static synthetic access$502(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;Z)Z
    .locals 0

    .line 42
    iput-boolean p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->isFirstSpinners_Initialization:Z

    return p1
.end method

.method static synthetic access$600(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;I)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->setRepeatValues(I)V

    return-void
.end method

.method private dateOff()V
    .locals 3

    .line 500
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->tvHijra:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 501
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->etTime:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 502
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->etDate:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 503
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/objects/ModelTask;->setDate(J)V

    return-void
.end method

.method private firstValuesUI()V
    .locals 6

    .line 280
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->tvHijra:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 282
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 283
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->setWeekText()V

    .line 285
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    .line 286
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->tilDate:Lcom/google/android/material/textfield/TextInputLayout;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputLayout;->setVisibility(I)V

    goto :goto_0

    .line 288
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->tilDate:Lcom/google/android/material/textfield/TextInputLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputLayout;->setVisibility(I)V

    .line 291
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_3

    .line 292
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v0

    if-ne v0, v1, :cond_2

    .line 293
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->tvHijra:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v1

    const-string v3, " "

    invoke-static {v1, v2, v3}, Ling/galgaev/quran/common/UtilsTime;->getDateHijraDMY(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 294
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->etDate:Landroid/widget/EditText;

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v1

    invoke-static {v1, v2}, Ling/galgaev/quran/common/UtilsTime;->getDate(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 296
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->etTime:Landroid/widget/EditText;

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v1

    invoke-static {v1, v2}, Ling/galgaev/quran/common/UtilsTime;->getTime(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    return-void
.end method

.method public static newInstance(Ling/galgaev/quran/objects/ModelTask;)Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;
    .locals 5

    .line 58
    new-instance v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-direct {v0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;-><init>()V

    .line 60
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 61
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getTitle()Ljava/lang/String;

    move-result-object v2

    const-string v3, "title"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getType()I

    move-result v2

    const-string v3, "type"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 63
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getAction()I

    move-result v2

    const-string v3, "action"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 64
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v2

    const-string v3, "repeat"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 65
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getMinutesPlus()I

    move-result v2

    const-string v3, "minutesPlus"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 66
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getIntDaysWeek()I

    move-result v2

    const-string v3, "intWeekDays"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 67
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v2

    const-string v4, "date"

    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 68
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getPriority()I

    move-result v2

    const-string v3, "priority"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 70
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getPreferences()I

    move-result v2

    const-string v3, "preferences"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 71
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v2

    const-string v4, "time_stamp"

    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 72
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelTask;->getLink()Ljava/lang/String;

    move-result-object p0

    const-string v2, "link"

    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    invoke-virtual {v0, v1}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method private setNewPreferenceValue(ZI)V
    .locals 1

    .line 331
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelTask;->getPreferences()I

    move-result v0

    invoke-static {v0, p2, p1}, Ling/galgaev/quran/Notif/Notif_loader;->modifyBit(III)I

    move-result p1

    .line 332
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/objects/ModelTask;->setPreferences(I)V

    return-void
.end method

.method private setRepeatValues(I)V
    .locals 5

    .line 425
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->tilDate:Lcom/google/android/material/textfield/TextInputLayout;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputLayout;->setVisibility(I)V

    if-nez p1, :cond_0

    .line 428
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->dateOff()V

    .line 429
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->weekOff()V

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 434
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->dateOff()V

    .line 435
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->setWeekText()V

    .line 436
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->showDialogSelectDaysInWeek()V

    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 440
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->showDialogSelect_Data()V

    .line 442
    invoke-direct {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->weekOff()V

    .line 443
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->tilDate:Lcom/google/android/material/textfield/TextInputLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputLayout;->setVisibility(I)V

    .line 445
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2

    .line 446
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->etDate:Landroid/widget/EditText;

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v1

    invoke-static {v1, v2}, Ling/galgaev/quran/common/UtilsTime;->getDate(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 447
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->etTime:Landroid/widget/EditText;

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v1

    invoke-static {v1, v2}, Ling/galgaev/quran/common/UtilsTime;->getTime(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 448
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->tvHijra:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v1

    const-string v3, " "

    invoke-static {v1, v2, v3}, Ling/galgaev/quran/common/UtilsTime;->getDateHijraDMY(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 451
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/objects/ModelTask;->setRepeatMode(I)V

    return-void
.end method

.method private setWeekText()V
    .locals 2

    .line 455
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->tvHijra:Landroid/widget/TextView;

    const-string v1, "<b>\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0414\u043d\u0438</b>"

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private showDialogSelect_Data()V
    .locals 3

    .line 269
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->etDate:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 270
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->etDate:Landroid/widget/EditText;

    const-string v1, " "

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 272
    :cond_0
    new-instance v0, Ling/galgaev/quran/dialog/DialogDatePicker;

    invoke-direct {v0}, Ling/galgaev/quran/dialog/DialogDatePicker;-><init>()V

    const/4 v1, 0x1

    .line 273
    invoke-virtual {v0, p0, v1}, Landroidx/fragment/app/DialogFragment;->setTargetFragment(Landroidx/fragment/app/Fragment;I)V

    .line 274
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    const-string v2, "DatePickerFragment"

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method private showDialogSelect_Time()V
    .locals 3

    .line 259
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->etTime:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 260
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->etTime:Landroid/widget/EditText;

    const-string v1, " "

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 262
    :cond_0
    new-instance v0, Ling/galgaev/quran/dialog/DialogTimePicker;

    invoke-direct {v0}, Ling/galgaev/quran/dialog/DialogTimePicker;-><init>()V

    const/4 v1, 0x2

    .line 263
    invoke-virtual {v0, p0, v1}, Landroidx/fragment/app/DialogFragment;->setTargetFragment(Landroidx/fragment/app/Fragment;I)V

    .line 264
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    const-string v2, "TimePickerFragment"

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method private uiOtherPreferences(Landroid/view/View;)V
    .locals 4

    .line 343
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0438\u0437 \u0431\u0430\u0437\u044b "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/ModelTask;->getPreferences()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x7f0902f4

    .line 345
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    .line 346
    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getPreferences()I

    move-result v1

    const/4 v2, 0x7

    invoke-static {v1, v2}, Ling/galgaev/quran/Notif/Notif_loader;->getBitInPos(II)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 347
    new-instance v1, Ling/galgaev/quran/dialog/-$$Lambda$ReminderEditTaskDialogFragment$5eT7yS3pCUmkPc9pux4vSjIf0bU;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/-$$Lambda$ReminderEditTaskDialogFragment$5eT7yS3pCUmkPc9pux4vSjIf0bU;-><init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v0, 0x7f0902f3

    .line 349
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    .line 350
    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getPreferences()I

    move-result v1

    const/16 v2, 0x8

    invoke-static {v1, v2}, Ling/galgaev/quran/Notif/Notif_loader;->getBitInPos(II)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 351
    new-instance v1, Ling/galgaev/quran/dialog/-$$Lambda$ReminderEditTaskDialogFragment$9q3uOi5ba1nShfbpl_L_RQyhMko;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/-$$Lambda$ReminderEditTaskDialogFragment$9q3uOi5ba1nShfbpl_L_RQyhMko;-><init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v0, 0x7f0902cb

    .line 353
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    .line 354
    new-instance v0, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget-object v2, Ling/galgaev/quran/objects/ModelTask;->IMPORTANCE_LEVELS:[Ljava/lang/String;

    const v3, 0x1090009

    invoke-direct {v0, v1, v3, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 357
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 358
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelTask;->getPreferences()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x5

    invoke-static {v0, v1, v2}, Ling/galgaev/quran/Notif/Notif_loader;->getTrueBitPosInRange(III)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 360
    new-instance v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$7;

    invoke-direct {v0, p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$7;-><init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private uiSpinnerColor(Landroid/view/View;)V
    .locals 4

    const v0, 0x7f0902ca

    .line 304
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    .line 306
    new-instance v0, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget-object v2, Ling/galgaev/quran/objects/ModelTask;->COLOR_BOX:[Ljava/lang/String;

    const v3, 0x1090009

    invoke-direct {v0, v1, v3, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 309
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 310
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelTask;->getPriority()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 312
    new-instance v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$6;

    invoke-direct {v0, p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$6;-><init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private uiSpinnerRepeat(Landroid/view/View;)V
    .locals 4

    const v0, 0x7f0902c9

    .line 383
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    const v1, 0x7f09034e

    .line 385
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->tvHijra:Landroid/widget/TextView;

    .line 386
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->tvHijra:Landroid/widget/TextView;

    new-instance v1, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$8;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$8;-><init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 394
    new-instance p1, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget-object v2, Ling/galgaev/quran/objects/ModelTask;->REPEAT_MODE:[Ljava/lang/String;

    const v3, 0x1090009

    invoke-direct {p1, v1, v3, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 397
    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 398
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 400
    new-instance p1, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$9;

    invoke-direct {p1, p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$9;-><init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)V

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private uiSpinnerType(Landroid/view/View;)V
    .locals 4

    const v0, 0x7f09026a

    .line 459
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    const v1, 0x7f090356

    .line 461
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 462
    new-instance v2, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$10;

    invoke-direct {v2, p0, v0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$10;-><init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;Landroid/widget/RelativeLayout;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090353

    .line 472
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v1, "\u0441\u0441\u044b\u043b\u043a\u0430"

    .line 474
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0902cd

    .line 476
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    .line 477
    new-instance v0, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget-object v2, Ling/galgaev/quran/objects/ModelTask;->REMINDER_TYPS:[Ljava/lang/String;

    const v3, 0x1090009

    invoke-direct {v0, v1, v3, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 480
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 481
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelTask;->getType()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 483
    new-instance v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$11;

    invoke-direct {v0, p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$11;-><init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private weekOff()V
    .locals 2

    .line 507
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->tvHijra:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 508
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/ModelTask;->setIntDaysWeek(I)V

    .line 509
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/ModelTask;->setBuffWeekDay(I)V

    return-void
.end method


# virtual methods
.method public synthetic lambda$uiOtherPreferences$0$ReminderEditTaskDialogFragment(Landroid/widget/CompoundButton;Z)V
    .locals 0

    const/4 p1, 0x7

    .line 347
    invoke-direct {p0, p2, p1}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->setNewPreferenceValue(ZI)V

    return-void
.end method

.method public synthetic lambda$uiOtherPreferences$1$ReminderEditTaskDialogFragment(Landroid/widget/CompoundButton;Z)V
    .locals 0

    const/16 p1, 0x8

    .line 351
    invoke-direct {p0, p2, p1}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->setNewPreferenceValue(ZI)V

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

    .line 640
    invoke-virtual {p3, p1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const-string p2, "minute"

    .line 641
    invoke-virtual {p3, p2, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    .line 643
    iget-object p3, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    const/16 v0, 0xb

    invoke-virtual {p3, v0, p1}, Ljava/util/Calendar;->set(II)V

    .line 644
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    const/16 p3, 0xc

    invoke-virtual {p1, p3, p2}, Ljava/util/Calendar;->set(II)V

    .line 645
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    const/16 p2, 0xd

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Ljava/util/Calendar;->set(II)V

    .line 648
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->etTime:Landroid/widget/EditText;

    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p2

    invoke-static {p2, p3}, Ling/galgaev/quran/common/UtilsTime;->getTime(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 650
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Ling/galgaev/quran/objects/ModelTask;->setDate(J)V

    goto :goto_0

    :cond_1
    if-ne p2, v2, :cond_2

    const-string p1, "year"

    .line 618
    invoke-virtual {p3, p1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const-string p2, "monthOfYear"

    .line 619
    invoke-virtual {p3, p2, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    const-string v3, "dayOfMonth"

    .line 620
    invoke-virtual {p3, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p3

    .line 622
    iget-object v2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    invoke-virtual {v2, v1, p1}, Ljava/util/Calendar;->set(II)V

    .line 623
    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    invoke-virtual {v1, v0, p2}, Ljava/util/Calendar;->set(II)V

    .line 624
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p3}, Ljava/util/Calendar;->set(II)V

    .line 626
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->etDate:Landroid/widget/EditText;

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ling/galgaev/quran/common/UtilsTime;->getDate(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 627
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->tvHijra:Landroid/widget/TextView;

    invoke-static {p1, p2, p3}, Ling/galgaev/quran/common/UtilsTime;->getDateHijraDMY(III)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 629
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Ling/galgaev/quran/objects/ModelTask;->setDate(J)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 22

    move-object/from16 v0, p0

    .line 84
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$EditingTaskListener;

    iput-object v1, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->editingTaskListener:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$EditingTaskListener;

    .line 86
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "title"

    .line 87
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v2, 0x0

    const-string v3, "type"

    .line 88
    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    const-string v3, "action"

    .line 89
    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    const-string v3, "repeat"

    .line 90
    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    const-string v3, "minutesPlus"

    .line 91
    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    const-string v3, "intWeekDays"

    .line 93
    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v9

    const-wide/16 v14, 0x0

    const-string v3, "date"

    .line 94
    invoke-virtual {v1, v3, v14, v15}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v10

    const-string v3, "priority"

    .line 95
    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v12

    const-string v3, "time_stamp"

    .line 96
    invoke-virtual {v1, v3, v14, v15}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    const-string v13, "link"

    .line 97
    invoke-virtual {v1, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    const-string v13, "preferences"

    const/4 v14, 0x0

    .line 98
    invoke-virtual {v1, v13, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 100
    sget-object v13, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, " repeat mode"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    sget-object v13, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "intWeekDays - \u0414\u043d\u0438 \u043d\u0435\u0434\u0435\u043b\u0438 \u0447\u0438\u0441\u043b\u043e "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    sget-object v13, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, " time_stamp "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    new-instance v14, Ling/galgaev/quran/objects/ModelTask;

    const/4 v13, 0x0

    move-wide/from16 v18, v2

    move-object v3, v14

    move-object v2, v14

    const-wide/16 v20, 0x0

    move-wide/from16 v14, v18

    move/from16 v17, v1

    invoke-direct/range {v3 .. v17}, Ling/galgaev/quran/objects/ModelTask;-><init>(Ljava/lang/String;IIIIIJIIJLjava/lang/String;I)V

    iput-object v2, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    .line 107
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v2, 0x7f1000ef

    .line 109
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 111
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f0c00de

    const/4 v4, 0x0

    .line 112
    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f090321

    .line 114
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/textfield/TextInputLayout;

    .line 115
    invoke-virtual {v3}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v4

    const v5, 0x7f09031f

    .line 117
    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/google/android/material/textfield/TextInputLayout;

    iput-object v5, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->tilDate:Lcom/google/android/material/textfield/TextInputLayout;

    .line 118
    iget-object v5, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->tilDate:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {v5}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v5

    iput-object v5, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->etDate:Landroid/widget/EditText;

    const v5, 0x7f090320

    .line 120
    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/google/android/material/textfield/TextInputLayout;

    .line 121
    invoke-virtual {v5}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v6

    iput-object v6, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->etTime:Landroid/widget/EditText;

    .line 123
    iget-object v6, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v6}, Ling/galgaev/quran/objects/ModelTask;->getTitle()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 124
    invoke-virtual {v4}, Landroid/widget/EditText;->length()I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setSelection(I)V

    .line 126
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v6

    iput-object v6, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    .line 128
    iget-object v6, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v6}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v6

    cmp-long v8, v6, v20

    if-eqz v8, :cond_0

    .line 129
    iget-object v6, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    iget-object v7, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v7}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 131
    :cond_0
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f1001be

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/google/android/material/textfield/TextInputLayout;->setHint(Ljava/lang/CharSequence;)V

    .line 132
    iget-object v6, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->tilDate:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f1001bc

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/google/android/material/textfield/TextInputLayout;->setHint(Ljava/lang/CharSequence;)V

    .line 133
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f1001bd

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/google/android/material/textfield/TextInputLayout;->setHint(Ljava/lang/CharSequence;)V

    .line 135
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 150
    sget-object v5, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "3 \u0413\u043e\u0434 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u043c\u0435\u0441\u044f\u0446 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    const/4 v9, 0x2

    invoke-virtual {v7, v9}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u0414\u0435\u043d\u044c "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    const/4 v9, 0x5

    invoke-virtual {v7, v9}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u0432\u0440\u0435\u043c\u044f "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    const/16 v9, 0xa

    invoke-virtual {v7, v9}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ":"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->calendar:Ljava/util/Calendar;

    const/16 v9, 0xc

    invoke-virtual {v7, v9}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    iput-boolean v8, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->isFirstSpinners_Initialization:Z

    .line 155
    invoke-direct {v0, v2}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->uiSpinnerRepeat(Landroid/view/View;)V

    .line 156
    invoke-direct {v0, v2}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->uiSpinnerType(Landroid/view/View;)V

    .line 157
    invoke-direct {v0, v2}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->uiSpinnerColor(Landroid/view/View;)V

    .line 158
    invoke-direct {v0, v2}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->uiOtherPreferences(Landroid/view/View;)V

    .line 164
    invoke-direct/range {p0 .. p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->firstValuesUI()V

    .line 166
    iget-object v2, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->etDate:Landroid/widget/EditText;

    new-instance v5, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$1;

    invoke-direct {v5, v0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$1;-><init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)V

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 173
    iget-object v2, v0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->etTime:Landroid/widget/EditText;

    new-instance v5, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$2;

    invoke-direct {v5, v0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$2;-><init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)V

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f1000f2

    .line 184
    new-instance v5, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;

    invoke-direct {v5, v0, v4}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;-><init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f1000ed

    .line 211
    new-instance v5, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$4;

    invoke-direct {v5, v0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$4;-><init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)V

    invoke-virtual {v1, v2, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 220
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v1

    .line 221
    new-instance v2, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$5;

    invoke-direct {v2, v0, v4, v3}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$5;-><init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;Landroid/widget/EditText;Lcom/google/android/material/textfield/TextInputLayout;)V

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    return-object v1
.end method

.method public showDialogSelectDaysInWeek()V
    .locals 6

    .line 514
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelTask;->getBoolArrWeekDays()[Z

    move-result-object v0

    .line 516
    sget-object v1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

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

    .line 518
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0434\u043d\u0438"

    .line 520
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 522
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f0c0055

    const/4 v4, 0x0

    .line 523
    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 525
    new-instance v3, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$12;

    invoke-direct {v3, p0, v0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$12;-><init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;[Z)V

    const v4, 0x7f090087

    .line 553
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    const/4 v5, 0x1

    .line 554
    aget-boolean v5, v0, v5

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 555
    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v4, 0x7f090088

    .line 557
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    const/4 v5, 0x2

    .line 558
    aget-boolean v5, v0, v5

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 559
    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v4, 0x7f090089

    .line 561
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    const/4 v5, 0x3

    .line 562
    aget-boolean v5, v0, v5

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 563
    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v4, 0x7f09008a

    .line 565
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    const/4 v5, 0x4

    .line 566
    aget-boolean v5, v0, v5

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 567
    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v4, 0x7f09008b

    .line 569
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    const/4 v5, 0x5

    .line 570
    aget-boolean v5, v0, v5

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 571
    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v4, 0x7f09008c

    .line 573
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    const/4 v5, 0x6

    .line 574
    aget-boolean v5, v0, v5

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 575
    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v4, 0x7f09008d

    .line 577
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    const/4 v5, 0x0

    .line 578
    aget-boolean v5, v0, v5

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 579
    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 581
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 584
    new-instance v2, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$13;

    invoke-direct {v2, p0, v0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$13;-><init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;[Z)V

    const v3, 0x7f1000f2

    invoke-virtual {v1, v3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 597
    new-instance v2, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$14;

    invoke-direct {v2, p0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$14;-><init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)V

    const v3, 0x7f1000ed

    invoke-virtual {v1, v3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 604
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    .line 605
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 607
    sget-object v1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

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
