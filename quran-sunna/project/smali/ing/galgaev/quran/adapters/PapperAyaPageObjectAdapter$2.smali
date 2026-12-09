.class Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$2;
.super Ljava/lang/Object;
.source "PapperAyaPageObjectAdapter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->inetCheck_download(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

.field final synthetic val$revPos:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;I)V
    .locals 0

    .line 354
    iput-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$2;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    iput p2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$2;->val$revPos:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 357
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$2;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->access$000(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u044b "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$2;->val$revPos:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u043d\u0435\u0442 \u043d\u0430 SD\n\u0438 \u043d\u0435\u0442 \u0418\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430 (\u0441\u043a\u0430\u0447\u0430\u0442\u044c)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 358
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
