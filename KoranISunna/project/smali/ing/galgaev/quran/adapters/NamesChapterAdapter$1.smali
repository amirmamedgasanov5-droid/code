.class Ling/galgaev/quran/adapters/NamesChapterAdapter$1;
.super Ljava/lang/Object;
.source "NamesChapterAdapter.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/NamesChapterAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/NamesChapterAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/NamesChapterAdapter;)V
    .locals 0

    .line 132
    iput-object p1, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$1;->this$0:Ling/galgaev/quran/adapters/NamesChapterAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 135
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->reset()V

    .line 136
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V

    return-void
.end method
