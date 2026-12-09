.class Ling/galgaev/quran/adapters/NamesPageObjectAdapter$2;
.super Ljava/lang/Object;
.source "NamesPageObjectAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->dobavitImena(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/NamesPageObjectAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/NamesPageObjectAdapter;)V
    .locals 0

    .line 290
    iput-object p1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter$2;->this$0:Ling/galgaev/quran/adapters/NamesPageObjectAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 294
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 295
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter$2;->this$0:Ling/galgaev/quran/adapters/NamesPageObjectAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->access$000(Ling/galgaev/quran/adapters/NamesPageObjectAdapter;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "n_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "raw"

    const-string v2, "ing.galgaev.quran"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 302
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter$2;->this$0:Ling/galgaev/quran/adapters/NamesPageObjectAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->access$000(Ling/galgaev/quran/adapters/NamesPageObjectAdapter;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object p1

    .line 304
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    .line 305
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    :cond_0
    return-void
.end method
