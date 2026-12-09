.class Ling/galgaev/quran/find/QSearchAll$4;
.super Ljava/lang/Object;
.source "QSearchAll.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/find/QSearchAll;->refreshRV()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/find/QSearchAll;


# direct methods
.method constructor <init>(Ling/galgaev/quran/find/QSearchAll;)V
    .locals 0

    .line 172
    iput-object p1, p0, Ling/galgaev/quran/find/QSearchAll$4;->this$0:Ling/galgaev/quran/find/QSearchAll;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 174
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll$4;->this$0:Ling/galgaev/quran/find/QSearchAll;

    iget-object v0, v0, Ling/galgaev/quran/find/QSearchAll;->tvKolFaindov:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/find/QSearchAll$4;->this$0:Ling/galgaev/quran/find/QSearchAll;

    invoke-static {v2}, Ling/galgaev/quran/find/QSearchAll;->access$400(Ling/galgaev/quran/find/QSearchAll;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u043a\u043d\u0438\u0433\u0430\u0445 \u0438\u0449\u0443 - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/find/QSearchAll$4;->this$0:Ling/galgaev/quran/find/QSearchAll;

    iget v2, v2, Ling/galgaev/quran/find/QSearchAll;->chetNaidennogo:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 175
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll$4;->this$0:Ling/galgaev/quran/find/QSearchAll;

    invoke-static {v0}, Ling/galgaev/quran/find/QSearchAll;->access$500(Ling/galgaev/quran/find/QSearchAll;)Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll$4;->this$0:Ling/galgaev/quran/find/QSearchAll;

    iget-object v1, v1, Ling/galgaev/quran/find/QSearchAll;->sborFaindsovForList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->notifyItemInserted(I)V

    return-void
.end method
