.class public Ling/galgaev/quran/dialog/DialogSendMail;
.super Landroidx/fragment/app/DialogFragment;
.source "DialogSendMail.java"


# static fields
.field public static final MAIL_ADR_KEY:Ljava/lang/String; = "mail_to"

.field public static final MAIL_AYA:Ljava/lang/String; = "send_comment_ayah"

.field public static final MAIL_CTX_KEY:Ljava/lang/String; = "cntxt"

.field public static final MAIL_SURA:Ljava/lang/String; = "send_comment_sura"


# instance fields
.field attention:Ljava/lang/String;

.field aya:I

.field endMail:Ljava/lang/String;

.field headMail:Ljava/lang/String;

.field sura:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    const-string v0, "<b>\u041f\u0440\u0438\u043c\u0438\u0442\u0435 \u043a \u0441\u0432\u0435\u0434\u0435\u043d\u0438\u044e!</b><br/><br/><i>\u0421\u043e\u0441\u0442\u0430\u0432\u043b\u044f\u044f \u043f\u0438\u0441\u044c\u043c\u043e, \u0441\u0442\u0440\u0435\u043c\u0438\u0442\u0435\u0441\u044c \u0431\u044b\u0442\u044c \u043f\u043e\u043b\u0435\u0437\u043d\u044b\u043c\u0438.</i><br/><br/><small>\u041a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0439 \u043d\u0435 \u043f\u043e\u0434\u0440\u0430\u0437\u0443\u043c\u0435\u0432\u0430\u0435\u0442 \u043e\u0442\u0432\u0435\u0442."

    .line 28
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSendMail;->attention:Ljava/lang/String;

    const-string v0, "<br/><small><small><p>\u041e\u043f\u0438\u0448\u0438\u0442\u0435 \u0432\u0430\u0448\u0435 \u0437\u0430\u043c\u0435\u0447\u0430\u043d\u0438\u0435, \u0441 \u0434\u043e\u0432\u043e\u0434\u0430\u043c\u0438.</p></small></small><br/> \u0627\u064e\u0644\u0633\u064e\u0651\u0644\u064e\u0627\u0645\u064f \u0639\u064e\u0644\u064e\u064a\u0652\u0643\u064f\u0645\u0652 \u0648\u064e\u0631\u064e\u062d\u0652\u0645\u064e\u0629\u064f \u0627\u0644\u0644\u0647\u0650 \u0648\u064e\u0628\u064e\u0631\u064e\u0643\u064e\u0627\u062a\u064f\u0647\u064f<br/><br/>\u041c\u043d\u0435 \u043a\u0430\u0436\u0435\u0442\u0441\u044f, \u0442\u0435\u043a\u0441\u0442 \u043a \u0421\u0443\u0440\u0435 "

    .line 66
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSendMail;->headMail:Ljava/lang/String;

    const-string v0, "<br/><font color=\"#b8860b\"><b>\u0432\u0430\u0448 \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0439</b></font>"

    .line 69
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSendMail;->endMail:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/dialog/DialogSendMail;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/dialog/DialogSendMail;->sendMail(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private bodyMail(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSendMail;->headMail:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSendMail;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    invoke-virtual {p1}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Arabic()[Ljava/lang/String;

    move-result-object p1

    iget v1, p0, Ling/galgaev/quran/dialog/DialogSendMail;->sura:I

    add-int/lit8 v1, v1, -0x1

    aget-object p1, p1, v1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Ling/galgaev/quran/dialog/DialogSendMail;->sura:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u0430\u044f\u0442 "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Ling/galgaev/quran/dialog/DialogSendMail;->aya:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSendMail;->endMail:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private sendMail(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 58
    new-instance v0, Landroid/content/Intent;

    const-string v1, "mailto"

    const/4 v2, 0x0

    invoke-static {v1, p1, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v1, "android.intent.action.SENDTO"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string p1, "android.intent.extra.SUBJECT"

    const-string v1, "mobileApp. Quran & Sunna - useRemark"

    .line 59
    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 60
    invoke-direct {p0, p2}, Ling/galgaev/quran/dialog/DialogSendMail;->bodyMail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    const-string p2, "android.intent.extra.TEXT"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/Intent;

    .line 61
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSendMail;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-string p2, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043f\u043e\u0447\u0442\u043e\u0432\u0443\u044e \u0441\u043b\u0443\u0436\u0431\u0443:"

    invoke-static {v0, p2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/fragment/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V

    .line 63
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSendMail;->dismiss()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 81
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onCancel(Landroid/content/DialogInterface;)V

    .line 82
    sget-object p1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v0, "Dialog 1: onCancel"

    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    .line 31
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSendMail;->getDialog()Landroid/app/Dialog;

    move-result-object p3

    const-string v0, "\u0417\u0430\u043c\u0435\u0447\u0430\u043d\u0438\u0435 \u043a \u043f\u0435\u0440\u0435\u0432\u043e\u0434\u0443"

    invoke-virtual {p3, v0}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    const p3, 0x7f0c005b

    const/4 v0, 0x0

    .line 32
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f09038b

    .line 33
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 35
    iget-object p3, p0, Ling/galgaev/quran/dialog/DialogSendMail;->attention:Ljava/lang/String;

    invoke-static {p3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 37
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSendMail;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const-string p3, "mail_to"

    .line 38
    invoke-virtual {p2, p3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v0, "cntxt"

    .line 39
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "send_comment_sura"

    .line 40
    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/dialog/DialogSendMail;->sura:I

    const-string v1, "send_comment_ayah"

    .line 41
    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/dialog/DialogSendMail;->aya:I

    const p2, 0x7f090079

    .line 44
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    .line 46
    new-instance v1, Ling/galgaev/quran/dialog/DialogSendMail$1;

    invoke-direct {v1, p0, p3, v0}, Ling/galgaev/quran/dialog/DialogSendMail$1;-><init>(Ling/galgaev/quran/dialog/DialogSendMail;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 77
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    return-void
.end method
