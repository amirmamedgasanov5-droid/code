.class Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;
.super Landroid/os/AsyncTask;
.source "ShowOtherPageObjectAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReadTextAsync"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/Integer;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field el:Ling/galgaev/quran/objects/SOElement;

.field private inxTxtInList:I

.field private linBox:Landroid/widget/LinearLayout;

.field private posPage:I

.field final synthetic this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;Landroid/widget/LinearLayout;II)V
    .locals 0

    .line 210
    iput-object p1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 211
    iput-object p2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->linBox:Landroid/widget/LinearLayout;

    .line 212
    iput p3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->posPage:I

    .line 213
    iput p4, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->inxTxtInList:I

    return-void
.end method

.method static synthetic access$1400(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;)I
    .locals 0

    .line 205
    iget p0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->posPage:I

    return p0
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 205
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->doInBackground([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 226
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    iget-boolean v0, v0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->isClosingActivity:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 229
    :cond_0
    new-instance v0, Ling/galgaev/quran/objects/SOElement;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->access$000(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v3, p1, v2

    invoke-direct {v0, v1, v3}, Ling/galgaev/quran/objects/SOElement;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    .line 231
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/SOElement;->isPerevod()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 232
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->access$100(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/SOElement;->setVisible(Z)V

    .line 233
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->access$200(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)I

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/SOElement;->setSize(I)V

    .line 234
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->access$300(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)I

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/SOElement;->setColor(I)V

    .line 235
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->access$400(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)F

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/SOElement;->setInterval(F)V

    .line 236
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->access$500(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/SOElement;->setShrift(Landroid/graphics/Typeface;)V

    goto :goto_1

    .line 237
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/SOElement;->isTafsir()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 238
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->access$600(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/SOElement;->setVisible(Z)V

    .line 239
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->access$700(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)I

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/SOElement;->setSize(I)V

    .line 240
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->access$800(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)I

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/SOElement;->setColor(I)V

    .line 241
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->access$900(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)F

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/SOElement;->setInterval(F)V

    .line 242
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/SOElement;->isArabicText()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->access$1000(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)Landroid/graphics/Typeface;

    move-result-object v1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->access$1100(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)Landroid/graphics/Typeface;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/SOElement;->setShrift(Landroid/graphics/Typeface;)V

    .line 245
    :cond_3
    :goto_1
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    aget-object v1, p1, v2

    iget v3, v0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->nomerSuri:I

    invoke-static {v0, v1, v3}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->access$1200(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 246
    iget v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->posPage:I

    aget-object v0, v0, v1

    .line 248
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    invoke-virtual {v1, v0}, Ling/galgaev/quran/objects/SOElement;->setText(Ljava/lang/String;)V

    .line 250
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->posPage:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u0421\u043e\u0431\u0438\u0440\u0430\u044e \u0442\u0435\u043a\u0441\u0442 - "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p1, p1, v2

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "myLogs"

    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method protected onCancelled()V
    .locals 0

    .line 218
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 205
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 4

    .line 269
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    iget-boolean v0, v0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->isClosingActivity:Z

    if-nez v0, :cond_2

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x3

    if-ge p1, v0, :cond_0

    goto/16 :goto_1

    .line 272
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/SOElement;->isVisible()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 274
    iget-object p1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->access$1300(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0c00f4

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f090376

    .line 276
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 277
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/SOElement;->getTextKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 279
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/SOElement;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f090374

    .line 281
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 282
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/SOElement;->getTextKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 284
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/SOElement;->getSize()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 285
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/SOElement;->getColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v1, 0x0

    .line 286
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/SOElement;->getInterval()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 287
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 289
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/SOElement;->getShrift()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 290
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/SOElement;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f090187

    .line 293
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 294
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/SOElement;->isNoMail()Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x8

    .line 295
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 297
    iget-object v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    invoke-virtual {v3}, Ling/galgaev/quran/objects/SOElement;->getMailTo()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget-object v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->el:Ling/galgaev/quran/objects/SOElement;

    invoke-virtual {v3}, Ling/galgaev/quran/objects/SOElement;->getMailWhatText()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 298
    new-instance v1, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync$1;-><init>(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 307
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->linBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_2
    :goto_1
    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Integer;)V
    .locals 0

    return-void
.end method

.method protected bridge synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .line 205
    check-cast p1, [Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->onProgressUpdate([Ljava/lang/Integer;)V

    return-void
.end method
