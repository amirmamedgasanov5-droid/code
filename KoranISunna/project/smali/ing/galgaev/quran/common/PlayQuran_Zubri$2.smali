.class Ling/galgaev/quran/common/PlayQuran_Zubri$2;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri;->alterNativePlayerInit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 330
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 335
    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->sleep(J)V

    .line 336
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$100(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    .line 339
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 341
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 343
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    new-instance v1, Ljava/lang/Thread;

    iget-object v2, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mRunCheckStatus:Ljava/lang/Runnable;

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-static {v0, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$202(Ling/galgaev/quran/common/PlayQuran_Zubri;Ljava/lang/Thread;)Ljava/lang/Thread;

    .line 344
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$200(Ling/galgaev/quran/common/PlayQuran_Zubri;)Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
