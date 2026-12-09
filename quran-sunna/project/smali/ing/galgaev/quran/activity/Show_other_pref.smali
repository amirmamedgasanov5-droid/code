.class public Ling/galgaev/quran/activity/Show_other_pref;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Show_other_pref.java"


# static fields
.field public static final PREF_SHOW_OTHER:Ljava/lang/String; = "shower_pref"

.field public static final imenaSHORT:[Ljava/lang/String;


# instance fields
.field private arabInCentre:I

.field bottomClickListener:Landroid/view/View$OnClickListener;

.field dlgMushaf:Landroidx/appcompat/app/AppCompatDialogFragment;

.field private fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

.field private isClickWord:Z

.field private isPrefChanges:Z

.field private isQFormat:Z

.field private isShareWhatSee:Z

.field linLayBt:Landroid/widget/LinearLayout;

.field private prishol_Ot:Ljava/lang/String;

.field sPref:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u0410\u0440\u0430\u0431."

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\u0421\u043c\u044b\u0441\u043b"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "\u0422\u0430\u0444\u0441\u0438\u0440"

    aput-object v2, v0, v1

    .line 27
    sput-object v0, Ling/galgaev/quran/activity/Show_other_pref;->imenaSHORT:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const-string v0, "pref_Quran_Zubri"

    .line 34
    iput-object v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->prishol_Ot:Ljava/lang/String;

    .line 88
    new-instance v0, Ling/galgaev/quran/activity/Show_other_pref$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Show_other_pref$1;-><init>(Ling/galgaev/quran/activity/Show_other_pref;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->bottomClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method static synthetic access$002(Ling/galgaev/quran/activity/Show_other_pref;Z)Z
    .locals 0

    .line 25
    iput-boolean p1, p0, Ling/galgaev/quran/activity/Show_other_pref;->isPrefChanges:Z

    return p1
.end method

.method static synthetic access$100(Ling/galgaev/quran/activity/Show_other_pref;)Ling/galgaev/quran/common/ThemeFontsConfig;
    .locals 0

    .line 25
    iget-object p0, p0, Ling/galgaev/quran/activity/Show_other_pref;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    return-object p0
.end method


# virtual methods
.method public onBackPressed()V
    .locals 0

    .line 175
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 47
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 49
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Show_other_pref;->requestWindowFeature(I)Z

    const p1, 0x7f0c00f3

    .line 51
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Show_other_pref;->setContentView(I)V

    const-string p1, "shower_pref"

    const/4 v0, 0x0

    .line 53
    invoke-virtual {p0, p1, v0}, Ling/galgaev/quran/activity/Show_other_pref;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->sPref:Landroid/content/SharedPreferences;

    .line 55
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Show_other_pref;->sPrefLoad()V

    .line 57
    new-instance v0, Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-direct {v0, p0, p1}, Ling/galgaev/quran/common/ThemeFontsConfig;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    const p1, 0x7f090199

    .line 59
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Show_other_pref;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref;->linLayBt:Landroid/widget/LinearLayout;

    const p1, 0x7f090059

    .line 61
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Show_other_pref;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 62
    iget-object v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->bottomClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v0, 0x8

    .line 63
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    const p1, 0x7f09005d

    .line 65
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Show_other_pref;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 66
    iget-object v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->bottomClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09005c

    .line 67
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Show_other_pref;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 68
    iget-object v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->bottomClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090060

    .line 69
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Show_other_pref;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 70
    iget-object v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->bottomClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090057

    .line 71
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Show_other_pref;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 72
    iget-object v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->bottomClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09005f

    .line 73
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Show_other_pref;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 74
    iget-object v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->bottomClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090063

    .line 75
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Show_other_pref;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 76
    iget-object v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->bottomClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    new-instance p1, Ling/galgaev/quran/dialog/DialogMushaf;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogMushaf;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref;->dlgMushaf:Landroidx/appcompat/app/AppCompatDialogFragment;

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Show_other_pref onDestroy"

    .line 198
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Show_other_pref: onPause()"

    .line 186
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    return-void
.end method

.method protected onRestart()V
    .locals 2

    .line 162
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onRestart()V

    const-string v0, "myLogs"

    const-string v1, "Show_other_pref: onRestart()"

    .line 163
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 180
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    const-string v0, "myLogs"

    const-string v1, "Show_other_pref onResume()"

    .line 181
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 156
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string p1, "myLogs"

    const-string v0, "Show_other_pref onSaveInstanceState"

    .line 157
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 169
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    const-string v0, "myLogs"

    const-string v1, "Show_other_pref: onStart()"

    .line 170
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onStop()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Show_other_pref onSTOP"

    .line 192
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    return-void
.end method

.method refreshShowOther(Z)V
    .locals 3

    if-eqz p1, :cond_0

    .line 206
    iget-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "some_changes"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/2addr v0, v1

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method public sPrefLoad()V
    .locals 3

    .line 82
    iget-object v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "showOtherShareDefualt"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->isShareWhatSee:Z

    .line 83
    iget-object v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "ArabReshapeChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->isQFormat:Z

    .line 84
    iget-object v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "ArabCentre"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->arabInCentre:I

    .line 85
    iget-object v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "Clickable_Word"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/Show_other_pref;->isClickWord:Z

    return-void
.end method

.method public showDialogMushaf(Ljava/lang/String;)V
    .locals 3

    .line 145
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "otKogoPrishel"

    const-string v2, "shower_pref"

    .line 146
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "whatext"

    .line 147
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    iget-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref;->dlgMushaf:Landroidx/appcompat/app/AppCompatDialogFragment;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatDialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 150
    iget-object p1, p0, Ling/galgaev/quran/activity/Show_other_pref;->dlgMushaf:Landroidx/appcompat/app/AppCompatDialogFragment;

    invoke-virtual {p0}, Ling/galgaev/quran/activity/Show_other_pref;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    const-string v1, "dlgMushaf"

    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AppCompatDialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method
