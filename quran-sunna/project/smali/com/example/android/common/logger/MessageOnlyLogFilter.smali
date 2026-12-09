.class public Lcom/example/android/common/logger/MessageOnlyLogFilter;
.super Ljava/lang/Object;
.source "MessageOnlyLogFilter.java"

# interfaces
.implements Lcom/example/android/common/logger/LogNode;


# instance fields
.field mNext:Lcom/example/android/common/logger/LogNode;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/example/android/common/logger/LogNode;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/example/android/common/logger/MessageOnlyLogFilter;->mNext:Lcom/example/android/common/logger/LogNode;

    return-void
.end method


# virtual methods
.method public getNext()Lcom/example/android/common/logger/LogNode;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/example/android/common/logger/MessageOnlyLogFilter;->mNext:Lcom/example/android/common/logger/LogNode;

    return-object v0
.end method

.method public println(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 41
    iget-object p1, p0, Lcom/example/android/common/logger/MessageOnlyLogFilter;->mNext:Lcom/example/android/common/logger/LogNode;

    if-eqz p1, :cond_0

    .line 42
    invoke-virtual {p0}, Lcom/example/android/common/logger/MessageOnlyLogFilter;->getNext()Lcom/example/android/common/logger/LogNode;

    move-result-object p1

    const/4 p2, -0x1

    const/4 p4, 0x0

    invoke-interface {p1, p2, p4, p3, p4}, Lcom/example/android/common/logger/LogNode;->println(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public setNext(Lcom/example/android/common/logger/LogNode;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/example/android/common/logger/MessageOnlyLogFilter;->mNext:Lcom/example/android/common/logger/LogNode;

    return-void
.end method
