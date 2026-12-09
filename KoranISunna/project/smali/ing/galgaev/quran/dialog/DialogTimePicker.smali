.class public Ling/galgaev/quran/dialog/DialogTimePicker;
.super Landroidx/fragment/app/DialogFragment;
.source "DialogTimePicker.java"

# interfaces
.implements Landroid/app/TimePickerDialog$OnTimeSetListener;


# static fields
.field public static final TAG_HOUR_SELECTED:Ljava/lang/String; = "hourOfDay"

.field public static final TAG_MINUTE_SELECTED:Ljava/lang/String; = "minute"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 7

    .line 24
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    const/16 v0, 0xb

    .line 25
    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result v4

    const/16 v0, 0xc

    .line 26
    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result v5

    .line 28
    new-instance p1, Landroid/app/TimePickerDialog;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogTimePicker;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogTimePicker;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v6

    move-object v1, p1

    move-object v3, p0

    invoke-direct/range {v1 .. v6}, Landroid/app/TimePickerDialog;-><init>(Landroid/content/Context;Landroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V

    return-object p1
.end method

.method public onTimeSet(Landroid/widget/TimePicker;II)V
    .locals 1

    .line 35
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "hourOfDay"

    .line 37
    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p2, "minute"

    .line 38
    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 39
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogTimePicker;->getTargetFragment()Landroidx/fragment/app/Fragment;

    move-result-object p2

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogTimePicker;->getTargetRequestCode()I

    move-result p3

    const/4 v0, -0x1

    invoke-virtual {p2, p3, v0, p1}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method
