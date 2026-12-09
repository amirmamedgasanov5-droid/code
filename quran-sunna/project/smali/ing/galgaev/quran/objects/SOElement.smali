.class public Ling/galgaev/quran/objects/SOElement;
.super Ljava/lang/Object;
.source "SOElement.java"


# static fields
.field static final MAIL_ACADEMY:Ljava/lang/String; = "hqaweb@gmail.com"

.field static final MAIL_ADEL:Ljava/lang/String; = "abu-adel@mail.ru"

.field static final MAIL_KULIEV:Ljava/lang/String; = "elmir.guliyev@gmail.com"

.field static final MAIL_MY:Ljava/lang/String; = "al.vainah@gmail.com"

.field static final NO_MAIL:Ljava/lang/String; = "NONE"

.field static final POST_PLUS:Ljava/lang/String; = ","

.field static final TITLE_ADEL:Ljava/lang/String; = "<font color=\"#ade6ac\"><small><i>\"\u0410\u0442-\u0442\u0430\u0444\u0441\u0438\u0440 \u0410\u043b\u044c-\u043c\u0443\u044f\u0441\u0441\u0430\u0440\"</i> - \u043f\u0435\u0440\u0435\u0432\u043e\u0434 \u0430\u0431\u0443 \u0410\u0434\u0435\u043b\u044c </i></small></font>"

.field static final TITLE_ASAADI_RU:Ljava/lang/String; = "<font color=\"#7fe67a\"><small><i>\u0422\u0430\u0444\u0441\u0438\u0440 \u0430\u0441-\u0421\u0430\u0430\u0434\u0438</i> - \u043f\u0435\u0440\u0435\u0432\u043e\u0434 \u042d\u043b\u044c\u043c\u0438\u0440 \u041a\u0443\u043b\u0438\u0435\u0432</small></font>"

.field static final TITLE_KASIR_RU:Ljava/lang/String; = "<font color=\"#85b7bc\"><small><i>\"\u0422\u0430\u0444\u0441\u0438\u0440 \u0438\u0431\u043d \u041a\u0430\u0441\u0438\u0440\u0430\"</i> - \u0433\u0440\u0443\u043f\u043f\u0430 \u043f\u0435\u0440\u0435\u0432\u043e\u0434\u0447\u0438\u043a\u043e\u0432"

.field static final TITLE_KULIEV:Ljava/lang/String; = "<font color=\"#add8e6\"><small><i>\"\u0421\u043c\u044b\u0441\u043b\u043e\u0432\u043e\u0439 \u043f\u0435\u0440\u0435\u0432\u043e\u0434\"</i> - \u042d\u043b\u044c\u043c\u0438\u0440 \u041a\u0443\u043b\u0438\u0435\u0432</small></font>"

.field static final TITLE_KULIEV_NEW:Ljava/lang/String; = "<font color=\"#add8e6\"><small><i>\"\u0421\u043c\u044b\u0441\u043b\u043e\u0432\u043e\u0439 \u043f\u0435\u0440\u0435\u0432\u043e\u0434\"</i> - \u041a\u0443\u043b\u0438\u0435\u0432 </font><font color=\"#eee95a\">\u043f\u0440\u0435\u0434.\u0432\u0435\u0440\u0441\u0438\u044f 2017</small></font>"

.field static final TITLE_PEREVODEND:Ljava/lang/String; = "</small></font>"

.field static final TITLE_PEREVODSTART:Ljava/lang/String; = "&nbsp;&nbsp;<font color=\"#ffa200\"><small><i>"

.field static final TITLE_TFSEND:Ljava/lang/String; = "</small></font>"

.field static final TITLE_TFSTART:Ljava/lang/String; = "&nbsp;&nbsp;<font color=\"#7fe67a\"><small><i>"


# instance fields
.field color:I

.field ctx:Landroid/content/Context;

.field interval:F

.field isArabicText:Z

.field private isPerevod:Z

.field private isTafsir:Z

.field isVisible:Z

.field mailTo:Ljava/lang/String;

.field mailWhatText:Ljava/lang/String;

.field shrift:Landroid/graphics/Typeface;

.field size:I

.field text:Ljava/lang/String;

.field textKey:Ljava/lang/String;

