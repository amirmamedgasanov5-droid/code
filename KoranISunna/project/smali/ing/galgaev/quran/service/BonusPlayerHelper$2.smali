.class Ling/galgaev/quran/service/BonusPlayerHelper$2;
.super Ljava/lang/Object;
.source "BonusPlayerHelper.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/BonusPlayerHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/BonusPlayerHelper;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/BonusPlayerHelper;)V
    .locals 0

    .line 241
    iput-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper$2;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 4

    .line 244
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper$2;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-static {p1}, Ling/galgaev/quran/service/BonusPlayerHelper;->access$100(Ling/galgaev/quran/service/BonusPlayerHelper;)I

    move-result p1

    if-nez p1, :cond_0

    .line 245
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper$2;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-virtual {p1}, Ling/galgaev/quran/service/BonusPlayerHelper;->statePAUSE()V

    .line 246
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper$2;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-static {p1}, Ling/galgaev/quran/service/BonusPlayerHelper;->access$000(Ling/galgaev/quran/service/BonusPlayerHelper;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/service/BonusPlayerService;

    invoke-virtual {p1}, Ling/galgaev/quran/service/BonusPlayerService;->sendNotif()V

    .line 249
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper$2;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-static {p1}, Ling/galgaev/quran/service/BonusPlayerHelper;->access$100(Ling/galgaev/quran/service/BonusPlayerHelper;)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 251
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper$2;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-static {p1}, Ling/galgaev/quran/service/BonusPlayerHelper;->access$200(Ling/galgaev/quran/service/BonusPlayerHelper;)Landroid/media/MediaPlayer;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 253
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper$2;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    iget v0, p1, Ling/galgaev/quran/service/BonusPlayerHelper;->mPos:I

    iget-object v1, p0, Ling/galgaev/quran/service/BonusPlayerHelper$2;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    iget-object v1, v1, Ling/galgaev/quran/service/BonusPlayerHelper;->mlocalPath:Ljava/lang/String;

    iget-object v2, p0, Ling/galgaev/quran/service/BonusPlayerHelper$2;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    iget-object v2, v2, Ling/galgaev/quran/service/BonusPlayerHelper;->mFileName:Ljava/lang/String;

    iget-object v3, p0, Ling/galgaev/quran/service/BonusPlayerHelper$2;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    iget-object v3, v3, Ling/galgaev/quran/service/BonusPlayerHelper;->mInetURL:Ljava/lang/String;

    invoke-virtual {p1, v0, v1, v2, v3}, Ling/galgaev/quran/service/BonusPlayerHelper;->playAudioFile(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method
