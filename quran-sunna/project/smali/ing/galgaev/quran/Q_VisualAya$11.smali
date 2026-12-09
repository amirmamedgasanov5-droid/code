.class Ling/galgaev/quran/Q_VisualAya$11;
.super Ljava/lang/Object;
.source "Q_VisualAya.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/Q_VisualAya;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_VisualAya;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_VisualAya;)V
    .locals 0

    .line 1522
    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya$11;->this$0:Ling/galgaev/quran/Q_VisualAya;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1526
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$11;->this$0:Ling/galgaev/quran/Q_VisualAya;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya$Content;->relLayoutText:Landroid/widget/RelativeLayout;

    .line 1528
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1529
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1530
    invoke-virtual {v0, v2}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 1545
    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya$11;->this$0:Ling/galgaev/quran/Q_VisualAya;

    invoke-static {v2}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "share_image.png"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1546
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 1547
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1548
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x64

    invoke-virtual {v1, v3, v4, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 1549
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 1550
    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1552
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    const/4 v0, 0x0

    .line 1555
    :goto_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "android.intent.action.SEND"

    .line 1556
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1557
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ling/galgaev/quran/Q_VisualAya$11;->this$0:Ling/galgaev/quran/Q_VisualAya;

    invoke-static {v3}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v3

    invoke-virtual {v3}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Ling/galgaev/quran/Q_VisualAya$11;->this$0:Ling/galgaev/quran/Q_VisualAya;

    iget v4, v4, Ling/galgaev/quran/Q_VisualAya;->nomerSuri:I

    add-int/lit8 v4, v4, -0x1

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/Q_VisualAya$11;->this$0:Ling/galgaev/quran/Q_VisualAya;

    iget v3, v3, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android.intent.extra.TEXT"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "android.intent.extra.STREAM"

    .line 1559
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v0, "image/*"

    .line 1560
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1561
    new-instance v0, Landroid/os/StrictMode$VmPolicy$Builder;

    invoke-direct {v0}, Landroid/os/StrictMode$VmPolicy$Builder;-><init>()V

    .line 1562
    invoke-virtual {v0}, Landroid/os/StrictMode$VmPolicy$Builder;->build()Landroid/os/StrictMode$VmPolicy;

    move-result-object v0

    invoke-static {v0}, Landroid/os/StrictMode;->setVmPolicy(Landroid/os/StrictMode$VmPolicy;)V

    .line 1563
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$11;->this$0:Ling/galgaev/quran/Q_VisualAya;

    const-string v2, "\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f - \u0421\u043a\u0440\u0438\u043d\u0448\u043e\u0442"

    invoke-static {v1, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/Q_VisualAya;->startActivity(Landroid/content/Intent;)V

    .line 1566
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$11;->this$0:Ling/galgaev/quran/Q_VisualAya;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v0}, Ling/galgaev/quran/Q_VisualAya$Content;->access$700(Ling/galgaev/quran/Q_VisualAya$Content;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$11;->this$0:Ling/galgaev/quran/Q_VisualAya;

    iget-object v1, v1, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v1}, Ling/galgaev/quran/Q_VisualAya$Content;->access$800(Ling/galgaev/quran/Q_VisualAya$Content;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 1567
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$11;->this$0:Ling/galgaev/quran/Q_VisualAya;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya$Content;->relLayoutText:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$11;->this$0:Ling/galgaev/quran/Q_VisualAya;

    iget-object v1, v1, Ling/galgaev/quran/Q_VisualAya;->tS:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method
