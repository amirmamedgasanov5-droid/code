.class Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;
.super Landroid/os/AsyncTask;
.source "PapperAyaPageObjectAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BitmapWorkerTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Integer;",
        "Ljava/lang/Void;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field private final imageViewReference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/ImageView;",
            ">;"
        }
    .end annotation
.end field

.field private position:I

.field private revPos:I

.field final synthetic this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;Landroid/widget/ImageView;I)V
    .locals 0

    .line 576
    iput-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 572
    iput p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->revPos:I

    .line 578
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->imageViewReference:Ljava/lang/ref/WeakReference;

    .line 579
    iput p3, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->position:I

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Integer;)Landroid/graphics/Bitmap;
    .locals 5

    const/4 v0, 0x0

    .line 585
    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->revPos:I

    .line 586
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->vaiPNGdir:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->revPos:I

    invoke-static {v1}, Ling/galgaev/quran/service/PNG_Paper_Service;->makeFileName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 588
    invoke-static {}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->access$100()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 589
    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->access$200(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;)I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-static {v2}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->access$200(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;)I

    move-result v2

    const/4 v4, 0x6

    if-ne v2, v4, :cond_1

    const/4 v0, 0x1

    :cond_1
    or-int/2addr v0, v1

    if-eqz v0, :cond_2

    .line 590
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->access$300(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;)I

    move-result v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->access$400(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;)I

    move-result v1

    invoke-static {p1, v0, v1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->decodeSampledBitmapFromResource(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->invertColor(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 592
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->access$300(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;)I

    move-result v1

    iget-object v2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-static {v2}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->access$400(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;)I

    move-result v2

    invoke-static {p1, v1, v2}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->decodeSampledBitmapFromResource(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->invert(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 594
    :cond_3
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->access$300(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;)I

    move-result v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->access$400(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;)I

    move-result v1

    invoke-static {p1, v0, v1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->decodeSampledBitmapFromResource(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 570
    check-cast p1, [Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->doInBackground([Ljava/lang/Integer;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .locals 3

    .line 602
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->imageViewReference:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_3

    if-eqz p1, :cond_3

    .line 603
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 605
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  Bitmap hight "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 607
    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->access$502(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;I)I

    if-eqz v0, :cond_3

    .line 611
    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->access$200(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->access$200(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;)I

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_2

    .line 612
    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x13

    if-lt v1, v2, :cond_1

    .line 613
    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-static {v1, p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->access$600(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 615
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-static {v1, p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->access$700(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;Landroid/graphics/Bitmap;)V

    .line 618
    :cond_2
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 623
    :try_start_0
    iget-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    iget-object p1, p1, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "progressPage"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->position:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ling/galgaev/quran/Q_PaperPage$Content;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    if-eqz p1, :cond_3

    const/16 v0, 0x8

    .line 625
    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 627
    :catch_0
    iget-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->notifyDataSetChanged()V

    :cond_3
    :goto_1
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 570
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method
