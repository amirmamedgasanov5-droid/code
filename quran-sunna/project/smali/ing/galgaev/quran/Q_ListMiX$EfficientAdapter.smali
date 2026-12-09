.class Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;
.super Landroid/widget/BaseAdapter;
.source "Q_ListMiX.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/Q_ListMiX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EfficientAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_ListMiX;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/Q_ListMiX;Landroid/content/Context;Landroid/content/SharedPreferences;)V
    .locals 3

    .line 199
    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 202
    new-instance p3, Ling/galgaev/quran/common/WordByWordTahrir;

    iget-object v0, p1, Ling/galgaev/quran/Q_ListMiX;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-static {p1}, Ling/galgaev/quran/Q_ListMiX;->access$000(Ling/galgaev/quran/Q_ListMiX;)Landroid/view/LayoutInflater;

    move-result-object v1

    iget v2, p1, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-direct {p3, p2, v0, v1, v2}, Ling/galgaev/quran/common/WordByWordTahrir;-><init>(Landroid/content/Context;Landroid/content/SharedPreferences;Landroid/view/LayoutInflater;I)V

    iput-object p3, p1, Ling/galgaev/quran/Q_ListMiX;->words:Ling/galgaev/quran/common/WordByWordTahrir;

    .line 203
    iget-object p1, p1, Ling/galgaev/quran/Q_ListMiX;->words:Ling/galgaev/quran/common/WordByWordTahrir;

    invoke-virtual {p1}, Ling/galgaev/quran/common/WordByWordTahrir;->zagruz()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 207
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v0, v0, Ling/galgaev/quran/Q_ListMiX;->RUS:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 211
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 10

    const/4 p3, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p2, :cond_a

    .line 221
    iget-object p2, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {p2}, Ling/galgaev/quran/Q_ListMiX;->access$000(Ling/galgaev/quran/Q_ListMiX;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v3, 0x7f0c0089

    invoke-virtual {p2, v3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 224
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    new-instance v4, Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    invoke-direct {v4, v3}, Ling/galgaev/quran/Q_ListMiX$ViewHolder;-><init>(Ling/galgaev/quran/Q_ListMiX;)V

    iput-object v4, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    .line 227
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-boolean v3, v3, Ling/galgaev/quran/Q_ListMiX;->podkrashivat_chitaemoe:Z

    if-eqz v3, :cond_0

    .line 228
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    const v4, 0x7f0903ba

    invoke-virtual {p2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->viewColoring:Landroid/view/View;

    .line 233
    :cond_0
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    const v4, 0x7f0901a8

    invoke-virtual {p2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/nex3z/flowlayout/FlowLayout;

    iput-object v4, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->wordFrame:Lcom/nex3z/flowlayout/FlowLayout;

    .line 235
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    const v4, 0x7f09033a

    invoke-virtual {p2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/mta/tehreer/widget/TLabel;

    iput-object v4, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    .line 237
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v3, v3, Ling/galgaev/quran/Q_ListMiX;->ArabInCentre:I

    const/16 v4, 0xb

    const/16 v5, 0x11

    const/16 v6, 0xe

    if-ne v3, v2, :cond_1

    .line 238
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->wordFrame:Lcom/nex3z/flowlayout/FlowLayout;

    const/high16 v7, -0x10000

    invoke-virtual {v3, v7}, Lcom/nex3z/flowlayout/FlowLayout;->setChildSpacing(I)V

    .line 239
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    .line 240
    invoke-virtual {v3}, Lcom/mta/tehreer/widget/TLabel;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout$LayoutParams;

    .line 241
    invoke-virtual {v3, v4, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 242
    invoke-virtual {v3, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 243
    iget-object v7, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v7, v7, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v7, v7, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    invoke-virtual {v7, v5}, Lcom/mta/tehreer/widget/TLabel;->setGravity(I)V

    .line 244
    iget-object v7, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v7, v7, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v7, v7, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    invoke-virtual {v7, v3}, Lcom/mta/tehreer/widget/TLabel;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 247
    :cond_1
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    sget-object v7, Ling/galgaev/quran/Q_ListMiX;->ssilkaTochTL:Landroid/view/View$OnTouchListener;

    invoke-virtual {v3, v7}, Lcom/mta/tehreer/widget/TLabel;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 248
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    iget-object v7, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v7, v7, Ling/galgaev/quran/Q_ListMiX;->colorArabic:I

    invoke-virtual {v3, v7}, Lcom/mta/tehreer/widget/TLabel;->setTextColor(I)V

    .line 249
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    iget-object v7, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v7, v7, Ling/galgaev/quran/Q_ListMiX;->intervalArabic:F

    invoke-virtual {v3, v7}, Lcom/mta/tehreer/widget/TLabel;->setLineHeightMultiplier(F)V

    .line 250
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    iget-object v7, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v7, v7, Ling/galgaev/quran/Q_ListMiX;->rzmArabic:I

    int-to-float v7, v7

    invoke-virtual {v3, v7}, Lcom/mta/tehreer/widget/TLabel;->setTextSize(F)V

    .line 251
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    iget-object v7, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {v7}, Ling/galgaev/quran/Q_ListMiX;->access$100(Ling/galgaev/quran/Q_ListMiX;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7}, Lcom/mta/tehreer/graphics/TypefaceManager;->getTypeface(Ljava/lang/Object;)Lcom/mta/tehreer/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v3, v7}, Lcom/mta/tehreer/widget/TLabel;->setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V

    .line 255
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->pngVisibility:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 256
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    const v7, 0x7f090171

    invoke-virtual {p2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/ImageView;

    iput-object v7, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->Aya_pic:Landroid/widget/ImageView;

    .line 259
    :cond_2
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    const v7, 0x7f09035e

    invoke-virtual {p2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    iput-object v7, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textPerevod:Landroid/widget/TextView;

    .line 260
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v3, v3, Ling/galgaev/quran/Q_ListMiX;->PerevodInCentre:I

    if-ne v3, v2, :cond_3

    .line 261
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textPerevod:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout$LayoutParams;

    .line 262
    invoke-virtual {v3, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 263
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textPerevod:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 265
    :cond_3
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textPerevod:Landroid/widget/TextView;

    iget-object v7, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v7, v7, Ling/galgaev/quran/Q_ListMiX;->colorPerevod:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 266
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textPerevod:Landroid/widget/TextView;

    iget-object v7, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v7, v7, Ling/galgaev/quran/Q_ListMiX;->rzmPerevod:I

    int-to-float v7, v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 267
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v7, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v7, v7, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textPerevod:Landroid/widget/TextView;

    iget-object v8, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v8, v8, Ling/galgaev/quran/Q_ListMiX;->shriftPerevod:Landroid/graphics/Typeface;

    iget-object v9, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v9, v9, Ling/galgaev/quran/Q_ListMiX;->bold_italicPerevod:I

    invoke-static {v3, v7, v8, v9}, Ling/galgaev/quran/Q_ListMiX;->access$200(Ling/galgaev/quran/Q_ListMiX;Landroid/widget/TextView;Landroid/graphics/Typeface;I)V

    .line 269
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {v3}, Ling/galgaev/quran/Q_ListMiX;->access$300(Ling/galgaev/quran/Q_ListMiX;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 270
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textPerevod:Landroid/widget/TextView;

    iget-object v7, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v7, v7, Ling/galgaev/quran/Q_ListMiX;->shriftPerevod:Landroid/graphics/Typeface;

    iget-object v8, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v8, v8, Ling/galgaev/quran/Q_ListMiX;->bold_italicPerevod:I

    invoke-virtual {v3, v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    goto :goto_0

    .line 273
    :cond_4
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textPerevod:Landroid/widget/TextView;

    iget-object v7, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v7, v7, Ling/galgaev/quran/Q_ListMiX;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {v3, v7, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 275
    :goto_0
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textPerevod:Landroid/widget/TextView;

    iget-object v7, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v7, v7, Ling/galgaev/quran/Q_ListMiX;->intervalPerevod:F

    const/4 v8, 0x0

    invoke-virtual {v3, v8, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 276
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {v3}, Ling/galgaev/quran/Q_ListMiX;->access$400(Ling/galgaev/quran/Q_ListMiX;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 277
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textPerevod:Landroid/widget/TextView;

    sget-object v7, Ling/galgaev/quran/Q_ListMiX;->ssilkaToch:Landroid/view/View$OnTouchListener;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 282
    :cond_5
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    const v7, 0x7f090367

    invoke-virtual {p2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    iput-object v7, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textTafsir:Landroid/widget/TextView;

    .line 283
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v3, v3, Ling/galgaev/quran/Q_ListMiX;->TafsirInCentre:I

    if-ne v3, v2, :cond_6

    .line 284
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textTafsir:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 286
    :cond_6
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textTafsir:Landroid/widget/TextView;

    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v5, v5, Ling/galgaev/quran/Q_ListMiX;->colorTafsir:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 287
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textTafsir:Landroid/widget/TextView;

    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v5, v5, Ling/galgaev/quran/Q_ListMiX;->rzmTafsir:I

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 288
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v5, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v5, v5, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textTafsir:Landroid/widget/TextView;

    iget-object v7, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v7, v7, Ling/galgaev/quran/Q_ListMiX;->shriftTafsir:Landroid/graphics/Typeface;

    iget-object v9, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v9, v9, Ling/galgaev/quran/Q_ListMiX;->bold_italicTafsir:I

    invoke-static {v3, v5, v7, v9}, Ling/galgaev/quran/Q_ListMiX;->access$200(Ling/galgaev/quran/Q_ListMiX;Landroid/widget/TextView;Landroid/graphics/Typeface;I)V

    .line 289
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textTafsir:Landroid/widget/TextView;

    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v5, v5, Ling/galgaev/quran/Q_ListMiX;->intervalTafsir:F

    invoke-virtual {v3, v8, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 291
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {v3}, Ling/galgaev/quran/Q_ListMiX;->access$500(Ling/galgaev/quran/Q_ListMiX;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 292
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textTafsir:Landroid/widget/TextView;

    sget-object v5, Ling/galgaev/quran/Q_ListMiX;->ssilkaToch:Landroid/view/View$OnTouchListener;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 295
    :cond_7
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    const v5, 0x7f09035a

    invoke-virtual {p2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iput-object v5, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textNumber:Landroid/widget/TextView;

    .line 296
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v3, v3, Ling/galgaev/quran/Q_ListMiX;->NumeratorInCentre:I

    if-eqz v3, :cond_9

    .line 297
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textNumber:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout$LayoutParams;

    .line 298
    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v5, v5, Ling/galgaev/quran/Q_ListMiX;->NumeratorInCentre:I

    if-ne v5, v2, :cond_8

    .line 299
    invoke-virtual {v3, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 300
    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v5, v5, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v5, v5, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textNumber:Landroid/widget/TextView;

    const/16 v6, 0x32

    invoke-virtual {v5, v1, v6, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 303
    :cond_8
    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v5, v5, Ling/galgaev/quran/Q_ListMiX;->NumeratorInCentre:I

    if-ne v5, p3, :cond_9

    .line 304
    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 308
    :cond_9
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textNumber:Landroid/widget/TextView;

    iget-object v4, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v4, v4, Ling/galgaev/quran/Q_ListMiX;->colorNum:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 309
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textNumber:Landroid/widget/TextView;

    iget-object v4, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v4, v4, Ling/galgaev/quran/Q_ListMiX;->rzmNum:I

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 310
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v4, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v4, v4, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textNumber:Landroid/widget/TextView;

    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v5, v5, Ling/galgaev/quran/Q_ListMiX;->shriftNum:Landroid/graphics/Typeface;

    iget-object v6, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v6, v6, Ling/galgaev/quran/Q_ListMiX;->bold_italicNumerator:I

    invoke-static {v3, v4, v5, v6}, Ling/galgaev/quran/Q_ListMiX;->access$200(Ling/galgaev/quran/Q_ListMiX;Landroid/widget/TextView;Landroid/graphics/Typeface;I)V

    .line 312
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    invoke-virtual {p2, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_1

    .line 316
    :cond_a
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iput-object v4, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    .line 332
    :goto_1
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->pngVisibility:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_d

    .line 333
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->Aya_pic:Landroid/widget/ImageView;

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 335
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {v3}, Ling/galgaev/quran/Q_ListMiX;->access$600(Ling/galgaev/quran/Q_ListMiX;)Z

    move-result v3

    if-nez v3, :cond_b

    .line 341
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->Aya_pic:Landroid/widget/ImageView;

    iget-object v4, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    add-int/lit8 v5, p1, 0x1

    invoke-static {v4, v5}, Ling/galgaev/quran/Q_ListMiX;->access$700(Ling/galgaev/quran/Q_ListMiX;I)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 344
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->Aya_pic:Landroid/widget/ImageView;

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    goto :goto_2

    .line 349
    :cond_b
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-boolean v3, v3, Ling/galgaev/quran/Q_ListMiX;->isCrutimUp:Z

    if-eqz v3, :cond_c

    .line 351
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->Aya_pic:Landroid/widget/ImageView;

    invoke-virtual {v3, p0}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    goto :goto_2

    .line 354
    :cond_c
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->Aya_pic:Landroid/widget/ImageView;

    iget-object v4, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    add-int/lit8 v5, p1, 0x1

    invoke-static {v4, v5}, Ling/galgaev/quran/Q_ListMiX;->access$700(Ling/galgaev/quran/Q_ListMiX;I)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 360
    :cond_d
    :goto_2
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v3, v3, Ling/galgaev/quran/Q_ListMiX;->ArabVisibility:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    const/16 v4, 0x8

    if-eqz v3, :cond_12

    .line 362
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v5, v3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v5, v5, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    invoke-static {v3, v5, p1}, Ling/galgaev/quran/Q_ListMiX;->access$800(Ling/galgaev/quran/Q_ListMiX;Landroid/view/View;I)V

    .line 364
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {v3}, Ling/galgaev/quran/Q_ListMiX;->access$900(Ling/galgaev/quran/Q_ListMiX;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 366
    iget-object v3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {v3}, Ling/galgaev/quran/Q_ListMiX;->access$1000(Ling/galgaev/quran/Q_ListMiX;)I

    move-result v3

    if-eq v3, v2, :cond_f

    iget-object v2, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {v2}, Ling/galgaev/quran/Q_ListMiX;->access$1000(Ling/galgaev/quran/Q_ListMiX;)I

    move-result v2

    if-ne v2, p3, :cond_e

    goto :goto_3

    .line 369
    :cond_e
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {p3}, Ling/galgaev/quran/Q_ListMiX;->access$1000(Ling/galgaev/quran/Q_ListMiX;)I

    move-result p3

    const/4 v2, 0x3

    if-ne p3, v2, :cond_13

    .line 370
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v2, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v2, v2, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->wordFrame:Lcom/nex3z/flowlayout/FlowLayout;

    invoke-static {p3, v2, p1}, Ling/galgaev/quran/Q_ListMiX;->access$800(Ling/galgaev/quran/Q_ListMiX;Landroid/view/View;I)V

    .line 371
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->words:Ling/galgaev/quran/common/WordByWordTahrir;

    iget-object v2, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v2, v2, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v2, v2, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->wordFrame:Lcom/nex3z/flowlayout/FlowLayout;

    add-int/lit8 v3, p1, 0x1

    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v5, v5, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-virtual {p3, v2, v3, v5}, Ling/galgaev/quran/common/WordByWordTahrir;->setWords(Lcom/nex3z/flowlayout/FlowLayout;II)V

    .line 372
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    invoke-virtual {p3, v4}, Lcom/mta/tehreer/widget/TLabel;->setVisibility(I)V

    goto :goto_4

    .line 367
    :cond_f
    :goto_3
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->wordFrame:Lcom/nex3z/flowlayout/FlowLayout;

    invoke-virtual {p3, v4}, Lcom/nex3z/flowlayout/FlowLayout;->setVisibility(I)V

    .line 368
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    iget-object v2, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v2, v2, Ling/galgaev/quran/Q_ListMiX;->words:Ling/galgaev/quran/common/WordByWordTahrir;

    add-int/lit8 v3, p1, 0x1

    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v5, v5, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-virtual {v2, v3, v5}, Ling/galgaev/quran/common/WordByWordTahrir;->collectSpanAya(II)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    goto :goto_4

    .line 376
    :cond_10
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->wordFrame:Lcom/nex3z/flowlayout/FlowLayout;

    invoke-virtual {p3, v4}, Lcom/nex3z/flowlayout/FlowLayout;->setVisibility(I)V

    .line 377
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->ArabReshape:Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-nez p3, :cond_11

    .line 378
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    iget-object v2, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v2, v2, Ling/galgaev/quran/Q_ListMiX;->Arabic:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    goto :goto_4

    .line 380
    :cond_11
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    iget-object v2, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v2, v2, Ling/galgaev/quran/Q_ListMiX;->Arabic:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-static {v2}, Ling/galgaev/quran/common/KoranResInst;->replaceHarf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    goto :goto_4

    .line 384
    :cond_12
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->wordFrame:Lcom/nex3z/flowlayout/FlowLayout;

    invoke-virtual {p3, v4}, Lcom/nex3z/flowlayout/FlowLayout;->setVisibility(I)V

    .line 385
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textArabic:Lcom/mta/tehreer/widget/TLabel;

    invoke-virtual {p3, v4}, Lcom/mta/tehreer/widget/TLabel;->setVisibility(I)V

    .line 388
    :cond_13
    :goto_4
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->PerevodVisibility:Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_14

    .line 390
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v2, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v2, v2, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textPerevod:Landroid/widget/TextView;

    invoke-static {p3, v2, p1}, Ling/galgaev/quran/Q_ListMiX;->access$800(Ling/galgaev/quran/Q_ListMiX;Landroid/view/View;I)V

    .line 392
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textPerevod:Landroid/widget/TextView;

    iget-object v2, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v2, v2, Ling/galgaev/quran/Q_ListMiX;->RUS:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    .line 396
    :cond_14
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textPerevod:Landroid/widget/TextView;

    invoke-virtual {p3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 400
    :goto_5
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v2, p1, 0x1

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 402
    iget-object v2, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v2, v2, Ling/galgaev/quran/Q_ListMiX;->numeratorDigits:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_15

    .line 403
    iget-object v2, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v2, v2, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v2, v2, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textNumber:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " \u066d "

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->NomerSuri:Ljava/lang/String;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ling/galgaev/quran/Q_ListMiX;->replaceToArabicDigit(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6

    .line 405
    :cond_15
    iget-object v2, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v2, v2, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v2, v2, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textNumber:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v5, v5, Ling/galgaev/quran/Q_ListMiX;->NomerSuri:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ":"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 409
    :goto_6
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->TafsirVisibility:Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_19

    .line 411
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v2, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object v2, v2, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textTafsir:Landroid/widget/TextView;

    invoke-static {p3, v2, p1}, Ling/galgaev/quran/Q_ListMiX;->access$800(Ling/galgaev/quran/Q_ListMiX;Landroid/view/View;I)V

    .line 417
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->Tafsir:[Ljava/lang/String;

    aget-object p3, p3, p1

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    if-lez p3, :cond_18

    .line 420
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textTafsir:Landroid/widget/TextView;

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 424
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {p3}, Ling/galgaev/quran/Q_ListMiX;->access$600(Ling/galgaev/quran/Q_ListMiX;)Z

    move-result p3

    if-nez p3, :cond_16

    .line 427
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textTafsir:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v1, v1, Ling/galgaev/quran/Q_ListMiX;->Tafsir:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    sget-object v2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {p3, v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 432
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textTafsir:Landroid/widget/TextView;

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    goto :goto_7

    .line 437
    :cond_16
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-boolean p3, p3, Ling/galgaev/quran/Q_ListMiX;->isCrutimUp:Z

    if-eqz p3, :cond_17

    .line 439
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textTafsir:Landroid/widget/TextView;

    const-string v0, "..."

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 442
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textTafsir:Landroid/widget/TextView;

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    goto :goto_7

    .line 445
    :cond_17
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textTafsir:Landroid/widget/TextView;

    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v0, v0, Ling/galgaev/quran/Q_ListMiX;->Tafsir:[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    sget-object v1, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {p3, v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    goto :goto_7

    .line 451
    :cond_18
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textTafsir:Landroid/widget/TextView;

    invoke-virtual {p3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    .line 455
    :cond_19
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    iget-object p3, p3, Ling/galgaev/quran/Q_ListMiX$ViewHolder;->textTafsir:Landroid/widget/TextView;

    invoke-virtual {p3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 459
    :goto_7
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-boolean p3, p3, Ling/galgaev/quran/Q_ListMiX;->podkrashivat_chitaemoe:Z

    if-eqz p3, :cond_1a

    .line 460
    iget-object p3, p0, Ling/galgaev/quran/Q_ListMiX$EfficientAdapter;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v0, p3, Ling/galgaev/quran/Q_ListMiX;->holder:Ling/galgaev/quran/Q_ListMiX$ViewHolder;

    invoke-static {p3, v0, p1}, Ling/galgaev/quran/Q_ListMiX;->access$1100(Ling/galgaev/quran/Q_ListMiX;Ling/galgaev/quran/Q_ListMiX$ViewHolder;I)V

    :cond_1a
    return-object p2
.end method
