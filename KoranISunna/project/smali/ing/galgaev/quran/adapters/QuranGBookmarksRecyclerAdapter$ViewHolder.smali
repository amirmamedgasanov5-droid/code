.class Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "QuranGBookmarksRecyclerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field clickListener:Landroid/view/View$OnClickListener;

.field ivClickListner:Landroid/view/View$OnClickListener;

.field private ivMenu:Landroid/widget/ImageView;

.field longClickListener:Landroid/view/View$OnLongClickListener;

.field private ssilkaToch:Landroid/view/View$OnTouchListener;

.field private textArabic:Lcom/mta/tehreer/widget/TLabel;

.field private textComment:Landroid/widget/TextView;

.field private textCounter:Landroid/widget/TextView;

.field private textNumber:Landroid/widget/TextView;

.field private textPerevod:Landroid/widget/TextView;

.field private textTafsir:Landroid/widget/TextView;

.field final synthetic this$0:Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;Landroid/view/View;)V
    .locals 0

    .line 189
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;

    .line 190
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 214
    new-instance p1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder$1;

    invoke-direct {p1, p0}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder$1;-><init>(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)V

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->ivClickListner:Landroid/view/View$OnClickListener;

    .line 222
    new-instance p1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder$2;

    invoke-direct {p1, p0}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder$2;-><init>(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)V

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    .line 244
    new-instance p1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder$3;

    invoke-direct {p1, p0}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder$3;-><init>(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)V

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->longClickListener:Landroid/view/View$OnLongClickListener;

    .line 319
    new-instance p1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder$4;

    invoke-direct {p1, p0}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder$4;-><init>(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)V

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->ssilkaToch:Landroid/view/View$OnTouchListener;

    const p1, 0x7f090348

    .line 192
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textCounter:Landroid/widget/TextView;

    const p1, 0x7f090337

    .line 194
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mta/tehreer/widget/TLabel;

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    const p1, 0x7f09035a

    .line 195
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    const p1, 0x7f09035e

    .line 196
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textPerevod:Landroid/widget/TextView;

    const p1, 0x7f090367

    .line 197
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textTafsir:Landroid/widget/TextView;

    const p1, 0x7f090346

    .line 198
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textComment:Landroid/widget/TextView;

    const p1, 0x7f090188

    .line 199
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->ivMenu:Landroid/widget/ImageView;

    .line 201
    invoke-direct {p0}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->setArabic_TVpref()V

    .line 202
    invoke-direct {p0}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->setPerevod_TVpref()V

    .line 203
    invoke-direct {p0}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->setTafsir_TVpref()V

    .line 205
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->longClickListener:Landroid/view/View$OnLongClickListener;

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 206
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 208
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->ivMenu:Landroid/widget/ImageView;

    iget-object p2, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->ivClickListner:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 179
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textCounter:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 179
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)Lcom/mta/tehreer/widget/TLabel;
    .locals 0

    .line 179
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    return-object p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 179
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textPerevod:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$400(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 179
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textTafsir:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$500(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 179
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textComment:Landroid/widget/TextView;

    return-object p0
.end method

.method private setArabic_TVpref()V
    .locals 2

    .line 253
    sget-object v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->ArabVisibility:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    .line 254
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/mta/tehreer/widget/TLabel;->setVisibility(I)V

    return-void

    .line 264
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    sget v1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->colorArabic:I

    invoke-virtual {v0, v1}, Lcom/mta/tehreer/widget/TLabel;->setTextColor(I)V

    .line 265
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    sget v1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->rzmArabic:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/mta/tehreer/widget/TLabel;->setTextSize(F)V

    .line 267
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    invoke-static {}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->access$600()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lcom/mta/tehreer/graphics/TypefaceManager;->getTypeface(Ljava/lang/Object;)Lcom/mta/tehreer/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mta/tehreer/widget/TLabel;->setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V

    .line 268
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    sget v1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->intervalArabic:F

    invoke-virtual {v0, v1}, Lcom/mta/tehreer/widget/TLabel;->setLineHeightMultiplier(F)V

    return-void
.end method

.method private setPerevod_TVpref()V
    .locals 3

    .line 275
    sget-object v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->PerevodVisibility:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    .line 276
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textPerevod:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 287
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textPerevod:Landroid/widget/TextView;

    sget v1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->colorPerevod:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 288
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textPerevod:Landroid/widget/TextView;

    sget v1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->rzmPerevod:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 289
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textPerevod:Landroid/widget/TextView;

    sget-object v1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    sget v2, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->bold_italicPerevod:I

    invoke-static {v0, v1, v2}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->access$700(Landroid/widget/TextView;Landroid/graphics/Typeface;I)V

    .line 291
    invoke-static {}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->access$800()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 292
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textPerevod:Landroid/widget/TextView;

    sget-object v1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    sget v2, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->bold_italicPerevod:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    goto :goto_0

    .line 295
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textPerevod:Landroid/widget/TextView;

    sget-object v1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 297
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textPerevod:Landroid/widget/TextView;

    const/4 v1, 0x0

    sget v2, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->intervalPerevod:F

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 298
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textPerevod:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->ssilkaToch:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private setTafsir_TVpref()V
    .locals 3

    .line 302
    sget-object v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->TafsirVisibility:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    .line 303
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textTafsir:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 309
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textTafsir:Landroid/widget/TextView;

    sget v1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->colorTafsir:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 310
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textTafsir:Landroid/widget/TextView;

    sget v1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->rzmTafsir:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 311
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textTafsir:Landroid/widget/TextView;

    sget-object v1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->shriftTafsir:Landroid/graphics/Typeface;

    sget v2, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->bold_italicTafsir:I

    invoke-static {v0, v1, v2}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->access$700(Landroid/widget/TextView;Landroid/graphics/Typeface;I)V

    .line 312
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textTafsir:Landroid/widget/TextView;

    const/4 v1, 0x0

    sget v2, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->intervalTafsir:F

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 313
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->textTafsir:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->ssilkaToch:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method
