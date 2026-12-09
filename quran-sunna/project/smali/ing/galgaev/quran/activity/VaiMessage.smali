.class public Ling/galgaev/quran/activity/VaiMessage;
.super Landroidx/fragment/app/FragmentActivity;
.source "VaiMessage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/activity/VaiMessage$TextReadTask;
    }
.end annotation


# static fields
.field private static final AVALABLE_TAFSIR:Ljava/lang/String; = "<br/>\u0414\u043b\u044f \u0430\u0443\u0434\u0438\u043e \u0442\u0430\u0444\u0441\u0438\u0440\u0430 2014\u0433. \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b \u0421\u0443\u0440\u044b:<br/>1 - <b>5</b>, 12, <b>15</b> - 114"

.field static final MESSAGE:Ljava/lang/String; = "pref_Message"

.field private static final SWITCH_TAFSIR:Ljava/lang/String; = "\u041f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0430\u044e \u0430\u0443\u0434\u0438\u043e \u0442\u0430\u0444\u0441\u0438\u0440 \u043d\u0430 2010\u0433.<br/>\u0414\u043b\u044f \u0432\u0435\u0440\u0441\u0438\u0438 2014\u0433. \u0421\u0443\u0440\u044b:<br/>1 - <b>5</b>, 12, <b>15</b> - 114"

.field static final THIS_CHTEC:Ljava/lang/String; = "<br/><br/>\u0414\u043b\u044f \u0434\u0430\u043d\u043d\u043e\u0433\u043e \u0446\u0442\u0435\u0446\u0430 \u0421\u0443\u0440\u044b:<br/><br/>"


# instance fields
.field private final NICE_READ_WARNING:Ljava/lang/String;

.field hightHorizont:F

.field hightVertical:F

.field poslanie:Landroid/widget/TextView;

.field sPref:Landroid/content/SharedPreferences;

.field widthHorizont:F

.field widthVertical:F


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 37
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    const-string v0, "\u041a\u0440\u0430\u0441\u0438\u0432\u043e\u0435 \u0447\u0442\u0435\u043d\u0438\u0435 \u0447\u0430\u0441\u0442\u043e \u043d\u0435 \u0441\u043e\u043e\u0442\u0432\u0435\u0441\u0442\u0432\u0443\u0435\u0442 \u043f\u0440\u0430\u0432\u0438\u043b\u0430\u043c \u0442\u0430\u0434\u0436\u0432\u0438\u0434\u0430, \u043d\u0435 \u0437\u0430\u0443\u0447\u0438\u0432\u0430\u0439\u0442\u0435 \u041a\u043e\u0440\u0430\u043d \u0437\u0430 \u0442\u0430\u043a\u0438\u043c \u0447\u0442\u0435\u043d\u0438\u0435\u043c!!!<br/><br/>\u0412 \u0410\u044f\u0442\u0430\u0445 \u043e\u043f\u0438\u0441\u044b\u0432\u0430\u044e\u0449\u0438\u0445 \u0410\u0434 \u0438\u043b\u0438 \u0420\u0430\u0439 \u0432\u0438\u0434\u0435\u043e\u0440\u044f\u0434 \u041e\u0442\u043a\u043b\u044e\u0447\u0435\u043d, \u0434\u0430\u0431\u044b \u043d\u0435 \u0432\u044b\u0437\u044b\u0432\u0430\u0442\u044c \u043b\u043e\u0436\u043d\u044b\u0435 \u0430\u0441\u0441\u043e\u0446\u0438\u0430\u0446\u0438\u0438.<br/><br/>\u0420\u0430\u0439 \u043b\u0443\u0447\u0448\u0435, \u0447\u0435\u043c \u043c\u043e\u0436\u043d\u043e \u043f\u0440\u0435\u0434\u0441\u0442\u0430\u0432\u0438\u0442\u044c, \u0430 \u0410\u0434 \u0441\u0442\u0440\u0430\u0448\u043d\u0435\u0435!<br/><br/>\u0415\u0441\u043b\u0438 \u0432\u044b \u0441\u0432\u044f\u0437\u044b\u0432\u0430\u0435\u0442\u0435 \u041a\u043e\u0440\u0430\u043d \u0441 \u043e\u0431\u0440\u0430\u0437\u0430\u043c\u0438 \u0432\u0438\u0434\u0435\u043e\u0440\u044f\u0434\u0430, \u043d\u0435 \u0432\u043a\u043b\u044e\u0447\u0430\u0439\u0442\u0435 \u0432\u0438\u0434\u0435\u043e\u0440\u044f\u0434."

    .line 188
    iput-object v0, p0, Ling/galgaev/quran/activity/VaiMessage;->NICE_READ_WARNING:Ljava/lang/String;

    const v0, 0x3f4ccccd    # 0.8f

    .line 192
    iput v0, p0, Ling/galgaev/quran/activity/VaiMessage;->hightHorizont:F

    const/high16 v1, 0x3f000000    # 0.5f

    iput v1, p0, Ling/galgaev/quran/activity/VaiMessage;->widthHorizont:F

    iput v1, p0, Ling/galgaev/quran/activity/VaiMessage;->hightVertical:F

    iput v0, p0, Ling/galgaev/quran/activity/VaiMessage;->widthVertical:F

    return-void
