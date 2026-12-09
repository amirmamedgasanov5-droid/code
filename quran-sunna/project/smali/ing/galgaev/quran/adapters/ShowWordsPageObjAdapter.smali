.class public Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;
.super Landroidx/viewpager/widget/PagerAdapter;
.source "ShowWordsPageObjAdapter.java"


# static fields
.field static final TAG_TV_ON_PAGE:Ljava/lang/String; = "tv_new_find"


# instance fields
.field ayaGrammar:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/GramFromdb;",
            ">;"
        }
    .end annotation
.end field

.field ayaWords:[Ljava/lang/String;

.field ayaWordsRU:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final baranovFullW:Ljava/lang/String;

.field final baranovLemmaW:Ljava/lang/String;

.field final baranovRootW:Ljava/lang/String;

.field private ctx:Landroid/content/Context;

.field db_grammatic:Ling/galgaev/quran/database/DB_Corpus;

.field db_slovar:Ling/galgaev/quran/database/DB_Doshlorg;

.field private et_find_txt:Landroid/widget/EditText;

.field grammaInfa:Ling/galgaev/quran/common/GrammaInfaHelper;

.field private mCurrentView:Landroid/view/ViewGroup;

.field private mInflater:Landroid/view/LayoutInflater;

.field res:Ling/galgaev/quran/common/KoranResInst;

.field tfAr:Landroid/graphics/Typeface;

.field tv_SO_arab:Landroid/widget/TextView;

.field tv_SO_arab_all:Landroid/widget/TextView;

.field tv_SO_trans_Word:Landroid/widget/TextView;

.field tv_SO_trans_all:Landroid/widget/TextView;

.field tv_end:Landroid/widget/TextView;

.field tv_infa:Landroid/widget/TextView;

.field tv_slovar:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;Ljava/util/List;Ling/galgaev/quran/database/DB_Doshlorg;Ling/galgaev/quran/database/DB_Corpus;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "[",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ling/galgaev/quran/database/DB_Doshlorg;",
            "Ling/galgaev/quran/database/DB_Corpus;",
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/GramFromdb;",
            ">;)V"
        }
    .end annotation

    .line 58
    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    const-string v0, "<br/>&nbsp;&nbsp;&nbsp;&nbsp;<small><font color=\"#ade6ac\"><i>\"\u0410\u0440\u0430\u0431\u0441\u043a\u043e-\u0440\u0443\u0441\u0441\u043a\u0438\u0439 \u0441\u043b\u043e\u0432\u0430\u0440\u044c\"</i></font> - <font color=\"#FF6666\">\u0421\u043e\u0432\u043f\u0430\u0434\u0435\u043d\u0438\u0435</font></small>"

    .line 44
    iput-object v0, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->baranovFullW:Ljava/lang/String;

    const-string v0, "<br/>&nbsp;&nbsp;&nbsp;&nbsp;<small><font color=\"#ade6ac\"><i>\"\u0410\u0440\u0430\u0431\u0441\u043a\u043e-\u0440\u0443\u0441\u0441\u043a\u0438\u0439 \u0441\u043b\u043e\u0432\u0430\u0440\u044c\"</i></font> - <font color=\"#FFBB00\">\u041a\u043e\u0440\u0435\u043d\u044c</font></small>"

    .line 45
    iput-object v0, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->baranovRootW:Ljava/lang/String;

    const-string v0, "<br/>&nbsp;&nbsp;&nbsp;&nbsp;<small><font color=\"#ade6ac\"><i>\"\u0410\u0440\u0430\u0431\u0441\u043a\u043e-\u0440\u0443\u0441\u0441\u043a\u0438\u0439 \u0441\u043b\u043e\u0432\u0430\u0440\u044c\"</i></font> - <font color=\"#EC5FDF\">\u041b\u0435\u043c\u043c\u0430</font></small>"

    .line 46
    iput-object v0, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->baranovLemmaW:Ljava/lang/String;

    .line 59
    iput-object p1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->ctx:Landroid/content/Context;

    .line 60
    iput-object p4, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->db_slovar:Ling/galgaev/quran/database/DB_Doshlorg;

    .line 61
    iput-object p5, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->db_grammatic:Ling/galgaev/quran/database/DB_Corpus;

    .line 62
    iput-object p2, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->ayaWords:[Ljava/lang/String;

    .line 63
    iput-object p3, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->ayaWordsRU:Ljava/util/List;

    .line 64
    iput-object p6, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->ayaGrammar:Ljava/util/List;

    const-string p1, "myLogs"

    const-string p2, "\u0421\u043e\u0437\u0434\u0430\u043d ShowWordsPageObjAdapter"

    .line 66
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    iget-object p1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->ctx:Landroid/content/Context;

    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    .line 69
    iget-object p1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string p2, "fonts/Quran_8.ttf"

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tfAr:Landroid/graphics/Typeface;

    .line 71
    new-instance p1, Ling/galgaev/quran/common/GrammaInfaHelper;

    invoke-direct {p1, p6}, Ling/galgaev/quran/common/GrammaInfaHelper;-><init>(Ljava/util/List;)V

    iput-object p1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->grammaInfa:Ling/galgaev/quran/common/GrammaInfaHelper;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;)Landroid/view/ViewGroup;
    .locals 0

    .line 32
    iget-object p0, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->mCurrentView:Landroid/view/ViewGroup;

    return-object p0
