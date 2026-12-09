.class Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$3;
.super Ljava/lang/Object;
.source "PapperAyaPageObjectAdapter.java"

# interfaces
.implements Lokhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->okHttp(Ljava/lang/String;Ljava/lang/String;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

.field final synthetic val$pathToFile:Ljava/lang/String;

.field final synthetic val$position:I

.field final synthetic val$revPos:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;Ljava/lang/String;II)V
    .locals 0

    .line 524
    iput-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$3;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    iput-object p2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$3;->val$pathToFile:Ljava/lang/String;

    iput p3, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$3;->val$position:I

    iput p4, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$3;->val$revPos:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 0

    .line 526
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 530
    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 533
    new-instance p1, Ljava/io/FileOutputStream;

    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$3;->val$pathToFile:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 534
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p2

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/FileOutputStream;->write([B)V

    .line 535
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    .line 536
    iget-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$3;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    iget p2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$3;->val$position:I

    iget v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$3;->val$revPos:I

    invoke-virtual {p1, p2, v0}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->refreshPage(II)V

    return-void

    .line 531
    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to download file: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
