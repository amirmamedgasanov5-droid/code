.class Ling/galgaev/quran/find/QSearchAll$5;
.super Ljava/lang/Object;
.source "QSearchAll.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/find/QSearchAll;->clear()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/find/QSearchAll;

.field final synthetic val$size:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/find/QSearchAll;I)V
    .locals 0

    .line 188
    iput-object p1, p0, Ling/galgaev/quran/find/QSearchAll$5;->this$0:Ling/galgaev/quran/find/QSearchAll;

    iput p2, p0, Ling/galgaev/quran/find/QSearchAll$5;->val$size:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 190
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll$5;->this$0:Ling/galgaev/quran/find/QSearchAll;

    invoke-static {v0}, Ling/galgaev/quran/find/QSearchAll;->access$500(Ling/galgaev/quran/find/QSearchAll;)Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;

    move-result-object v0

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->searchNewQuery()V

    .line 191
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll$5;->this$0:Ling/galgaev/quran/find/QSearchAll;

    invoke-static {v0}, Ling/galgaev/quran/find/QSearchAll;->access$500(Ling/galgaev/quran/find/QSearchAll;)Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;

    move-result-object v0

    iget v1, p0, Ling/galgaev/quran/find/QSearchAll$5;->val$size:I

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->notifyItemRangeRemoved(II)V

    return-void
.end method
