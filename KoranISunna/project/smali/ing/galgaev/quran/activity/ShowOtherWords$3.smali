.class Ling/galgaev/quran/activity/ShowOtherWords$3;
.super Ljava/lang/Object;
.source "ShowOtherWords.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/ShowOtherWords;->startMediaPlayer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/ShowOtherWords;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/ShowOtherWords;)V
    .locals 0

    .line 414
    iput-object p1, p0, Ling/galgaev/quran/activity/ShowOtherWords$3;->this$0:Ling/galgaev/quran/activity/ShowOtherWords;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 418
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowOtherWords$3;->this$0:Ling/galgaev/quran/activity/ShowOtherWords;

    iget-object p1, p1, Ling/galgaev/quran/activity/ShowOtherWords;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->reset()V

    .line 419
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowOtherWords$3;->this$0:Ling/galgaev/quran/activity/ShowOtherWords;

    iget-object p1, p1, Ling/galgaev/quran/activity/ShowOtherWords;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V

    .line 420
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowOtherWords$3;->this$0:Ling/galgaev/quran/activity/ShowOtherWords;

    const/4 v0, 0x0

    iput-object v0, p1, Ling/galgaev/quran/activity/ShowOtherWords;->mediaPlayer:Landroid/media/MediaPlayer;

    return-void
.end method
