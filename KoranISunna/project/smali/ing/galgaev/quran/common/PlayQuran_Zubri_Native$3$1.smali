.class Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3$1;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri_Native.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;)V
    .locals 0

    .line 671
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 674
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;

    iget-object v1, v1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$300(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;

    iget-object v2, v2, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget v2, v2, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->inxWord:I

    invoke-static {v0, v1, v2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$400(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;II)V

    .line 675
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3$1;->this$1:Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget v1, v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->inxWord:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->inxWord:I

    return-void
.end method
