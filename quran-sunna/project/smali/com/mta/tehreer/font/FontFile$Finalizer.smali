.class Lcom/mta/tehreer/font/FontFile$Finalizer;
.super Ljava/lang/Object;
.source "FontFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/font/FontFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Finalizer"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mta/tehreer/font/FontFile;


# direct methods
.method private constructor <init>(Lcom/mta/tehreer/font/FontFile;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/mta/tehreer/font/FontFile$Finalizer;->this$0:Lcom/mta/tehreer/font/FontFile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mta/tehreer/font/FontFile;Lcom/mta/tehreer/font/FontFile$1;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/mta/tehreer/font/FontFile$Finalizer;-><init>(Lcom/mta/tehreer/font/FontFile;)V

    return-void
.end method


# virtual methods
.method protected finalize()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 45
    :try_start_0
    iget-object v0, p0, Lcom/mta/tehreer/font/FontFile$Finalizer;->this$0:Lcom/mta/tehreer/font/FontFile;

    invoke-virtual {v0}, Lcom/mta/tehreer/font/FontFile;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :catchall_0
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 48
    throw v0
.end method
