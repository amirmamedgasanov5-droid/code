.class Lcom/mta/tehreer/layout/LineResolver$1;
.super Ljava/lang/Object;
.source "LineResolver.java"

# interfaces
.implements Lcom/mta/tehreer/internal/layout/ParagraphCollection$RunConsumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mta/tehreer/layout/LineResolver;->createSimpleLine(II)Lcom/mta/tehreer/layout/ComposedLine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mta/tehreer/layout/LineResolver;

.field final synthetic val$runList:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/mta/tehreer/layout/LineResolver;Ljava/util/List;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/mta/tehreer/layout/LineResolver$1;->this$0:Lcom/mta/tehreer/layout/LineResolver;

    iput-object p2, p0, Lcom/mta/tehreer/layout/LineResolver$1;->val$runList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Lcom/mta/tehreer/unicode/BidiRun;)V
    .locals 3

    .line 128
    iget v0, p1, Lcom/mta/tehreer/unicode/BidiRun;->charStart:I

    .line 129
    iget p1, p1, Lcom/mta/tehreer/unicode/BidiRun;->charEnd:I

    .line 131
    iget-object v1, p0, Lcom/mta/tehreer/layout/LineResolver$1;->this$0:Lcom/mta/tehreer/layout/LineResolver;

    iget-object v2, p0, Lcom/mta/tehreer/layout/LineResolver$1;->val$runList:Ljava/util/List;

    invoke-static {v1, v0, p1, v2}, Lcom/mta/tehreer/layout/LineResolver;->access$000(Lcom/mta/tehreer/layout/LineResolver;IILjava/util/List;)V

    return-void
.end method
