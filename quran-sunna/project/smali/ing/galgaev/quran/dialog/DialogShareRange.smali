.class public Ling/galgaev/quran/dialog/DialogShareRange;
.super Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;
.source "DialogShareRange.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final AYA_NUM:Ljava/lang/String; = "open_aya"

.field public static final SURA_NUM:Ljava/lang/String; = "open_sura"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 84
    invoke-super {p0, p1}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->onCancel(Landroid/content/DialogInterface;)V

    .line 85
    sget-object p1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v0, "Dialog share range: onCancel"

    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 4

    .line 32
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogShareRange;->getDialog()Landroid/app/Dialog;

    move-result-object p3

    const-string v0, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0430\u044f\u0442\u044b"

    invoke-virtual {p3, v0}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    const/4 p3, 0x0

    const v0, 0x7f0c0054

    .line 33
    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 35
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogShareRange;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const/4 v0, 0x1

    const-string v1, "open_sura"

    .line 36
    invoke-virtual {p2, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "open_aya"

    .line 37
    invoke-virtual {p2, v2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    .line 39
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogShareRange;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v2

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getKol_aya_v_surah()[I

    move-result-object v2

    const v3, 0x7f090254

    .line 41
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lio/apptik/widget/MultiSlider;

    sub-int/2addr v1, v0

    .line 43
    aget v1, v2, v1

    invoke-virtual {v3, v1}, Lio/apptik/widget/MultiSlider;->setMax(I)V

    .line 45
    invoke-virtual {v3, p3}, Lio/apptik/widget/MultiSlider;->getThumb(I)Lio/apptik/widget/MultiSlider$Thumb;

    move-result-object p3

    invoke-virtual {p3, p2}, Lio/apptik/widget/MultiSlider$Thumb;->setValue(I)Lio/apptik/widget/MultiSlider$Thumb;

    .line 46
    invoke-virtual {v3, v0}, Lio/apptik/widget/MultiSlider;->getThumb(I)Lio/apptik/widget/MultiSlider$Thumb;

    move-result-object p3

    invoke-virtual {p3, p2}, Lio/apptik/widget/MultiSlider$Thumb;->setValue(I)Lio/apptik/widget/MultiSlider$Thumb;

    .line 48
    new-instance p2, Ling/galgaev/quran/dialog/DialogShareRange$1;

    invoke-direct {p2, p0}, Ling/galgaev/quran/dialog/DialogShareRange$1;-><init>(Ling/galgaev/quran/dialog/DialogShareRange;)V

    invoke-virtual {v3, p2}, Lio/apptik/widget/MultiSlider;->setOnThumbValueChangeListener(Lio/apptik/widget/MultiSlider$OnThumbValueChangeListener;)V

    return-object p1
.end method

.method public onDestroyView()V
    .locals 2

    .line 71
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogShareRange;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogShareRange;->getRetainInstance()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 72
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogShareRange;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setDismissMessage(Landroid/os/Message;)V

    .line 74
    :cond_0
    invoke-super {p0}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->onDestroyView()V

    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 79
    invoke-super {p0, p1}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 25
    invoke-super {p0}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->onResume()V

    return-void
.end method