.end method

.method private dobavit(I)V
    .locals 9

    .line 157
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->ayaWords:[Ljava/lang/String;

    array-length v1, v0

    sub-int/2addr p1, v1

    mul-int/lit8 p1, p1, -0x1

    add-int/lit8 p1, p1, -0x1

    .line 159
    aget-object v0, v0, p1

    .line 162
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->ayaWordsRU:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 164
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_SO_trans_Word:Landroid/widget/TextView;

    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->ayaWordsRU:Ljava/util/List;

    add-int/lit8 v3, p1, -0x1

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 167
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_SO_trans_Word:Landroid/widget/TextView;

    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->ayaWordsRU:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 171
    :goto_0
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->grammaInfa:Ling/galgaev/quran/common/GrammaInfaHelper;

    invoke-virtual {v1, p1}, Ling/galgaev/quran/common/GrammaInfaHelper;->getWordInfo(I)Ling/galgaev/quran/objects/GramWordFinalResult;

    move-result-object v1

    .line 173
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_SO_arab:Landroid/widget/TextView;

    iget-object v3, v1, Ling/galgaev/quran/objects/GramWordFinalResult;->wAr:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 175
    iget-object v2, v1, Ling/galgaev/quran/objects/GramWordFinalResult;->partsRu:Landroid/text/SpannableStringBuilder;

    const-string v3, "line.separator"

    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    iget-object v3, v1, Ling/galgaev/quran/objects/GramWordFinalResult;->moreInfa:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 177
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_infa:Landroid/widget/TextView;

    iget-object v1, v1, Ling/galgaev/quran/objects/GramWordFinalResult;->partsRu:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 182
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->ayaGrammar:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/GramFromdb;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/GramFromdb;->getRoot_ar()Ljava/lang/String;

    move-result-object v1

    .line 183
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->ayaGrammar:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/GramFromdb;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/GramFromdb;->getLemma()Ljava/lang/String;

    move-result-object p1

    .line 186
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->db_slovar:Ling/galgaev/quran/database/DB_Doshlorg;

    const-string v3, "root"

    invoke-virtual {v2, v1, v3}, Ling/galgaev/quran/database/DB_Doshlorg;->getWordDicTrans(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 187
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041a\u041e\u0420\u0415\u041d\u042c  ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "myLogs"

    invoke-static {v4, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    iget-object v3, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->db_slovar:Ling/galgaev/quran/database/DB_Doshlorg;

    const-string v5, "letters"

    invoke-virtual {v3, p1, v5}, Ling/galgaev/quran/database/DB_Doshlorg;->getWordDicTrans(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 189
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041b\u0415\u041c\u041c\u0410  ="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x46

    const-string v7, "</font>"

    if-lez v5, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-le v5, v6, :cond_1

    .line 193
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "-\u0421\u041b\u041e\u0412\u0410\u0420\u042c \u041a\u041e\u0420\u0415\u041d\u042c "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 196
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->et_find_txt:Landroid/widget/EditText;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "<font color=\"#FFBB00\">"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "<br/>&nbsp;&nbsp;&nbsp;&nbsp;<small><font color=\"#ade6ac\"><i>\"\u0410\u0440\u0430\u0431\u0441\u043a\u043e-\u0440\u0443\u0441\u0441\u043a\u0438\u0439 \u0441\u043b\u043e\u0432\u0430\u0440\u044c\"</i></font> - <font color=\"#FFBB00\">\u041a\u043e\u0440\u0435\u043d\u044c</font></small>"

    goto/16 :goto_2

    :cond_1
    if-eqz p1, :cond_2

    .line 198
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v6, :cond_2

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-\u0421\u041b\u041e\u0412\u0410\u0420\u042c \u041b\u0435\u043c\u043c\u0430 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 202
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->et_find_txt:Landroid/widget/EditText;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "<font color=\"#EC5FDF\">"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const-string p1, "<br/>&nbsp;&nbsp;&nbsp;&nbsp;<small><font color=\"#ade6ac\"><i>\"\u0410\u0440\u0430\u0431\u0441\u043a\u043e-\u0440\u0443\u0441\u0441\u043a\u0438\u0439 \u0441\u043b\u043e\u0432\u0430\u0440\u044c\"</i></font> - <font color=\"#EC5FDF\">\u041b\u0435\u043c\u043c\u0430</font></small>"

    move-object v8, v0

    move-object v0, p1

    move-object p1, v8

    goto/16 :goto_2

    .line 205
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "-\u0421\u041b\u041e\u0412\u0410\u0420\u042c \u0412\u0441\u0435 \u0432\u043e\u0437\u043c\u043e\u0436\u043d\u043e\u0435 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->db_slovar:Ling/galgaev/quran/database/DB_Doshlorg;

    const-string v3, "word"

    invoke-virtual {v2, v1, v3}, Ling/galgaev/quran/database/DB_Doshlorg;->getWordDicTrans(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 209
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "slovarRU = "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v1, :cond_3

    .line 210
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_3

    .line 211
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "-\u0421\u041b\u041e\u0412\u0410\u0420\u042c \u0412\u0441\u0435 \u0432\u043e\u0437\u043c\u043e\u0436\u043d\u043e\u0435 \u041b\u0435\u043c\u043c\u0430 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->db_slovar:Ling/galgaev/quran/database/DB_Doshlorg;

    invoke-virtual {v1, p1, v3}, Ling/galgaev/quran/database/DB_Doshlorg;->getWordDicTrans(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_3
    if-eqz v1, :cond_4

    .line 215
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_4

    .line 216
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-\u0421\u041b\u041e\u0412\u0410\u0420\u042c \u0412\u0441\u0435 \u0432\u043e\u0437\u043c\u043e\u0436\u043d\u043e\u0435 \u0421\u043b\u043e\u0432\u043e "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    iget-object p1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->db_slovar:Ling/galgaev/quran/database/DB_Doshlorg;

    invoke-virtual {p1, v0, v3}, Ling/galgaev/quran/database/DB_Doshlorg;->getWordDicTrans(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_4
    move-object p1, v1

    .line 220
    :goto_1
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->et_find_txt:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "<br/>&nbsp;&nbsp;&nbsp;&nbsp;<small><font color=\"#ade6ac\"><i>\"\u0410\u0440\u0430\u0431\u0441\u043a\u043e-\u0440\u0443\u0441\u0441\u043a\u0438\u0439 \u0441\u043b\u043e\u0432\u0430\u0440\u044c\"</i></font> - <font color=\"#FF6666\">\u0421\u043e\u0432\u043f\u0430\u0434\u0435\u043d\u0438\u0435</font></small>"

    :goto_2
    const-string v1, ";"

    const-string v2, "<br>&#8206;"

    .line 225
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 228
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-le v1, v2, :cond_5

    .line 229
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_slovar:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 231
    :cond_5
    iget-object p1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_slovar:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 235
    :goto_3
    iget-object p1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->et_find_txt:Landroid/widget/EditText;

    new-instance v1, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter$1;

    invoke-direct {v1, p0, v0}, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter$1;-><init>(Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 93
    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    check-cast p3, Landroid/widget/ScrollView;

    invoke-virtual {p1, p3}, Landroidx/viewpager/widget/ViewPager;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 76
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->ayaWords:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 0

    .line 88
    invoke-super {p0, p1}, Landroidx/viewpager/widget/PagerAdapter;->getItemPosition(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 4

    .line 107
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->ctx:Landroid/content/Context;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 108
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c00f1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 109
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "show_other_numpage"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const v1, 0x7f090373

    .line 114
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_SO_arab_all:Landroid/widget/TextView;

    .line 115
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_SO_arab_all:Landroid/widget/TextView;

    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tfAr:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 116
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_SO_arab_all:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    const v1, 0x7f090379

    .line 118
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_SO_trans_all:Landroid/widget/TextView;

    .line 119
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_SO_trans_all:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    const v1, 0x7f090372

    .line 121
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_SO_arab:Landroid/widget/TextView;

    .line 122
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_SO_arab:Landroid/widget/TextView;

    iget-object v3, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tfAr:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v1, 0x7f09037a

    .line 124
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_SO_trans_Word:Landroid/widget/TextView;

    const v1, 0x7f0900d8

    .line 126
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->et_find_txt:Landroid/widget/EditText;

    const v1, 0x7f090377

    .line 129
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_infa:Landroid/widget/TextView;

    const v1, 0x7f090378

    .line 133
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_slovar:Landroid/widget/TextView;

    .line 134
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_slovar:Landroid/widget/TextView;

    const-string v3, "tv_new_find"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const v1, 0x7f090375

    .line 137
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_end:Landroid/widget/TextView;

    .line 138
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->tv_end:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 142
    :try_start_0
    invoke-direct {p0, p2}, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->dobavit(I)V
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 144
    invoke-virtual {p2}, Ljava/lang/IndexOutOfBoundsException;->printStackTrace()V

    .line 148
    :goto_0
    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    .line 98
    check-cast p2, Landroid/widget/ScrollView;

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public notifyDataSetChanged()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "ShowWordsPageObjAdapter notifyDataSetChanged"

    .line 82
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    invoke-super {p0}, Landroidx/viewpager/widget/PagerAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 274
    check-cast p3, Landroid/view/ViewGroup;

    iput-object p3, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->mCurrentView:Landroid/view/ViewGroup;

    return-void
.end method
