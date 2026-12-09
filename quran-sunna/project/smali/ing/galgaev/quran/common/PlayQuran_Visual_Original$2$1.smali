.class Ling/galgaev/quran/common/PlayQuran_Visual_Original$2$1;
.super Ljava/lang/Object;
.source "PlayQuran_Visual_Original.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;)V
    .locals 0

    .line 356
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 359
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$300(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u041d\u0435 \u043c\u043e\u0433\u0443 \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0434\u0430\u043d\u043d\u044b\u0439 \u0410\u044f\u0442"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
