.class public Lcom/example/android/common/logger/LogWrapper;
.super Ljava/lang/Object;
.source "LogWrapper.java"

# interfaces
.implements Lcom/example/android/common/logger/LogNode;


# instance fields
.field private mNext:Lcom/example/android/common/logger/LogNode;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getNext()Lcom/example/android/common/logger/LogNode;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/example/android/common/logger/LogWrapper;->mNext:Lcom/example/android/common/logger/LogNode;

    return-object v0
.end method

.method public println(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    if-nez p3, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    move-object v0, p3

    :goto_0
    if-eqz p4, :cond_1

    .line 63
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\n"

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 68
    :cond_1
    invoke-static {p1, p2, v0}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    .line 71
    iget-object v0, p0, Lcom/example/android/common/logger/LogWrapper;->mNext:Lcom/example/android/common/logger/LogNode;

    if-eqz v0, :cond_2

    .line 72
    invoke-interface {v0, p1, p2, p3, p4}, Lcom/example/android/common/logger/LogNode;->println(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    return-void
.end method

.method public setNext(Lcom/example/android/common/logger/LogNode;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/example/android/common/logger/LogWrapper;->mNext:Lcom/example/android/common/logger/LogNode;

    return-void
.end method
