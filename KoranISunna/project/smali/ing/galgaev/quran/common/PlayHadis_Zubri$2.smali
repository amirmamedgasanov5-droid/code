.class Ling/galgaev/quran/common/PlayHadis_Zubri$2;
.super Ljava/lang/Object;
.source "PlayHadis_Zubri.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayHadis_Zubri;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayHadis_Zubri;)V
    .locals 0

    .line 290
    iput-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$2;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 293
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$2;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-virtual {p1}, Ling/galgaev/quran/common/PlayHadis_Zubri;->releaseMP()V

    return-void
.end method