.end method

.method private activityWindowParams()V
    .locals 4

    .line 197
    invoke-virtual {p0}, Ling/galgaev/quran/activity/VaiMessage;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 198
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 199
    invoke-virtual {v0, v1}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 200
    iget v0, v1, Landroid/graphics/Point;->x:I

    .line 201
    iget v1, v1, Landroid/graphics/Point;->y:I

    const/16 v2, 0x8

    .line 203
    invoke-virtual {p0, v2}, Ling/galgaev/quran/activity/VaiMessage;->requestWindowFeature(I)Z

    .line 204
    invoke-virtual {p0}, Ling/galgaev/quran/activity/VaiMessage;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v2, v3, v3}, Landroid/view/Window;->setFlags(II)V

    .line 206
    invoke-virtual {p0}, Ling/galgaev/quran/activity/VaiMessage;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 208
    invoke-virtual {p0}, Ling/galgaev/quran/activity/VaiMessage;->isLandScape()Z

    move-result v3

    if-eqz v3, :cond_0

    int-to-float v1, v1

    .line 210
    iget v3, p0, Ling/galgaev/quran/activity/VaiMessage;->hightHorizont:F

    mul-float v1, v1, v3

    float-to-int v1, v1

    int-to-float v0, v0

    .line 211
    iget v3, p0, Ling/galgaev/quran/activity/VaiMessage;->widthHorizont:F

    goto :goto_0

    :cond_0
    int-to-float v1, v1

    .line 213
    iget v3, p0, Ling/galgaev/quran/activity/VaiMessage;->hightVertical:F

    mul-float v1, v1, v3

    float-to-int v1, v1

    int-to-float v0, v0

    .line 214
    iget v3, p0, Ling/galgaev/quran/activity/VaiMessage;->widthVertical:F

    :goto_0
    mul-float v0, v0, v3

    float-to-int v0, v0

    .line 217
    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 218
    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 220
    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->alpha:F

    const v0, 0x3ecccccd    # 0.4f

    .line 222
    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 224
    invoke-virtual {p0}, Ling/galgaev/quran/activity/VaiMessage;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    const/4 v0, 0x1

    .line 227
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/VaiMessage;->setFinishOnTouchOutside(Z)V

    return-void
.end method

.method private getHelloMsg()Ljava/lang/String;
    .locals 1

    const-string v0, "<br/> \u0627\u064e\u0644\u0633\u064e\u0651\u0644\u064e\u0627\u0645\u064f \u0639\u064e\u0644\u064e\u064a\u0652\u0643\u064f\u0645\u0652 \u0648\u064e\u0631\u064e\u062d\u0652\u0645\u064e\u0629\u064f \u0627\u0644\u0644\u0647\u0650 \u0648\u064e\u0628\u064e\u0631\u064e\u0643\u064e\u0627\u062a\u064f\u0647\u064f<br/><br/>\u041f\u043e \u0432\u043e\u043b\u0435 \u0410\u043b\u043b\u0430\u0445\u0430:<br/><br/><br/><a href=\"https://youtu.be/RJDaz5tyVCc\">\u0427\u0442\u043e \u043d\u043e\u0432\u043e\u0433\u043e?! \u0416\u043c\u0438\u0442\u0435 \u0441\u044e\u0434\u0430!</a>.<br/><br/><br/>\u0414\u043b\u044f \u0430\u0443\u0434\u0438\u043e \u0442\u0430\u0444\u0441\u0438\u0440\u0430 2014\u0433. \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b \u0421\u0443\u0440\u044b:<br/>1 - <b>5</b>, 12, <b>15</b> - 114"

    return-object v0
.end method

