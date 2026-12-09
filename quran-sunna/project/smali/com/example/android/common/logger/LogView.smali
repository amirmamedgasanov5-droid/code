.class public Lcom/example/android/common/logger/LogView;
.super Landroid/widget/TextView;
.source "LogView.java"

# interfaces
.implements Lcom/example/android/common/logger/LogNode;


# instance fields
.field mNext:Lcom/example/android/common/logger/LogNode;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private appendIfNotNull(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;
    .locals 1

    if-eqz p2, :cond_1

    .line 127
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const-string p3, ""

    .line 131
    :cond_0
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    return-object p1
.end method


# virtual methods
.method public appendToLog(Ljava/lang/String;)V
    .locals 2

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/example/android/common/logger/LogView;->append(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public getNext()Lcom/example/android/common/logger/LogNode;
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/example/android/common/logger/LogView;->mNext:Lcom/example/android/common/logger/LogNode;

    return-object v0
.end method

.method public println(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 4

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    move-object v1, v0

    goto :goto_0

    :pswitch_0
    const-string v1, "ASSERT"

    goto :goto_0

    :pswitch_1
    const-string v1, "ERROR"

    goto :goto_0

    :pswitch_2
    const-string v1, "WARN"

    goto :goto_0

    :pswitch_3
    const-string v1, "INFO"

    goto :goto_0

    :pswitch_4
    const-string v1, "DEBUG"

    goto :goto_0

    :pswitch_5
    const-string v1, "VERBOSE"

    :goto_0
    if-eqz p4, :cond_0

    .line 80
    invoke-static {p4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    .line 85
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\t"

    .line 88
    invoke-direct {p0, v2, v1, v3}, Lcom/example/android/common/logger/LogView;->appendIfNotNull(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    invoke-direct {p0, v2, p2, v3}, Lcom/example/android/common/logger/LogView;->appendIfNotNull(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    invoke-direct {p0, v2, p3, v3}, Lcom/example/android/common/logger/LogView;->appendIfNotNull(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    invoke-direct {p0, v2, v0, v3}, Lcom/example/android/common/logger/LogView;->appendIfNotNull(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    invoke-virtual {p0}, Lcom/example/android/common/logger/LogView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lcom/example/android/common/logger/LogView$1;

    invoke-direct {v3, p0, v2}, Lcom/example/android/common/logger/LogView$1;-><init>(Lcom/example/android/common/logger/LogView;Ljava/lang/StringBuilder;)V

    invoke-direct {v1, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 103
    iget-object v0, p0, Lcom/example/android/common/logger/LogView;->mNext:Lcom/example/android/common/logger/LogNode;

    if-eqz v0, :cond_1

    .line 104
    invoke-interface {v0, p1, p2, p3, p4}, Lcom/example/android/common/logger/LogNode;->println(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setNext(Lcom/example/android/common/logger/LogNode;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/example/android/common/logger/LogView;->mNext:Lcom/example/android/common/logger/LogNode;

    return-void
.end method
