.class public Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;
.super Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;
.source "DialogSelectAudioTranslate.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final MSG_NEW_TAFSIR_AUDIO:Ljava/lang/String; = "1 - <b>5</b>, 12, <b>15</b> - 114"

.field private static final PEREVODI_RANDOM_SWITCH:Ljava/lang/String; = "translates_random"

.field private static final PEREVOD_VER_KULIEV_NEW:Ljava/lang/String; = "ru_smisli_new"

.field private static final PEREVOD_VER_KULIEV_OLD:Ljava/lang/String; = "ru_smisli_old"

.field public static final TAFSIR_VER_KULIEV_NEW:Ljava/lang/String; = "ru_tafsir_new"

.field private static final TAFSIR_VER_KULIEV_OLD:Ljava/lang/String; = "ru_tafsir_old"


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field final TITLES_PEREVODI:[Ljava/lang/String;

.field final VALUES_PEREVODI:[Ljava/lang/String;

.field private allTextSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field lvMain:Landroid/widget/ListView;

.field private prishol_Ot_Audio:Ljava/lang/String;

.field titlesLV:[Ljava/lang/String;

.field valuesLV:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 7

    .line 27
    invoke-direct {p0}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;-><init>()V

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "ru_smisli_old"

    aput-object v3, v1, v2

    const/4 v3, 0x1

    const-string v4, "ru_smisli_new"

    aput-object v4, v1, v3

    const/4 v4, 0x2

    const-string v5, "ru_tafsir_old"

    aput-object v5, v1, v4

    const/4 v5, 0x3

    const-string v6, "ru_tafsir_new"

    aput-object v6, v1, v5

    .line 39
    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->VALUES_PEREVODI:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u0421\u043c\u044b\u0441\u043b\u043e\u0432\u043e\u0439 \u043f\u0435\u0440\u0435\u0432\u043e\u0434 (\u041a\u0443\u043b\u0438\u0435\u0432) - 2009 \u0433."

    aput-object v1, v0, v2

    const-string v1, "\u0421\u043c\u044b\u0441\u043b\u043e\u0432\u043e\u0439 \u043f\u0435\u0440\u0435\u0432\u043e\u0434 (\u041a\u0443\u043b\u0438\u0435\u0432) - 2016 \u0433."

    aput-object v1, v0, v3

    const-string v1, " \u0422\u043e\u043b\u043a\u043e\u0432\u0430\u043d\u0438\u0435 \u0430\u0441-\u0421\u0430\u0430\u0434\u0438 \u0430\u0443\u0434\u0438\u043e - 2010 \u0433."

    aput-object v1, v0, v4

    const-string v1, " \u0422\u043e\u043b\u043a\u043e\u0432\u0430\u043d\u0438\u0435 \u0430\u0441-\u0421\u0430\u0430\u0434\u0438 \u0430\u0443\u0434\u0438\u043e - 2014 \u0433."

    aput-object v1, v0, v5

    .line 40
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->TITLES_PEREVODI:[Ljava/lang/String;

    const-string v0, "myLogs"

    .line 46
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public static setAudioTafsir(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 258
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 261
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "SelectedTRANSLATE_Tafsir"

    .line 262
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 263
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static setAudioTranslate(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 242
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 245
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "SelectedTRANSLATE"

    .line 246
    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 247
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p1, "\u0427\u0442\u0435\u0446 \u0441\u043c\u044b\u0441\u043b\u043e\u0432\u043e\u0433\u043e \u043f\u0435\u0440\u0435\u0432\u043e\u0434\u0430 \u0438\u0437\u043c\u0435\u043d\u0435\u043d"

    .line 250
    invoke-static {p0, p1}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private setFistChecked()V
    .locals 5

    .line 126
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->prishol_Ot_Audio:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "ru_old_ver"

    const-string v2, "SelectedTRANSLATE"

    .line 129
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "ru_tafsir_old_ver"

    const-string v4, "SelectedTRANSLATE_Tafsir"

    .line 130
    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 134
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    .line 139
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    .line 144
    :goto_0
    iget-object v3, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v3, v1, v2}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 145
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v1, v0, v2}, Landroid/widget/ListView;->setItemChecked(IZ)V

    return-void
.end method

.method private static showToast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 6

    .line 254
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    const/16 v3, 0x50

    const/16 v4, 0x96

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 190
    invoke-super {p0, p1}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->onCancel(Landroid/content/DialogInterface;)V

    const-string p1, "myLogs"

    const-string v0, "Dialog 1: onCancel"

    .line 191
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 171
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f090058

    if-eq p1, v0, :cond_1

    const v0, 0x7f090065

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 174
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->dismiss()V

    goto :goto_0

    .line 178
    :cond_1
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->dismiss()V

    :goto_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    .line 74
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->getDialog()Landroid/app/Dialog;

    move-result-object p3

    const-string v0, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043c\u0443\u0441\u0445\u0430\u0444"

    invoke-virtual {p3, v0}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    const p3, 0x7f0c004e

    const/4 v0, 0x0

    .line 75
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string p2, "myLogs"

    const-string p3, "\u0421\u041e\u0417\u0414\u0410\u041d\u0418\u0415 \u0424\u0420\u0410\u0413\u041c\u0415\u041d\u0422\u0410  DIALOG MUSHAF"

    .line 77
    invoke-static {p2, p3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const p3, 0x7f090065

    .line 83
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/Button;

    .line 86
    invoke-virtual {p3, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string p3, "audio_pref"

    .line 90
    invoke-virtual {p2, p3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->prishol_Ot_Audio:Ljava/lang/String;

    const p2, 0x7f0901b3

    .line 93
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ListView;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->lvMain:Landroid/widget/ListView;

    .line 95
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->lvMain:Landroid/widget/ListView;

    const/4 p3, 0x2

    invoke-virtual {p2, p3}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 102
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->TITLES_PEREVODI:[Ljava/lang/String;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->titlesLV:[Ljava/lang/String;

    .line 103
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->VALUES_PEREVODI:[Ljava/lang/String;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->valuesLV:[Ljava/lang/String;

    .line 106
    new-instance p2, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->titlesLV:[Ljava/lang/String;

    const v1, 0x1090010

    invoke-direct {p2, p3, v1, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 107
    iget-object p3, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->lvMain:Landroid/widget/ListView;

    invoke-virtual {p3, p2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 111
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->lvMain:Landroid/widget/ListView;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate$1;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate$1;-><init>(Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;)V

    invoke-virtual {p2, p3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 120
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->setFistChecked()V

    return-object p1
.end method

.method public onDestroyView()V
    .locals 2

    .line 58
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->getRetainInstance()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 59
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setDismissMessage(Landroid/os/Message;)V

    .line 61
    :cond_0
    invoke-super {p0}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->onDestroyView()V

    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 185
    invoke-super {p0, p1}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 69
    invoke-super {p0}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->onResume()V

    return-void
.end method

.method public setOneMushaf(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 200
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "ru_smisli_old"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_1

    :sswitch_1
    const-string v0, "ru_smisli_new"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_1

    :sswitch_2
    const-string v0, "ru_tafsir_old"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    goto :goto_1

    :sswitch_3
    const-string v0, "ru_tafsir_new"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x3

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p1, -0x1

    :goto_1
    if-eqz p1, :cond_4

    if-eq p1, v3, :cond_3

    if-eq p1, v2, :cond_2

    if-eq p1, v1, :cond_1

    const/4 p1, 0x0

    goto :goto_2

    .line 227
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->lvMain:Landroid/widget/ListView;

    invoke-virtual {p1, v2, v4}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 230
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->TITLES_PEREVODI:[Ljava/lang/String;

    aget-object p1, p1, v1

    .line 231
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->prishol_Ot_Audio:Ljava/lang/String;

    const-string v2, "ru_tafsir_new_ver"

    invoke-static {v0, v1, v2}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->setAudioTafsir(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 233
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v1, "1 - <b>5</b>, 12, <b>15</b> - 114"

    invoke-static {v0, v1}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2

    .line 219
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->lvMain:Landroid/widget/ListView;

    invoke-virtual {p1, v1, v4}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 222
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->TITLES_PEREVODI:[Ljava/lang/String;

    aget-object p1, p1, v2

    .line 223
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->prishol_Ot_Audio:Ljava/lang/String;

    const-string v2, "ru_tafsir_old_ver"

    invoke-static {v0, v1, v2}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->setAudioTafsir(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 212
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->lvMain:Landroid/widget/ListView;

    invoke-virtual {p1, v4, v4}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 214
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->TITLES_PEREVODI:[Ljava/lang/String;

    aget-object p1, p1, v3

    .line 215
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->prishol_Ot_Audio:Ljava/lang/String;

    const-string v2, "ru_new_ver"

    invoke-static {v0, v1, v2}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->setAudioTranslate(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 204
    :cond_4
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->lvMain:Landroid/widget/ListView;

    invoke-virtual {p1, v3, v4}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 206
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->TITLES_PEREVODI:[Ljava/lang/String;

    aget-object p1, p1, v4

    .line 207
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->prishol_Ot_Audio:Ljava/lang/String;

    const-string v2, "ru_old_ver"

    invoke-static {v0, v1, v2}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->setAudioTranslate(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    return-object p1

    :sswitch_data_0
    .sparse-switch
        -0x449e3680 -> :sswitch_3
        -0x449e31f9 -> :sswitch_2
        -0x96f36a2 -> :sswitch_1
        -0x96f321b -> :sswitch_0
    .end sparse-switch
.end method
