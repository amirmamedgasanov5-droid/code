.class Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$3;
.super Ljava/lang/Object;
.source "KrepostPageObjectAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;)V
    .locals 0

    .line 564
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$3;->this$0:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 568
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$3;->this$0:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->access$300(Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 572
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    check-cast p1, [I

    .line 573
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$3;->this$0:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->playNewPos([I)V

    return-void
.end method
