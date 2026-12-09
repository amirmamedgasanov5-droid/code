.class Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$4;
.super Ljava/lang/Object;
.source "KrepostPageObjectAdapter.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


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

    .line 579
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$4;->this$0:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "*****\u041f\u0440\u043e\u0438\u0433\u0440\u044b\u0432\u0430\u043d\u0438\u0435 \u0437\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u043e"

    .line 583
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 584
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$4;->this$0:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->killMediaPlayer()V

    return-void
.end method