.method public static getMsgChtecNotReady(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "myLogs ---------------------"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ru_tafsir_new_ver"

    .line 98
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "\u041f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0430\u044e \u0430\u0443\u0434\u0438\u043e \u0442\u0430\u0444\u0441\u0438\u0440 \u043d\u0430 2010\u0433.<br/>\u0414\u043b\u044f \u0432\u0435\u0440\u0441\u0438\u0438 2014\u0433. \u0421\u0443\u0440\u044b:<br/>1 - <b>5</b>, 12, <b>15</b> - 114"

    goto :goto_0

    .line 101
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0334ac

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 102
    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 104
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f0334aa

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    .line 108
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "<br/><br/>\u0414\u043b\u044f \u0434\u0430\u043d\u043d\u043e\u0433\u043e \u0446\u0442\u0435\u0446\u0430 \u0421\u0443\u0440\u044b:<br/><br/>"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p0, p0, v0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 110
    invoke-virtual {p0}, Ljava/lang/ArrayIndexOutOfBoundsException;->printStackTrace()V

    .line 111
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u0424\u0430\u0439\u043b \u043f\u043e\u0442\u0435\u0440\u044f\u043d!<br/>"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public isLandScape()Z
    .locals 3

    const-string v0, "window"

    .line 234
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/VaiMessage;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    return v1
.end method

.method public onBackPressed()V
    .locals 0

    .line 278
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 48
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 50
    invoke-direct {p0}, Ling/galgaev/quran/activity/VaiMessage;->activityWindowParams()V

    const p1, 0x7f0c0093

    .line 51
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/VaiMessage;->setContentView(I)V

    .line 53
    invoke-virtual {p0}, Ling/galgaev/quran/activity/VaiMessage;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "reciter_inx_not_exist"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 54
    invoke-virtual {p0}, Ling/galgaev/quran/activity/VaiMessage;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "nice_read_target"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    const-string v2, "pref_Message"

    .line 58
    invoke-virtual {p0, v2, v1}, Ling/galgaev/quran/activity/VaiMessage;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/VaiMessage;->sPref:Landroid/content/SharedPreferences;

    const v1, 0x7f090355

    .line 59
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/VaiMessage;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Ling/galgaev/quran/activity/VaiMessage;->poslanie:Landroid/widget/TextView;

    .line 60
    invoke-virtual {p0}, Ling/galgaev/quran/activity/VaiMessage;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_15:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v1

    .line 61
    iget-object v2, p0, Ling/galgaev/quran/activity/VaiMessage;->poslanie:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 62
    iget-object v1, p0, Ling/galgaev/quran/activity/VaiMessage;->poslanie:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    if-eqz v0, :cond_0

    const-string p1, "\u041a\u0440\u0430\u0441\u0438\u0432\u043e\u0435 \u0447\u0442\u0435\u043d\u0438\u0435 \u0447\u0430\u0441\u0442\u043e \u043d\u0435 \u0441\u043e\u043e\u0442\u0432\u0435\u0441\u0442\u0432\u0443\u0435\u0442 \u043f\u0440\u0430\u0432\u0438\u043b\u0430\u043c \u0442\u0430\u0434\u0436\u0432\u0438\u0434\u0430, \u043d\u0435 \u0437\u0430\u0443\u0447\u0438\u0432\u0430\u0439\u0442\u0435 \u041a\u043e\u0440\u0430\u043d \u0437\u0430 \u0442\u0430\u043a\u0438\u043c \u0447\u0442\u0435\u043d\u0438\u0435\u043c!!!<br/><br/>\u0412 \u0410\u044f\u0442\u0430\u0445 \u043e\u043f\u0438\u0441\u044b\u0432\u0430\u044e\u0449\u0438\u0445 \u0410\u0434 \u0438\u043b\u0438 \u0420\u0430\u0439 \u0432\u0438\u0434\u0435\u043e\u0440\u044f\u0434 \u041e\u0442\u043a\u043b\u044e\u0447\u0435\u043d, \u0434\u0430\u0431\u044b \u043d\u0435 \u0432\u044b\u0437\u044b\u0432\u0430\u0442\u044c \u043b\u043e\u0436\u043d\u044b\u0435 \u0430\u0441\u0441\u043e\u0446\u0438\u0430\u0446\u0438\u0438.<br/><br/>\u0420\u0430\u0439 \u043b\u0443\u0447\u0448\u0435, \u0447\u0435\u043c \u043c\u043e\u0436\u043d\u043e \u043f\u0440\u0435\u0434\u0441\u0442\u0430\u0432\u0438\u0442\u044c, \u0430 \u0410\u0434 \u0441\u0442\u0440\u0430\u0448\u043d\u0435\u0435!<br/><br/>\u0415\u0441\u043b\u0438 \u0432\u044b \u0441\u0432\u044f\u0437\u044b\u0432\u0430\u0435\u0442\u0435 \u041a\u043e\u0440\u0430\u043d \u0441 \u043e\u0431\u0440\u0430\u0437\u0430\u043c\u0438 \u0432\u0438\u0434\u0435\u043e\u0440\u044f\u0434\u0430, \u043d\u0435 \u0432\u043a\u043b\u044e\u0447\u0430\u0439\u0442\u0435 \u0432\u0438\u0434\u0435\u043e\u0440\u044f\u0434."

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    const-string v0, "\u0421\u043c\u0435\u043d\u0438\u0442\u0435 \u0427\u0442\u0435\u0446\u0430."

    .line 78
    invoke-static {p0, p1, v0}, Ling/galgaev/quran/activity/VaiMessage;->getMsgChtecNotReady(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 80
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/activity/VaiMessage;->getHelloMsg()Ljava/lang/String;

    move-result-object p1

    .line 83
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/activity/VaiMessage;->poslanie:Landroid/widget/TextView;

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 253
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 0

    .line 258
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 263
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    return-void
.end method

.method protected onStart()V
    .locals 0

    .line 268
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    .line 273
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onStop()V

    return-void
.end method
