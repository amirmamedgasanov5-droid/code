.class Ling/galgaev/quran/common/PlayQuran_Zubri_Native$16;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri_Native.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->bottomStateUIpotok(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

.field final synthetic val$setState:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)V
    .locals 0

    .line 1896
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$16;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$16;->val$setState:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1900
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$16;->val$setState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 1901
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$16;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->stateStop()V

    .line 1902
    :cond_0
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$16;->val$setState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 1903
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$16;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$1900(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    :cond_1
    return-void
.end method
