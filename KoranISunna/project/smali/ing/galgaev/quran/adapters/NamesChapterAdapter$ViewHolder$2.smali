.class Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder$2;
.super Ljava/lang/Object;
.source "NamesChapterAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;)V
    .locals 0

    .line 112
    iput-object p1, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 4

    .line 117
    iget-object p1, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/NamesChapterAdapter;

    iget-object p1, p1, Ling/galgaev/quran/adapters/NamesChapterAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "n_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;

    invoke-virtual {v1}, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->getLayoutPosition()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "raw"

    const-string v3, "ing.galgaev.quran"

    invoke-virtual {p1, v0, v1, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 120
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/NamesChapterAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object p1

    .line 122
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    .line 123
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 125
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/NamesChapterAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/NamesChapterAdapter;->access$000(Ling/galgaev/quran/adapters/NamesChapterAdapter;)Landroid/media/MediaPlayer$OnCompletionListener;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    return v2
.end method
