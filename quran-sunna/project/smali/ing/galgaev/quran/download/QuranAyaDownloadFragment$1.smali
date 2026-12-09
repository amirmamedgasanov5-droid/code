.class Ling/galgaev/quran/download/QuranAyaDownloadFragment$1;
.super Landroid/content/BroadcastReceiver;
.source "QuranAyaDownloadFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/download/QuranAyaDownloadFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/download/QuranAyaDownloadFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/download/QuranAyaDownloadFragment;)V
    .locals 0

    .line 71
    iput-object p1, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private prefEdit(Landroid/content/SharedPreferences;)V
    .locals 2

    .line 134
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "PNGVisibilityChb"

    const/4 v1, 0x1

    .line 135
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 136
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6

    const/4 p1, 0x0

    const-string v0, "task"

    .line 74
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "status"

    .line 75
    invoke-virtual {p2, v1, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/16 v4, 0x14d

    if-ne v1, v4, :cond_2

    if-eq v0, v3, :cond_1

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 88
    :cond_0
    iget-object v4, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    iget-object v4, v4, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->tvStatus:Landroid/widget/TextView;

    const-string v5, "\u0420\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u043a\u0430 \u0410\u0440\u0445\u0438\u0432\u0430"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 83
    :cond_1
    iget-object v4, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    iget-object v4, v4, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->tvStatus:Landroid/widget/TextView;

    const-string v5, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0413\u0440\u0430\u0444\u0438\u0447\u0435\u0441\u043a\u0438\u0445 \u0444\u0430\u0439\u043b\u043e\u0432"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    iget-object v4, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    iget-object v4, v4, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    invoke-virtual {v4, p1}, Landroid/widget/Button;->setEnabled(Z)V

    :cond_2
    :goto_0
    const/16 v4, 0x1bc

    if-ne v1, v4, :cond_5

    const-string v4, "result"

    .line 97
    invoke-virtual {p2, v4, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    if-eq v0, v3, :cond_4

    if-eq v0, v2, :cond_3

    goto :goto_1

    :cond_3
    const-string v5, "zipSize"

    .line 103
    invoke-virtual {p2, v5, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    .line 104
    iget-object v5, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    iget-object v5, v5, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->progBarUnzip:Landroid/widget/ProgressBar;

    invoke-virtual {v5, p2}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 105
    iget-object p2, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    iget-object p2, p2, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->progBarUnzip:Landroid/widget/ProgressBar;

    invoke-virtual {p2, v4}, Landroid/widget/ProgressBar;->setProgress(I)V

    goto :goto_1

    .line 100
    :cond_4
    iget-object p2, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    iget-object p2, p2, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->progBarDownload:Landroid/widget/ProgressBar;

    invoke-virtual {p2, v4}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_5
    :goto_1
    const/16 p2, 0x22b

    if-ne v1, p2, :cond_8

    if-eq v0, v3, :cond_7

    if-eq v0, v2, :cond_6

    goto :goto_2

    .line 117
    :cond_6
    iget-object p2, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    iget-object p2, p2, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->tvStatus:Landroid/widget/TextView;

    const-string v0, "\u0413\u0440\u0430\u0444\u0438\u0447\u0435\u0441\u043a\u0438\u0435 \u0444\u0430\u0439\u043b\u044b \u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u044b"

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    iget-object p2, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    invoke-virtual {p2}, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const-string v0, "pref_Quran_Zubri"

    .line 120
    invoke-virtual {p2, v0, p1}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 121
    invoke-direct {p0, p1}, Ling/galgaev/quran/download/QuranAyaDownloadFragment$1;->prefEdit(Landroid/content/SharedPreferences;)V

    .line 123
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    .line 124
    invoke-virtual {p1}, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 125
    invoke-direct {p0, p1}, Ling/galgaev/quran/download/QuranAyaDownloadFragment$1;->prefEdit(Landroid/content/SharedPreferences;)V

    goto :goto_2

    .line 114
    :cond_7
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    iget-object p1, p1, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->tvStatus:Landroid/widget/TextView;

    const-string p2, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0413\u0440\u0430\u0444\u0438\u0447\u0435\u0441\u043a\u0438\u0445 \u0444\u0430\u0439\u043b\u043e\u0432 \u041e\u043a\u043e\u043d\u0447\u0435\u043d\u0430"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_8
    :goto_2
    return-void
.end method
