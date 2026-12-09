.class Ling/galgaev/quran/common/PlayQuran_Zubri$9$1;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/common/PlayQuran_Zubri$9;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri$9;)V
    .locals 0

    .line 1003
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Zubri$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1006
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Zubri$9;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Zubri$9;

    iget-object v1, v1, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1800(Ling/galgaev/quran/common/PlayQuran_Zubri;)I

    move-result v1

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Zubri$9;

    iget-object v2, v2, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget v2, v2, Ling/galgaev/quran/common/PlayQuran_Zubri;->inxWord:I

    invoke-interface {v0, v1, v2}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->setWordIndx(II)V

    .line 1007
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Zubri$9;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Zubri$9;

    iget-object v1, v1, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1800(Ling/galgaev/quran/common/PlayQuran_Zubri;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Zubri$9;

    iget-object v2, v2, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget v2, v2, Ling/galgaev/quran/common/PlayQuran_Zubri;->inxWord:I

    invoke-static {v0, v1, v2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2200(Ling/galgaev/quran/common/PlayQuran_Zubri;II)V

    .line 1008
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$9$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Zubri$9;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri$9;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget v1, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->inxWord:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->inxWord:I

    return-void
.end method
