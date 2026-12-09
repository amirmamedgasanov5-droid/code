.class Lcom/mta/tehreer/unicode/BidiParagraph$RunIterable;
.super Ljava/lang/Object;
.source "BidiParagraph.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/unicode/BidiParagraph;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RunIterable"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/mta/tehreer/unicode/BidiRun;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mta/tehreer/unicode/BidiParagraph;


# direct methods
.method private constructor <init>(Lcom/mta/tehreer/unicode/BidiParagraph;)V
    .locals 0

    .line 252
    iput-object p1, p0, Lcom/mta/tehreer/unicode/BidiParagraph$RunIterable;->this$0:Lcom/mta/tehreer/unicode/BidiParagraph;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mta/tehreer/unicode/BidiParagraph;Lcom/mta/tehreer/unicode/BidiParagraph$1;)V
    .locals 0

    .line 252
    invoke-direct {p0, p1}, Lcom/mta/tehreer/unicode/BidiParagraph$RunIterable;-><init>(Lcom/mta/tehreer/unicode/BidiParagraph;)V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/mta/tehreer/unicode/BidiRun;",
            ">;"
        }
    .end annotation

    .line 255
    new-instance v0, Lcom/mta/tehreer/unicode/BidiParagraph$RunIterator;

    iget-object v1, p0, Lcom/mta/tehreer/unicode/BidiParagraph$RunIterable;->this$0:Lcom/mta/tehreer/unicode/BidiParagraph;

    invoke-direct {v0, v1}, Lcom/mta/tehreer/unicode/BidiParagraph$RunIterator;-><init>(Lcom/mta/tehreer/unicode/BidiParagraph;)V

    return-object v0
.end method
