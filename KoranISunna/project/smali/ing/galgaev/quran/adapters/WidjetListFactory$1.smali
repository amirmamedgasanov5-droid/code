.class Ling/galgaev/quran/adapters/WidjetListFactory$1;
.super Ljava/lang/Object;
.source "WidjetListFactory.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/WidjetListFactory;->setAskars(Landroid/widget/RemoteViews;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/WidjetListFactory;

.field final synthetic val$starsNums:[I


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/WidjetListFactory;[I)V
    .locals 0

    .line 179
    iput-object p1, p0, Ling/galgaev/quran/adapters/WidjetListFactory$1;->this$0:Ling/galgaev/quran/adapters/WidjetListFactory;

    iput-object p2, p0, Ling/galgaev/quran/adapters/WidjetListFactory$1;->val$starsNums:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 182
    iget-object v0, p0, Ling/galgaev/quran/adapters/WidjetListFactory$1;->this$0:Ling/galgaev/quran/adapters/WidjetListFactory;

    const/4 v1, 0x1

    iput-boolean v1, v0, Ling/galgaev/quran/adapters/WidjetListFactory;->isAzkarThreadStarted:Z

    const-string v0, "myLogs"

    const-string v2, "\u0417\u0430\u0448\u0435\u043b \u0432 \u043f\u043e\u0442\u043e\u043a "

    .line 183
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 185
    :try_start_0
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x1f4

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/TimeUnit;->sleep(J)V

    .line 187
    iget-object v3, p0, Ling/galgaev/quran/adapters/WidjetListFactory$1;->this$0:Ling/galgaev/quran/adapters/WidjetListFactory;

    iget v3, v3, Ling/galgaev/quran/adapters/WidjetListFactory;->nextAzkarNum:I

    iget-object v4, p0, Ling/galgaev/quran/adapters/WidjetListFactory$1;->val$starsNums:[I

    array-length v4, v4

    sub-int/2addr v4, v1

    if-ge v3, v4, :cond_0

    .line 188
    iget-object v3, p0, Ling/galgaev/quran/adapters/WidjetListFactory$1;->this$0:Ling/galgaev/quran/adapters/WidjetListFactory;

    iget v4, v3, Ling/galgaev/quran/adapters/WidjetListFactory;->nextAzkarNum:I

    add-int/2addr v4, v1

    iput v4, v3, Ling/galgaev/quran/adapters/WidjetListFactory;->nextAzkarNum:I

    goto :goto_0

    .line 190
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/adapters/WidjetListFactory$1;->this$0:Ling/galgaev/quran/adapters/WidjetListFactory;

    iput v2, v1, Ling/galgaev/quran/adapters/WidjetListFactory;->nextAzkarNum:I

    .line 192
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NOW \u0410\u0437\u043a\u0430\u0440 \u043d\u043e\u043c\u0435\u0440 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/adapters/WidjetListFactory$1;->this$0:Ling/galgaev/quran/adapters/WidjetListFactory;

    iget v3, v3, Ling/galgaev/quran/adapters/WidjetListFactory;->nextAzkarNum:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 194
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 196
    :goto_1
    iget-object v0, p0, Ling/galgaev/quran/adapters/WidjetListFactory$1;->this$0:Ling/galgaev/quran/adapters/WidjetListFactory;

    iput-boolean v2, v0, Ling/galgaev/quran/adapters/WidjetListFactory;->isAzkarThreadStarted:Z

    return-void
.end method
