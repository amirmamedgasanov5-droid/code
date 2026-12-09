.class Ling/galgaev/quran/Q_VisualAya$4;
.super Ljava/lang/Object;
.source "Q_VisualAya.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/Q_VisualAya;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_VisualAya;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_VisualAya;)V
    .locals 0

    .line 835
    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya$4;->this$0:Ling/galgaev/quran/Q_VisualAya;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 838
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$4;->this$0:Ling/galgaev/quran/Q_VisualAya;

    iget-object p1, p1, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    invoke-virtual {p1}, Ling/galgaev/quran/saview/SaVideoView;->start()V

    return-void
.end method
