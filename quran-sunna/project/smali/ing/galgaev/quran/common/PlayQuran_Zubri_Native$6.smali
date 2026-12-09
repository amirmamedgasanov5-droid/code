.class Ling/galgaev/quran/common/PlayQuran_Zubri_Native$6;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri_Native.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri_Native;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 1370
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$6;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1372
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$6;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$1300(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    .line 1374
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$6;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$300(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$1400(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)V

    return-void
.end method
