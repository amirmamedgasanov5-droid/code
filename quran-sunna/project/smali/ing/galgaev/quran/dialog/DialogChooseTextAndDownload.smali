.class public Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;
.super Landroidx/fragment/app/Fragment;
.source "DialogChooseTextAndDownload.java"

# interfaces
.implements Ling/galgaev/quran/intrface/DownloadTextInterface;


# instance fields
.field adapter:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;

.field private findInTextSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private otKogoPrishol:Ljava/lang/String;

.field private sp_Menu:Landroid/content/SharedPreferences;

.field private vaiQURANdir:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method private makeList()Ljava/util/ArrayList;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/SelectableQTEXT_Obj;",
            ">;"
        }
    .end annotation

    .line 112
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 114
    :goto_0
    sget-object v3, Ling/galgaev/quran/dialog/DialogMushaf;->VALUES_FIND_IN:[Ljava/lang/String;

    array-length v3, v3

    if-ge v1, v3, :cond_1

    .line 116
    sget-object v3, Ling/galgaev/quran/dialog/DialogMushaf;->VALUES_FIND_IN:[Ljava/lang/String;

    aget-object v3, v3, v1

    .line 118
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    invoke-static {v4, v3}, Ling/galgaev/quran/dialog/DialogMushaf;->isExistDB(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    .line 120
    new-instance v5, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;

    iget-object v6, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->findInTextSet:Ljava/util/Set;

    invoke-interface {v6, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    invoke-direct {v5, v1, v3, v4, v6}, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;-><init>(ILjava/lang/String;ZZ)V

    if-eqz v4, :cond_0

    .line 123
    invoke-virtual {v0, v2, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 126
    :cond_0
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private showToast(Ljava/lang/String;)V
    .locals 4

    .line 220
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/16 v2, 0x50

    const/16 v3, 0x64

    invoke-direct {v0, v1, p1, v2, v3}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void
.end method


# virtual methods
.method public deleteDB(Ljava/lang/String;)V
    .locals 3

    .line 200
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "dbx/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 201
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 202
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 203
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->adapter:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;

    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->makeList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->setNewData(Ljava/util/ArrayList;)V

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0422\u0435\u043a\u0441\u0442 \u0423\u0434\u0430\u043b\u0451\u043d <br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1, p1}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->getTitleByKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->showToast(Ljava/lang/String;)V

    .line 207
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->sp_Menu:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v2, "Choose_Perevod"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 208
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_0

    .line 211
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->sp_Menu:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v2, "Choose_Tafsir"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 212
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 213
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogMushaf;->setRuFontPerevod(Landroid/content/SharedPreferences$Editor;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public dowloadTextBegin(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 166
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    .line 167
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 168
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 170
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 172
    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogMushaf;->isZipFile(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v1, ".zip"

    goto :goto_0

    :cond_0
    const-string v1, ""

    .line 176
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041f\u0440\u043e\u0431\u0443\u044e \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-static {v3, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->dbPathMaker(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "myLogs"

    invoke-static {v3, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "http://s757007813.onlinehome.us/txt/dbx/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 179
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v5

    invoke-static {v5, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->dbPathMaker(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 180
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "text_pref_key "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "file_Name "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "db_URL "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "localPath "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isZip "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 p1, 0x1

    aput-object p2, v3, p1

    const/4 p1, 0x2

    aput-object v2, v3, p1

    const/4 p1, 0x3

    aput-object v1, v3, p1

    .line 187
    invoke-static {v0, v3}, Ling/galgaev/quran/dialog/DialogDowloadProgress;->newInstance(Z[Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogDowloadProgress;

    move-result-object p1

    const/16 p2, 0x2711

    .line 188
    invoke-virtual {p1, p0, p2}, Landroidx/fragment/app/DialogFragment;->setTargetFragment(Landroidx/fragment/app/Fragment;I)V

    .line 189
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    const-string v0, "DialogDowloadProgress"

    invoke-virtual {p1, p2, v0}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    goto :goto_1

    .line 193
    :cond_1
    new-instance p1, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const/16 v0, 0x50

    const/16 v1, 0x64

    const-string v2, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0418\u043d\u0442\u0435\u0440\u043d\u0435\u0442"

    invoke-direct {p1, p2, v2, v0, v1}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    :goto_1
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 6

    const/16 v0, 0x2711

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    const-string p1, "text_type"

    .line 147
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    const-string p1, "text_version"

    .line 148
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 150
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->adapter:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;

    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->makeList()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p1, p2}, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->setNewData(Ljava/util/ArrayList;)V

    goto :goto_0

    :cond_1
    if-nez p2, :cond_2

    .line 157
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const p1, 0x7f100178

    invoke-virtual {p0, p1}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x50

    const/16 v4, 0x64

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    .line 48
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    invoke-static {p3}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p3

    iput-object p3, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->sp_Menu:Landroid/content/SharedPreferences;

    .line 50
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->getArguments()Landroid/os/Bundle;

    move-result-object p3

    if-eqz p3, :cond_0

    const-string v0, "otKogoPrishel"

    .line 53
    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->otKogoPrishol:Ljava/lang/String;

    .line 56
    iget-object p3, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->otKogoPrishol:Ljava/lang/String;

    const-string v0, "QSearchAll_model"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 57
    iget-object p3, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->sp_Menu:Landroid/content/SharedPreferences;

    new-instance v0, Ljava/util/HashSet;

    sget-object v1, Ling/galgaev/quran/find/QSearchAll;->SET_DEF_VALUES:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    const-string v1, "lahal_ukaz"

    invoke-interface {p3, v1, v0}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p3

    iput-object p3, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->findInTextSet:Ljava/util/Set;

    :cond_0
    const p3, 0x7f0c0036

    const/4 v0, 0x0

    .line 96
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 98
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-static {p2}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->vaiQURANdir:Ljava/lang/String;

    .line 99
    new-instance p2, Ljava/io/File;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "dbx/"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 100
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p3

    if-nez p3, :cond_1

    .line 101
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 104
    :cond_1
    new-instance p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 105
    new-instance p2, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->makeList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-direct {p2, p3, p0, v0}, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;-><init>(Landroid/content/Context;Ling/galgaev/quran/intrface/DownloadTextInterface;Ljava/util/ArrayList;)V

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->adapter:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;

    .line 106
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->adapter:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-object p1
.end method
