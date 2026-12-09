.class public Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "QuranChapterRecyclerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field public static final SNAME_BLACK_ADR:[I

.field public static final SNAME_WHITE_ADR:[I


# instance fields
.field allItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/Chapter_item;",
            ">;"
        }
    .end annotation
.end field

.field clickPeredast:Ling/galgaev/quran/intrface/MyAdapterClickListner;

.field ctx:Landroid/content/Context;

.field lasSura:I

.field final options:Landroid/graphics/BitmapFactory$Options;

.field sPref:Landroid/content/SharedPreferences;

.field snameThemeBuf:[I

.field tfRU:Landroid/graphics/Typeface;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x72

    new-array v1, v0, [I

    .line 156
    fill-array-data v1, :array_0

    sput-object v1, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->SNAME_BLACK_ADR:[I

    new-array v0, v0, [I

    .line 197
    fill-array-data v0, :array_1

    sput-object v0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->SNAME_WHITE_ADR:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f0802a9
        0x7f0802dd
        0x7f0802f3
        0x7f080309
        0x7f08031f
        0x7f080335
        0x7f08034b
        0x7f080361
        0x7f080377
        0x7f0802aa
        0x7f0802c0
        0x7f0802cc
        0x7f0802ce
        0x7f0802d0
        0x7f0802d2
        0x7f0802d4
        0x7f0802d6
        0x7f0802d8
        0x7f0802da
        0x7f0802de
        0x7f0802e0
        0x7f0802e2
        0x7f0802e4
        0x7f0802e6
        0x7f0802e8
        0x7f0802ea
        0x7f0802ec
        0x7f0802ee
        0x7f0802f0
        0x7f0802f4
        0x7f0802f6
        0x7f0802f8
        0x7f0802fa
        0x7f0802fc
        0x7f0802fe
        0x7f080300
        0x7f080302
        0x7f080304
        0x7f080306
        0x7f08030a
        0x7f08030c
        0x7f08030e
        0x7f080310
        0x7f080312
        0x7f080314
        0x7f080316
        0x7f080318
        0x7f08031a
        0x7f08031c
        0x7f080320
        0x7f080322
        0x7f080324
        0x7f080326
        0x7f080328
        0x7f08032a
        0x7f08032c
        0x7f08032e
        0x7f080330
        0x7f080332
        0x7f080336
        0x7f080338
        0x7f08033a
        0x7f08033c
        0x7f08033e
        0x7f080340
        0x7f080342
        0x7f080344
        0x7f080346
        0x7f080348
        0x7f08034c
        0x7f08034e
        0x7f080350
        0x7f080352
        0x7f080354
        0x7f080356
        0x7f080358
        0x7f08035a
        0x7f08035c
        0x7f08035e
        0x7f080362
        0x7f080364
        0x7f080366
        0x7f080368
        0x7f08036a
        0x7f08036c
        0x7f08036e
        0x7f080370
        0x7f080372
        0x7f080374
        0x7f080378
        0x7f08037a
        0x7f08037c
        0x7f08037e
        0x7f080380
        0x7f080382
        0x7f080384
        0x7f080386
        0x7f080388
        0x7f08038a
        0x7f0802ab
        0x7f0802ad
        0x7f0802af
        0x7f0802b1
        0x7f0802b3
        0x7f0802b5
        0x7f0802b7
        0x7f0802b9
        0x7f0802bb
        0x7f0802bd
        0x7f0802c1
        0x7f0802c3
        0x7f0802c5
        0x7f0802c7
        0x7f0802c9
    .end array-data

    :array_1
    .array-data 4
        0x7f0802dc
        0x7f0802f2
        0x7f080308
        0x7f08031e
        0x7f080334
        0x7f08034a
        0x7f080360
        0x7f080376
        0x7f08038c
        0x7f0802bf
        0x7f0802cb
        0x7f0802cd
        0x7f0802cf
        0x7f0802d1
        0x7f0802d3
        0x7f0802d5
        0x7f0802d7
        0x7f0802d9
        0x7f0802db
        0x7f0802df
        0x7f0802e1
        0x7f0802e3
        0x7f0802e5
        0x7f0802e7
        0x7f0802e9
        0x7f0802eb
        0x7f0802ed
        0x7f0802ef
        0x7f0802f1
        0x7f0802f5
        0x7f0802f7
        0x7f0802f9
        0x7f0802fb
        0x7f0802fd
        0x7f0802ff
        0x7f080301
        0x7f080303
        0x7f080305
        0x7f080307
        0x7f08030b
        0x7f08030d
        0x7f08030f
        0x7f080311
        0x7f080313
        0x7f080315
        0x7f080317
        0x7f080319
        0x7f08031b
        0x7f08031d
        0x7f080321
        0x7f080323
        0x7f080325
        0x7f080327
        0x7f080329
        0x7f08032b
        0x7f08032d
        0x7f08032f
        0x7f080331
        0x7f080333
        0x7f080337
        0x7f080339
        0x7f08033b
        0x7f08033d
        0x7f08033f
        0x7f080341
        0x7f080343
        0x7f080345
        0x7f080347
        0x7f080349
        0x7f08034d
        0x7f08034f
        0x7f080351
        0x7f080353
        0x7f080355
        0x7f080357
        0x7f080359
        0x7f08035b
        0x7f08035d
        0x7f08035f
        0x7f080363
        0x7f080365
        0x7f080367
        0x7f080369
        0x7f08036b
        0x7f08036d
        0x7f08036f
        0x7f080371
        0x7f080373
        0x7f080375
        0x7f080379
        0x7f08037b
        0x7f08037d
        0x7f08037f
        0x7f080381
        0x7f080383
        0x7f080385
        0x7f080387
        0x7f080389
        0x7f08038b
        0x7f0802ac
        0x7f0802ae
        0x7f0802b0
        0x7f0802b2
        0x7f0802b4
        0x7f0802b6
        0x7f0802b8
        0x7f0802ba
        0x7f0802bc
        0x7f0802be
        0x7f0802c2
        0x7f0802c4
        0x7f0802c6
        0x7f0802c8
        0x7f0802ca
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Ling/galgaev/quran/intrface/MyAdapterClickListner;Landroid/content/SharedPreferences;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/Chapter_item;",
            ">;",
            "Ling/galgaev/quran/intrface/MyAdapterClickListner;",
            "Landroid/content/SharedPreferences;",
            ")V"
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 34
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->options:Landroid/graphics/BitmapFactory$Options;

    .line 41
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->ctx:Landroid/content/Context;

    .line 43
    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->allItems:Ljava/util/List;

    .line 44
    iput-object p3, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->clickPeredast:Ling/galgaev/quran/intrface/MyAdapterClickListner;

    .line 45
    iput-object p4, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string p2, "lastSuraInQuranMode"

    const/4 p3, 0x1

    .line 47
    invoke-interface {p4, p2, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->lasSura:I

    .line 49
    iget-object p2, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->options:Landroid/graphics/BitmapFactory$Options;

    sget-object p3, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    iput-object p3, p2, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 50
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_13:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->tfRU:Landroid/graphics/Typeface;

    const/4 p1, 0x2

    const-string p2, "theme_ver"

    .line 54
    invoke-interface {p4, p2, p1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    if-ne p2, p1, :cond_0

    .line 57
    sget-object p1, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->SNAME_WHITE_ADR:[I

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->snameThemeBuf:[I

    goto :goto_0

    .line 59
    :cond_0
    sget-object p1, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->SNAME_BLACK_ADR:[I

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->snameThemeBuf:[I

    :goto_0
    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 111
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->allItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 30
    check-cast p1, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->onBindViewHolder(Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;I)V
    .locals 3

    .line 93
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->access$000(Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->allItems:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Chapter_item;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Chapter_item;->getName_Trans()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->allItems:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Chapter_item;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Chapter_item;->getName_RU()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 95
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->access$200(Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->allItems:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/Chapter_item;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/Chapter_item;->getPos_num()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->snameThemeBuf:[I

    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->allItems:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/Chapter_item;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/Chapter_item;->getPos_num()I

    move-result v2

    aget v1, v1, v2

    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->options:Landroid/graphics/BitmapFactory$Options;

    invoke-static {v0, v1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 99
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->access$300(Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 102
    iget v0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->lasSura:I

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->allItems:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/objects/Chapter_item;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/Chapter_item;->getPos_num()I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    if-ne v0, p2, :cond_0

    .line 103
    iget-object p1, p1, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->itemView:Landroid/view/View;

    const p2, 0x7f08039d

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_0

    .line 105
    :cond_0
    iget-object p1, p1, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->itemView:Landroid/view/View;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    :goto_0
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 30
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;
    .locals 2

    .line 80
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c00ba

    const/4 v1, 0x0

    .line 81
    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 84
    new-instance p2, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;

    invoke-direct {p2, p0, p1}, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;-><init>(Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public setChapList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/Chapter_item;",
            ">;)V"
        }
    .end annotation

    .line 64
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->allItems:Ljava/util/List;

    .line 65
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setLastSura()V
    .locals 3

    .line 69
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "lastSuraInQuranMode"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->lasSura:I

    return-void
.end method
