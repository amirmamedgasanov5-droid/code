.class Lcom/example/android/common/logger/LogView$1;
.super Ljava/lang/Object;
.source "LogView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/android/common/logger/LogView;->println(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/example/android/common/logger/LogView;

.field final synthetic val$outputBuilder:Ljava/lang/StringBuilder;


# direct methods
.method constructor <init>(Lcom/example/android/common/logger/LogView;Ljava/lang/StringBuilder;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/example/android/common/logger/LogView$1;->this$0:Lcom/example/android/common/logger/LogView;

    iput-object p2, p0, Lcom/example/android/common/logger/LogView$1;->val$outputBuilder:Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/example/android/common/logger/LogView$1;->this$0:Lcom/example/android/common/logger/LogView;

    iget-object v1, p0, Lcom/example/android/common/logger/LogView$1;->val$outputBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/example/android/common/logger/LogView;->appendToLog(Ljava/lang/String;)V

    return-void
.end method
