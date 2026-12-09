.class Ling/galgaev/quran/service/Quran_Audio_Service_rel$5$1;
.super Ljava/lang/Object;
.source "Quran_Audio_Service_rel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;)V
    .locals 0

    .line 1001
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5$1;->this$1:Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1004
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5$1;->this$1:Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$000(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5$1;->this$1:Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;

    iget-object v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$800(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " - \u043d\u0435 \u043c\u043e\u0433\u0443 \u0432\u043e\u0441\u043f\u0440\u043e\u0438\u0437\u0432\u0435\u0441\u0442\u0438 \u0410\u044f\u0442, \u0432\u043e\u0437\u043c\u0436\u043d\u043e \u0431\u0438\u0442\u044b\u0439 \u0444\u0430\u0439\u043b"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1006
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
