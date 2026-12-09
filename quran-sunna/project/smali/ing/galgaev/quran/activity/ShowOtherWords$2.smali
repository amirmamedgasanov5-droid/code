.class Ling/galgaev/quran/activity/ShowOtherWords$2;
.super Ljava/lang/Object;
.source "ShowOtherWords.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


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

    .line 407
    iput-object p1, p0, Ling/galgaev/quran/activity/ShowOtherWords$2;->this$0:Ling/galgaev/quran/activity/ShowOtherWords;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 410
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowOtherWords$2;->this$0:Ling/galgaev/quran/activity/ShowOtherWords;

    iget-object p1, p1, Ling/galgaev/quran/activity/ShowOtherWords;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    return-void
.end method
