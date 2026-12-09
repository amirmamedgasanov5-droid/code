.class Lcom/mta/tehreer/graphics/Typeface$Finalizable;
.super Ljava/lang/Object;
.source "Typeface.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/graphics/Typeface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Finalizable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mta/tehreer/graphics/Typeface;


# direct methods
.method private constructor <init>(Lcom/mta/tehreer/graphics/Typeface;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/mta/tehreer/graphics/Typeface$Finalizable;->this$0:Lcom/mta/tehreer/graphics/Typeface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mta/tehreer/graphics/Typeface;Lcom/mta/tehreer/graphics/Typeface$1;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/mta/tehreer/graphics/Typeface$Finalizable;-><init>(Lcom/mta/tehreer/graphics/Typeface;)V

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

    .line 58
    :try_start_0
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Typeface$Finalizable;->this$0:Lcom/mta/tehreer/graphics/Typeface;

    invoke-virtual {v0}, Lcom/mta/tehreer/graphics/Typeface;->dispose()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 60
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :catchall_0
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 61
    throw v0
.end method
