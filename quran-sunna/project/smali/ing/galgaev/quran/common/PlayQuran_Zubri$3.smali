.class Ling/galgaev/quran/common/PlayQuran_Zubri$3;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri;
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

    .line 359
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 365
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$300(Ling/galgaev/quran/common/PlayQuran_Zubri;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 366
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$400(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    goto :goto_0

    :cond_0
    return-void
.end method