.field title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->ctx:Landroid/content/Context;

    .line 40
    iput-object p2, p0, Ling/galgaev/quran/objects/SOElement;->textKey:Ljava/lang/String;

    .line 41
    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogMushaf;->isArabicText(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Ling/galgaev/quran/objects/SOElement;->isArabicText:Z

    .line 42
    invoke-direct {p0, p2}, Ling/galgaev/quran/objects/SOElement;->whoIs(Ljava/lang/String;)V

    return-void
.end method

.method private getColorPerevod(I)Ljava/lang/String;
    .locals 2

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "&nbsp;&nbsp;<font color=\"#7fe67a\"><small><i>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/objects/SOElement;->ctx:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "</small></font>"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getColorTafsit(I)Ljava/lang/String;
    .locals 2

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "&nbsp;&nbsp;<font color=\"#ffa200\"><small><i>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/objects/SOElement;->ctx:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "</small></font>"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private whoIs(Ljava/lang/String;)V
    .locals 3

    .line 62
    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->getByKey(Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    move-result-object p1

    .line 64
    sget-object v0, Ling/galgaev/quran/objects/SOElement$1;->$SwitchMap$ing$galgaev$quran$dialog$DialogMushaf$Mushaf:[I

    invoke-virtual {p1}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const-string v1, "NONE"

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 143
    :pswitch_0
    invoke-virtual {p0, v2}, Ling/galgaev/quran/objects/SOElement;->setTafsir(Z)Z

    .line 144
    iput-object v1, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    .line 145
    iget p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/objects/SOElement;->getColorTafsit(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    goto/16 :goto_0

    .line 138
    :pswitch_1
    invoke-virtual {p0, v2}, Ling/galgaev/quran/objects/SOElement;->setTafsir(Z)Z

    .line 139
    iput-object v1, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    .line 140
    iget p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/objects/SOElement;->getColorTafsit(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    goto/16 :goto_0

    .line 129
    :pswitch_2
    invoke-virtual {p0, v2}, Ling/galgaev/quran/objects/SOElement;->setTafsir(Z)Z

    .line 130
    iput-object v1, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    .line 131
    iget v0, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/objects/SOElement;->getColorTafsit(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    .line 133
    :pswitch_3
    invoke-virtual {p0, v2}, Ling/galgaev/quran/objects/SOElement;->setTafsir(Z)Z

    .line 134
    iput-object v1, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    .line 135
    iget p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/objects/SOElement;->getColorTafsit(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    goto/16 :goto_0

    .line 124
    :pswitch_4
    invoke-virtual {p0, v2}, Ling/galgaev/quran/objects/SOElement;->setTafsir(Z)Z

    .line 125
    iput-object v1, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    .line 126
    iget p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/objects/SOElement;->getColorTafsit(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    goto/16 :goto_0

    .line 119
    :pswitch_5
    invoke-virtual {p0, v2}, Ling/galgaev/quran/objects/SOElement;->setTafsir(Z)Z

    .line 120
    iput-object v1, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    .line 121
    iget p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/objects/SOElement;->getColorTafsit(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    goto/16 :goto_0

    .line 114
    :pswitch_6
    invoke-virtual {p0, v2}, Ling/galgaev/quran/objects/SOElement;->setTafsir(Z)Z

    .line 115
    iput-object v1, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    .line 116
    iget p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/objects/SOElement;->getColorTafsit(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    goto/16 :goto_0

    .line 109
    :pswitch_7
    invoke-virtual {p0, v2}, Ling/galgaev/quran/objects/SOElement;->setTafsir(Z)Z

    .line 110
    iput-object v1, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    .line 111
    iget p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/objects/SOElement;->getColorTafsit(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    goto :goto_0

    .line 102
    :pswitch_8
    invoke-virtual {p0, v2}, Ling/galgaev/quran/objects/SOElement;->setTafsir(Z)Z

    const-string p1, "hqaweb@gmail.com,al.vainah@gmail.com"

    .line 103
    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    const-string p1, "<font color=\"#85b7bc\"><small><i>\"\u0422\u0430\u0444\u0441\u0438\u0440 \u0438\u0431\u043d \u041a\u0430\u0441\u0438\u0440\u0430\"</i> - \u0433\u0440\u0443\u043f\u043f\u0430 \u043f\u0435\u0440\u0435\u0432\u043e\u0434\u0447\u0438\u043a\u043e\u0432"

    .line 105
    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->mailWhatText:Ljava/lang/String;

    .line 106
    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    goto :goto_0

    .line 97
    :pswitch_9
    invoke-virtual {p0, v2}, Ling/galgaev/quran/objects/SOElement;->setTafsir(Z)Z

    .line 98
    iput-object v1, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    const-string p1, "<font color=\"#7fe67a\"><small><i>\u0422\u0430\u0444\u0441\u0438\u0440 \u0430\u0441-\u0421\u0430\u0430\u0434\u0438</i> - \u043f\u0435\u0440\u0435\u0432\u043e\u0434 \u042d\u043b\u044c\u043c\u0438\u0440 \u041a\u0443\u043b\u0438\u0435\u0432</small></font>"

    .line 99
    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    goto :goto_0

    .line 92
    :pswitch_a
    invoke-virtual {p0, v2}, Ling/galgaev/quran/objects/SOElement;->setPerevod(Z)Z

    .line 93
    iput-object v1, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    .line 94
    iget p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/objects/SOElement;->getColorPerevod(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    goto :goto_0

    .line 87
    :pswitch_b
    invoke-virtual {p0, v2}, Ling/galgaev/quran/objects/SOElement;->setPerevod(Z)Z

    .line 88
    iput-object v1, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    .line 89
    iget p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/objects/SOElement;->getColorPerevod(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    goto :goto_0

    .line 82
    :pswitch_c
    invoke-virtual {p0, v2}, Ling/galgaev/quran/objects/SOElement;->setPerevod(Z)Z

    .line 83
    iput-object v1, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    .line 84
    iget p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/objects/SOElement;->getColorPerevod(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    goto :goto_0

    .line 76
    :pswitch_d
    invoke-virtual {p0, v2}, Ling/galgaev/quran/objects/SOElement;->setPerevod(Z)Z

    const-string p1, "abu-adel@mail.ru,hqaweb@gmail.com,al.vainah@gmail.com"

    .line 77
    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    const-string p1, "<font color=\"#ade6ac\"><small><i>\"\u0410\u0442-\u0442\u0430\u0444\u0441\u0438\u0440 \u0410\u043b\u044c-\u043c\u0443\u044f\u0441\u0441\u0430\u0440\"</i> - \u043f\u0435\u0440\u0435\u0432\u043e\u0434 \u0430\u0431\u0443 \u0410\u0434\u0435\u043b\u044c </i></small></font>"

    .line 78
    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->mailWhatText:Ljava/lang/String;

    .line 79
    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    goto :goto_0

    .line 71
    :pswitch_e
    invoke-virtual {p0, v2}, Ling/galgaev/quran/objects/SOElement;->setPerevod(Z)Z

    .line 72
    iput-object v1, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    const-string p1, "<font color=\"#add8e6\"><small><i>\"\u0421\u043c\u044b\u0441\u043b\u043e\u0432\u043e\u0439 \u043f\u0435\u0440\u0435\u0432\u043e\u0434\"</i> - \u041a\u0443\u043b\u0438\u0435\u0432 </font><font color=\"#eee95a\">\u043f\u0440\u0435\u0434.\u0432\u0435\u0440\u0441\u0438\u044f 2017</small></font>"

    .line 73
    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    goto :goto_0

    .line 66
    :pswitch_f
    invoke-virtual {p0, v2}, Ling/galgaev/quran/objects/SOElement;->setPerevod(Z)Z

    .line 67
    iput-object v1, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    const-string p1, "<font color=\"#add8e6\"><small><i>\"\u0421\u043c\u044b\u0441\u043b\u043e\u0432\u043e\u0439 \u043f\u0435\u0440\u0435\u0432\u043e\u0434\"</i> - \u042d\u043b\u044c\u043c\u0438\u0440 \u041a\u0443\u043b\u0438\u0435\u0432</small></font>"

    .line 68
    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_2
        :pswitch_3
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public getColor()I
    .locals 1

    .line 163
    iget v0, p0, Ling/galgaev/quran/objects/SOElement;->color:I

    return v0
.end method

.method public getInterval()F
    .locals 1

    .line 179
    iget v0, p0, Ling/galgaev/quran/objects/SOElement;->interval:F

    return v0
.end method

.method public getMailTo()Ljava/lang/String;
    .locals 1

    .line 219
    iget-object v0, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    return-object v0
.end method

.method public getMailWhatText()Ljava/lang/String;
    .locals 1

    .line 223
    iget-object v0, p0, Ling/galgaev/quran/objects/SOElement;->mailWhatText:Ljava/lang/String;

    return-object v0
.end method

.method public getShrift()Landroid/graphics/Typeface;
    .locals 1

    .line 195
    iget-object v0, p0, Ling/galgaev/quran/objects/SOElement;->shrift:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public getSize()I
    .locals 1

    .line 171
    iget v0, p0, Ling/galgaev/quran/objects/SOElement;->size:I

    return v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 203
    iget-object v0, p0, Ling/galgaev/quran/objects/SOElement;->text:Ljava/lang/String;

    return-object v0
.end method

.method public getTextKey()Ljava/lang/String;
    .locals 1

    .line 244
    iget-object v0, p0, Ling/galgaev/quran/objects/SOElement;->textKey:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 211
    iget-object v0, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    return-object v0
.end method

.method public isArabicText()Z
    .locals 1

    .line 240
    iget-boolean v0, p0, Ling/galgaev/quran/objects/SOElement;->isArabicText:Z

    return v0
.end method

.method public isNoMail()Z
    .locals 2

    .line 227
    iget-object v0, p0, Ling/galgaev/quran/objects/SOElement;->mailTo:Ljava/lang/String;

    const-string v1, "NONE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isPerevod()Z
    .locals 1

    .line 232
    iget-boolean v0, p0, Ling/galgaev/quran/objects/SOElement;->isPerevod:Z

    return v0
.end method

.method public isPrivacy()Z
    .locals 2

    .line 159
    iget-object v0, p0, Ling/galgaev/quran/objects/SOElement;->textKey:Ljava/lang/String;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_NEW:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isTafsir()Z
    .locals 1

    .line 236
    iget-boolean v0, p0, Ling/galgaev/quran/objects/SOElement;->isTafsir:Z

    return v0
.end method

.method public isVisible()Z
    .locals 1

    .line 187
    iget-boolean v0, p0, Ling/galgaev/quran/objects/SOElement;->isVisible:Z

    return v0
.end method

.method public setColor(I)V
    .locals 0

    .line 167
    iput p1, p0, Ling/galgaev/quran/objects/SOElement;->color:I

    return-void
.end method

.method public setInterval(F)V
    .locals 0

    .line 183
    iput p1, p0, Ling/galgaev/quran/objects/SOElement;->interval:F

    return-void
.end method

.method setPerevod(Z)Z
    .locals 1

    .line 48
    iput-boolean p1, p0, Ling/galgaev/quran/objects/SOElement;->isPerevod:Z

    xor-int/lit8 v0, p1, 0x1

    .line 49
    iput-boolean v0, p0, Ling/galgaev/quran/objects/SOElement;->isTafsir:Z

    return p1
.end method

.method public setShrift(Landroid/graphics/Typeface;)V
    .locals 0

    .line 199
    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->shrift:Landroid/graphics/Typeface;

    return-void
.end method

.method public setSize(I)V
    .locals 0

    .line 175
    iput p1, p0, Ling/galgaev/quran/objects/SOElement;->size:I

    return-void
.end method

.method setTafsir(Z)Z
    .locals 1

    .line 55
    iput-boolean p1, p0, Ling/galgaev/quran/objects/SOElement;->isTafsir:Z

    xor-int/lit8 v0, p1, 0x1

    .line 56
    iput-boolean v0, p0, Ling/galgaev/quran/objects/SOElement;->isPerevod:Z

    return p1
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0

    .line 207
    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->text:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 215
    iput-object p1, p0, Ling/galgaev/quran/objects/SOElement;->title:Ljava/lang/String;

    return-void
.end method

.method public setVisible(Z)V
    .locals 0

    .line 191
    iput-boolean p1, p0, Ling/galgaev/quran/objects/SOElement;->isVisible:Z

    return-void
.end method
