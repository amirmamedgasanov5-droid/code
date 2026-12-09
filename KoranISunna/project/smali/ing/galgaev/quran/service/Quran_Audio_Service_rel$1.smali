.class Ling/galgaev/quran/service/Quran_Audio_Service_rel$1;
.super Ljava/lang/Object;
.source "Quran_Audio_Service_rel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/service/Quran_Audio_Service_rel;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V
    .locals 0

    .line 238
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$1;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 241
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$1;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$000(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u041d\u0435 \u043c\u043e\u0433\u0443 \u043f\u0440\u043e\u0438\u0433\u0440\u0430\u0442\u044c - \u041d\u0435\u0442 \u041f\u0440\u0430\u0432 \u0414\u043e\u0441\u0442\u0443\u043f\u0430"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
