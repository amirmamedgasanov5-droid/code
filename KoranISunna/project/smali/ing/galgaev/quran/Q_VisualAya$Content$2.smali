.class Ling/galgaev/quran/Q_VisualAya$Content$2;
.super Ljava/lang/Object;
.source "Q_VisualAya.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_VisualAya$Content;->changeTextColorRealTime(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private colorNewRealTime:I

.field colorValue:I

.field final synthetic this$0:Ling/galgaev/quran/Q_VisualAya$Content;

.field final synthetic val$startColorValue:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_VisualAya$Content;I)V
    .locals 0

    .line 2583
    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content$2;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iput p2, p0, Ling/galgaev/quran/Q_VisualAya$Content$2;->val$startColorValue:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2585
    iget p1, p0, Ling/galgaev/quran/Q_VisualAya$Content$2;->val$startColorValue:I

    iput p1, p0, Ling/galgaev/quran/Q_VisualAya$Content$2;->colorValue:I

    return-void
.end method

.method static synthetic access$2000(Ling/galgaev/quran/Q_VisualAya$Content$2;)I
    .locals 0

    .line 2583
    iget p0, p0, Ling/galgaev/quran/Q_VisualAya$Content$2;->colorNewRealTime:I

    return p0
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 2589
    :try_start_0
    iget v0, p0, Ling/galgaev/quran/Q_VisualAya$Content$2;->colorValue:I

    :goto_0
    const/16 v1, 0x168

    const/4 v2, 0x0

    if-gt v0, v1, :cond_1

    .line 2590
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content$2;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v1, v1, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    iget-boolean v1, v1, Ling/galgaev/quran/Q_VisualAya;->isActivityResumed:Z

    if-nez v1, :cond_0

    .line 2591
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content$2;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v0}, Ling/galgaev/quran/Q_VisualAya$Content;->access$1800(Ling/galgaev/quran/Q_VisualAya$Content;)Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    return-void

    :cond_0
    const/4 v1, 0x3

    new-array v1, v1, [F

    int-to-float v3, v0

    aput v3, v1, v2

    .line 2601
    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya$Content$2;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v2}, Ling/galgaev/quran/Q_VisualAya$Content;->access$300(Ling/galgaev/quran/Q_VisualAya$Content;)F

    move-result v2

    const/4 v3, 0x1

    aput v2, v1, v3

    const/4 v2, 0x2

    iget-object v3, p0, Ling/galgaev/quran/Q_VisualAya$Content$2;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v3}, Ling/galgaev/quran/Q_VisualAya$Content;->access$1900(Ling/galgaev/quran/Q_VisualAya$Content;)F

    move-result v3

    aput v3, v1, v2

    .line 2603
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/Q_VisualAya$Content$2;->colorNewRealTime:I

    .line 2604
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content$2;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iput v0, v1, Ling/galgaev/quran/Q_VisualAya$Content;->nowColor:I

    .line 2606
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0xfa

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->sleep(J)V

    .line 2609
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content$2;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v1, v1, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    new-instance v2, Ling/galgaev/quran/Q_VisualAya$Content$2$1;

    invoke-direct {v2, p0}, Ling/galgaev/quran/Q_VisualAya$Content$2$1;-><init>(Ling/galgaev/quran/Q_VisualAya$Content$2;)V

    invoke-virtual {v1, v2}, Ling/galgaev/quran/Q_VisualAya;->runOnUiThread(Ljava/lang/Runnable;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2622
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content$2;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-virtual {v0, v2}, Ling/galgaev/quran/Q_VisualAya$Content;->changeTextColorRealTime(I)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 2625
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    return-void
.end method
