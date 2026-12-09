.class public Ling/galgaev/quran/dialog/DialogDatePicker;
.super Landroidx/fragment/app/DialogFragment;
.source "DialogDatePicker.java"

# interfaces
.implements Landroid/app/DatePickerDialog$OnDateSetListener;


# static fields
.field public static final TAG_DAY_SELECTED:Ljava/lang/String; = "dayOfMonth"

.field public static final TAG_MONTH_SELECTED:Ljava/lang/String; = "monthOfYear"

.field public static final TAG_YEAR_SELECTED:Ljava/lang/String; = "year"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    return-void
.end method

.method public static newInstance(Landroid/widget/DatePicker;III)Ling/galgaev/quran/dialog/DialogDatePicker;
    .locals 0

    .line 20
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 27
    new-instance p1, Ling/galgaev/quran/dialog/DialogDatePicker;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogDatePicker;-><init>()V

    .line 28
    invoke-virtual {p1, p0}, Ling/galgaev/quran/dialog/DialogDatePicker;->setArguments(Landroid/os/Bundle;)V

    return-object p1
.end method


# virtual methods
.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 7

    .line 38
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    const/4 v0, 0x1

    .line 39
    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result v4

    const/4 v0, 0x2

    .line 40
    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result v5

    const/4 v0, 0x5

    .line 41
    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result v6

    .line 44
    new-instance p1, Landroid/app/DatePickerDialog;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDatePicker;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    move-object v1, p1

    move-object v3, p0

    invoke-direct/range {v1 .. v6}, Landroid/app/DatePickerDialog;-><init>(Landroid/content/Context;Landroid/app/DatePickerDialog$OnDateSetListener;III)V

    return-object p1
.end method

.method public onDateSet(Landroid/widget/DatePicker;III)V
    .locals 1

    .line 56
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "year"

    .line 58
    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p2, "monthOfYear"

    .line 59
    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p2, "dayOfMonth"

    .line 60
    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 61
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDatePicker;->getTargetFragment()Landroidx/fragment/app/Fragment;

    move-result-object p2

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDatePicker;->getTargetRequestCode()I

    move-result p3

    const/4 p4, -0x1

    invoke-virtual {p2, p3, p4, p1}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method
