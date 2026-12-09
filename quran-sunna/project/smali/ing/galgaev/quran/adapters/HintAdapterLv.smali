.class public Ling/galgaev/quran/adapters/HintAdapterLv;
.super Landroid/widget/BaseAdapter;
.source "HintAdapterLv.java"


# instance fields
.field private Arabic:[Ljava/lang/String;

.field private final EMPTY:Ljava/lang/String;

.field private RUS:[Ljava/lang/String;

.field private RUS_2:[Ljava/lang/String;

.field private Tafsir:[Ljava/lang/String;

.field private ayaNum:I

.field private ctx:Landroid/content/Context;

.field private lInflater:Landroid/view/LayoutInflater;

.field final perevodKey:Ljava/lang/String;

.field final perevod_2Key:Ljava/lang/String;

.field final suraKey:Ljava/lang/String;

.field private suraNum:I

.field final tafsirKey:Ljava/lang/String;

.field private tfAr:Landroid/graphics/Typeface;

.field private tfTFS:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const-string v0, ""

    .line 32
    iput-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->EMPTY:Ljava/lang/String;

    .line 139
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->tafsirKey:Ljava/lang/String;

    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->perevodKey:Ljava/lang/String;

    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ADEL:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->perevod_2Key:Ljava/lang/String;

    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_SIMPLE_EXCH:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->suraKey:Ljava/lang/String;

    .line 35
    iput-object p1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->ctx:Landroid/content/Context;

    .line 36
    iput p2, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->suraNum:I

    .line 37
    iput p3, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->ayaNum:I

    .line 38
    invoke-virtual {p0, p2}, Ling/galgaev/quran/adapters/HintAdapterLv;->getSuraFromResourcesToString(I)V

    .line 40
    iget-object p1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->ctx:Landroid/content/Context;

    const-string p2, "layout_inflater"

    .line 41
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->lInflater:Landroid/view/LayoutInflater;

    .line 42
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Arabic.length "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->Arabic:[Ljava/lang/String;

    array-length p2, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "myLogs"

    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ayaNum "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "getCount()  "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ling/galgaev/quran/adapters/HintAdapterLv;->getCount()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    iget-object p1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->tfAr:Landroid/graphics/Typeface;

    .line 47
    iget-object p1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_3:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->tfTFS:Landroid/graphics/Typeface;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/HintAdapterLv;)I
    .locals 0

    .line 26
    iget p0, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->suraNum:I

    return p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/adapters/HintAdapterLv;)[Ljava/lang/String;
    .locals 0

    .line 26
    iget-object p0, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->Arabic:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/adapters/HintAdapterLv;)[Ljava/lang/String;
    .locals 0

    .line 26
    iget-object p0, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->RUS:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/adapters/HintAdapterLv;)[Ljava/lang/String;
    .locals 0

    .line 26
    iget-object p0, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->Tafsir:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Ling/galgaev/quran/adapters/HintAdapterLv;)Landroid/content/Context;
    .locals 0

    .line 26
    iget-object p0, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->ctx:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public getCount()I
    .locals 4

    .line 54
    iget-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->Arabic:[Ljava/lang/String;

    array-length v1, v0

    iget v2, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->ayaNum:I

    sub-int/2addr v1, v2

    const/16 v3, 0x9

    if-le v1, v3, :cond_0

    return v3

    .line 58
    :cond_0
    array-length v0, v0

    sub-int/2addr v0, v2

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 66
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method getSuraFromResourcesToString(I)V
    .locals 2

    .line 142
    iget-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->ctx:Landroid/content/Context;

    invoke-static {v0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v0

    .line 143
    iget-object v1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->perevodKey:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Ling/galgaev/quran/common/KoranResInst;->getTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;

    .line 144
    iget-object v1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->perevodKey:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Ling/galgaev/quran/common/KoranResInst;->getTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->RUS:[Ljava/lang/String;

    .line 145
    iget-object v1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->perevod_2Key:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Ling/galgaev/quran/common/KoranResInst;->getTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->RUS_2:[Ljava/lang/String;

    .line 146
    iget-object v1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->suraKey:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Ling/galgaev/quran/common/KoranResInst;->getTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->Arabic:[Ljava/lang/String;

    .line 147
    iget-object v1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->tafsirKey:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Ling/galgaev/quran/common/KoranResInst;->getTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->Tafsir:[Ljava/lang/String;

    return-void
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 82
    iget-object p2, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->lInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c006e

    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 85
    :cond_0
    iget p3, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->ayaNum:I

    add-int/2addr p3, p1

    const p1, 0x7f09035a

    .line 87
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->suraNum:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, p3, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f090106

    .line 89
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    new-instance v1, Ling/galgaev/quran/adapters/HintAdapterLv$1;

    invoke-direct {v1, p0, p3}, Ling/galgaev/quran/adapters/HintAdapterLv$1;-><init>(Ling/galgaev/quran/adapters/HintAdapterLv;I)V

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090104

    .line 98
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    new-instance v1, Ling/galgaev/quran/adapters/HintAdapterLv$2;

    invoke-direct {v1, p0, p3}, Ling/galgaev/quran/adapters/HintAdapterLv$2;-><init>(Ling/galgaev/quran/adapters/HintAdapterLv;I)V

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090337

    .line 109
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 110
    iget-object v1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->Arabic:[Ljava/lang/String;

    aget-object v1, v1, p3

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    iget-object v1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->tfAr:Landroid/graphics/Typeface;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const p1, 0x7f09035e

    .line 113
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->RUS:[Ljava/lang/String;

    aget-object v1, v1, p3

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f090361

    .line 115
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 116
    iget-object v1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->RUS_2:[Ljava/lang/String;

    aget-object v1, v1, p3

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    const p1, 0x7f090268

    .line 120
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    .line 122
    iget-object v1, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->Tafsir:[Ljava/lang/String;

    aget-object v1, v1, p3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const v2, 0x7f090367

    const/4 v3, 0x1

    if-le v1, v3, :cond_1

    .line 123
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 124
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 125
    iget-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->Tafsir:[Ljava/lang/String;

    aget-object p3, v0, p3

    invoke-static {p3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 126
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 127
    iget-object p3, p0, Ling/galgaev/quran/adapters/HintAdapterLv;->tfTFS:Landroid/graphics/Typeface;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p3, 0x41b80000    # 23.0f

    .line 128
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextSize(F)V

    goto :goto_0

    :cond_1
    const/16 p3, 0x8

    .line 131
    invoke-virtual {p1, p3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 132
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const-string p3, ""

    .line 133
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-object p2
.end method
