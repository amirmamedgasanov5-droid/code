.class Ling/galgaev/quran/common/PlayQuran_Zubri$8;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri;->playAYA_superPWR(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

.field final synthetic val$plAya:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri;I)V
    .locals 0

    .line 813
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$8;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$8;->val$plAya:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 817
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "1111 PLAY \u0414\u043b\u0438\u043d\u043d\u0430  - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$8;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1100(Ling/galgaev/quran/common/PlayQuran_Zubri;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " dur field "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$8;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1300(Ling/galgaev/quran/common/PlayQuran_Zubri;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 820
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$8;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1400(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    .line 823
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$8;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$8;->val$plAya:I

    invoke-interface {v0, v1}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->setPlayingAyaNow(I)V

    .line 827
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$8;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$8;->val$plAya:I

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1500(Ling/galgaev/quran/common/PlayQuran_Zubri;I)V

    .line 830
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$8;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v1, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->words:[Ljava/lang/String;

    iput-object v1, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->lastWords:[Ljava/lang/String;

    .line 832
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$8;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1600(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    .line 835
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$8;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1700(Ling/galgaev/quran/common/PlayQuran_Zubri;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 836
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$8;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1800(Ling/galgaev/quran/common/PlayQuran_Zubri;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1900(Ling/galgaev/quran/common/PlayQuran_Zubri;I)V

    :cond_0
    return-void
.end method
