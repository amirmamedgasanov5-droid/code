.class public Ling/galgaev/quran/menu/MenuF_About;
.super Landroid/preference/PreferenceFragment;
.source "MenuF_About.java"


# instance fields
.field TAG:Ljava/lang/String;

.field private chetNazhatii:I

.field private handlerStarted:Z

.field listok:Landroid/preference/ListPreference;

.field mailText:Ljava/lang/String;

.field temaMail:Ljava/lang/String;

.field version:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Landroid/preference/PreferenceFragment;-><init>()V

    const-string v0, "myLogs"

    .line 24
    iput-object v0, p0, Ling/galgaev/quran/menu/MenuF_About;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 27
    iput-boolean v0, p0, Ling/galgaev/quran/menu/MenuF_About;->handlerStarted:Z

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/menu/MenuF_About;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ling/galgaev/quran/menu/MenuF_About;->createListPreferenceDialog()V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/menu/MenuF_About;)I
    .locals 0

    .line 21
    iget p0, p0, Ling/galgaev/quran/menu/MenuF_About;->chetNazhatii:I

    return p0
.end method

.method static synthetic access$102(Ling/galgaev/quran/menu/MenuF_About;I)I
    .locals 0

    .line 21
    iput p1, p0, Ling/galgaev/quran/menu/MenuF_About;->chetNazhatii:I

    return p1
.end method

.method static synthetic access$108(Ling/galgaev/quran/menu/MenuF_About;)I
    .locals 2

    .line 21
    iget v0, p0, Ling/galgaev/quran/menu/MenuF_About;->chetNazhatii:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ling/galgaev/quran/menu/MenuF_About;->chetNazhatii:I

    return v0
.end method

.method static synthetic access$200(Ling/galgaev/quran/menu/MenuF_About;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ling/galgaev/quran/menu/MenuF_About;->showHidenPrefFrag()V

    return-void
.end method

.method static synthetic access$300(Ling/galgaev/quran/menu/MenuF_About;)Z
    .locals 0

    .line 21
    iget-boolean p0, p0, Ling/galgaev/quran/menu/MenuF_About;->handlerStarted:Z

    return p0
.end method

.method static synthetic access$302(Ling/galgaev/quran/menu/MenuF_About;Z)Z
    .locals 0

    .line 21
    iput-boolean p1, p0, Ling/galgaev/quran/menu/MenuF_About;->handlerStarted:Z

    return p1
.end method

.method private createListPreferenceDialog()V
    .locals 4

    .line 99
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_About;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0338a1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 101
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_About;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0338a2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 104
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_About;->getActivity()Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u0422\u0435\u043c\u0430 \u043f\u0438\u0441\u044c\u043c\u0430"

    .line 105
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 107
    new-instance v3, Ling/galgaev/quran/menu/MenuF_About$3;

    invoke-direct {v3, p0, v0, v1}, Ling/galgaev/quran/menu/MenuF_About$3;-><init>(Ling/galgaev/quran/menu/MenuF_About;[Ljava/lang/String;[Ljava/lang/String;)V

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 120
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 121
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showHidenPrefFrag()V
    .locals 3

    .line 155
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_About;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/menu/MenuMAIN;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 156
    const-class v1, Ling/galgaev/quran/menu/MenuF_Hidden;

    .line 157
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, ":android:show_fragment"

    .line 156
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, ":android:no_headers"

    const/4 v2, 0x1

    .line 158
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 159
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_About;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 31
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f130007

    .line 32
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_About;->addPreferencesFromResource(I)V

    .line 36
    :try_start_0
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_About;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_About;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_About;->version:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "\u0412\u0435\u0440\u0441\u0438\u044f \u043d\u0435 \u0438\u0437\u0432\u0435\u0441\u0442\u043d\u0430"

    .line 38
    iput-object v0, p0, Ling/galgaev/quran/menu/MenuF_About;->version:Ljava/lang/String;

    .line 39
    invoke-virtual {p1}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    :goto_0
    const-string p1, "mail_to_me_buttom"

    .line 42
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_About;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    const-string v0, "pref_version_buttom"

    .line 44
    invoke-virtual {p0, v0}, Ling/galgaev/quran/menu/MenuF_About;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 46
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0412\u0435\u0440\u0441\u0438\u044f "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/menu/MenuF_About;->version:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    .line 49
    new-instance v1, Ling/galgaev/quran/menu/MenuF_About$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/menu/MenuF_About$1;-><init>(Ling/galgaev/quran/menu/MenuF_About;)V

    invoke-virtual {p1, v1}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 60
    new-instance p1, Ling/galgaev/quran/menu/MenuF_About$2;

    invoke-direct {p1, p0}, Ling/galgaev/quran/menu/MenuF_About$2;-><init>(Ling/galgaev/quran/menu/MenuF_About;)V

    invoke-virtual {v0, p1}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    return-void
.end method

.method public toMailMe()V
    .locals 6

    .line 134
    new-instance v0, Landroid/content/Intent;

    const-string v1, "al.vainah@gmail.com"

    const-string v2, "mailto"

    const/4 v3, 0x0

    invoke-static {v2, v1, v3}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.intent.action.SENDTO"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 136
    iget-object v1, p0, Ling/galgaev/quran/menu/MenuF_About;->temaMail:Ljava/lang/String;

    const-string v2, "android.intent.extra.SUBJECT"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 140
    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 141
    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 143
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "<p><b>\u041a\u043e\u0440\u0430\u043d - \u0422\u0430\u0444\u0441\u0438\u0440 \u0432\u0435\u0440\u0441\u0438\u044f  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Ling/galgaev/quran/menu/MenuF_About;->version:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "</b></p>"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 145
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "</p>"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 146
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/menu/MenuF_About;->mailText:Ljava/lang/String;

    .line 149
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 144
    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    const-string v2, "android.intent.extra.TEXT"

    .line 143
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/Intent;

    const-string v1, "Send email..."

    .line 150
    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Ling/galgaev/quran/menu/MenuF_About;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
