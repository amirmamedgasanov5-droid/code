.class Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync$1;
.super Ljava/lang/Object;
.source "ShowOtherPageObjectAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->onPostExecute(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;)V
    .locals 0

    .line 298
    iput-object p1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync$1;->this$1:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 301
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    check-cast p1, [Ljava/lang/String;

    .line 302
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync$1;->this$1:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;

    iget-object v0, v0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->this$0:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    const/4 v2, 0x1

    aget-object p1, p1, v2

    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync$1;->this$1:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;

    invoke-static {v2}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->access$1400(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;)I

    move-result v2

    invoke-static {v0, v1, p1, v2}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->access$1500(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
