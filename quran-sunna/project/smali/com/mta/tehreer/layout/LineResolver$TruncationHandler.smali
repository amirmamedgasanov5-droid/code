.class Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;
.super Ljava/lang/Object;
.source "LineResolver.java"

# interfaces
.implements Lcom/mta/tehreer/internal/layout/ParagraphCollection$RunConsumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/layout/LineResolver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TruncationHandler"
.end annotation


# instance fields
.field final charEnd:I

.field final charStart:I

.field leadingTokenIndex:I

.field final runList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mta/tehreer/layout/GlyphRun;",
            ">;"
        }
    .end annotation
.end field

.field final skipEnd:I

.field final skipStart:I

.field final synthetic this$0:Lcom/mta/tehreer/layout/LineResolver;

.field trailingTokenIndex:I


# direct methods
.method constructor <init>(Lcom/mta/tehreer/layout/LineResolver;IIIILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIII",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/layout/GlyphRun;",
            ">;)V"
        }
    .end annotation

    .line 170
    iput-object p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->this$0:Lcom/mta/tehreer/layout/LineResolver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    .line 167
    iput p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->leadingTokenIndex:I

    .line 168
    iput p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->trailingTokenIndex:I

    .line 171
    iput p2, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->charStart:I

    .line 172
    iput p3, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->charEnd:I

    .line 173
    iput p4, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->skipStart:I

    .line 174
    iput p5, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->skipEnd:I

    .line 175
    iput-object p6, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->runList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public accept(Lcom/mta/tehreer/unicode/BidiRun;)V
    .locals 4

    .line 180
    iget v0, p1, Lcom/mta/tehreer/unicode/BidiRun;->charStart:I

    .line 181
    iget v1, p1, Lcom/mta/tehreer/unicode/BidiRun;->charEnd:I

    .line 183
    invoke-virtual {p1}, Lcom/mta/tehreer/unicode/BidiRun;->isRightToLeft()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 185
    iget p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->skipEnd:I

    if-lt v1, p1, :cond_0

    .line 186
    iget-object v2, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->this$0:Lcom/mta/tehreer/layout/LineResolver;

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget-object v3, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->runList:Ljava/util/List;

    invoke-static {v2, p1, v1, v3}, Lcom/mta/tehreer/layout/LineResolver;->access$000(Lcom/mta/tehreer/layout/LineResolver;IILjava/util/List;)V

    .line 188
    iget p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->skipEnd:I

    if-ge v0, p1, :cond_0

    .line 189
    iget-object p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->runList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iput p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->trailingTokenIndex:I

    .line 194
    :cond_0
    iget p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->skipStart:I

    if-gt v0, p1, :cond_5

    if-le v1, p1, :cond_1

    .line 196
    iget-object p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->runList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iput p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->leadingTokenIndex:I

    .line 199
    :cond_1
    iget-object p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->this$0:Lcom/mta/tehreer/layout/LineResolver;

    iget v2, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->skipStart:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->runList:Ljava/util/List;

    invoke-static {p1, v0, v1, v2}, Lcom/mta/tehreer/layout/LineResolver;->access$000(Lcom/mta/tehreer/layout/LineResolver;IILjava/util/List;)V

    goto :goto_0

    .line 203
    :cond_2
    iget p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->skipStart:I

    if-gt v0, p1, :cond_3

    .line 204
    iget-object v2, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->this$0:Lcom/mta/tehreer/layout/LineResolver;

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iget-object v3, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->runList:Ljava/util/List;

    invoke-static {v2, v0, p1, v3}, Lcom/mta/tehreer/layout/LineResolver;->access$000(Lcom/mta/tehreer/layout/LineResolver;IILjava/util/List;)V

    .line 206
    iget p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->skipStart:I

    if-le v1, p1, :cond_3

    .line 207
    iget-object p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->runList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iput p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->leadingTokenIndex:I

    .line 212
    :cond_3
    iget p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->skipEnd:I

    if-lt v1, p1, :cond_5

    if-ge v0, p1, :cond_4

    .line 214
    iget-object p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->runList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iput p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->trailingTokenIndex:I

    .line 217
    :cond_4
    iget-object p1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->this$0:Lcom/mta/tehreer/layout/LineResolver;

    iget v2, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->skipEnd:I

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget-object v2, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->runList:Ljava/util/List;

    invoke-static {p1, v0, v1, v2}, Lcom/mta/tehreer/layout/LineResolver;->access$000(Lcom/mta/tehreer/layout/LineResolver;IILjava/util/List;)V

    :cond_5
    :goto_0
    return-void
.end method

.method addAllRuns()V
    .locals 3

    .line 223
    iget-object v0, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->this$0:Lcom/mta/tehreer/layout/LineResolver;

    invoke-static {v0}, Lcom/mta/tehreer/layout/LineResolver;->access$100(Lcom/mta/tehreer/layout/LineResolver;)Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    move-result-object v0

    iget v1, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->charStart:I

    iget v2, p0, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->charEnd:I

    invoke-virtual {v0, v1, v2, p0}, Lcom/mta/tehreer/internal/layout/ParagraphCollection;->forEachLineRun(IILcom/mta/tehreer/internal/layout/ParagraphCollection$RunConsumer;)V

    return-void
.end method
