.class Lcom/mta/tehreer/unicode/BidiLine$MirrorIterable;
.super Ljava/lang/Object;
.source "BidiLine.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/unicode/BidiLine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MirrorIterable"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/mta/tehreer/unicode/BidiPair;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mta/tehreer/unicode/BidiLine;


# direct methods
.method private constructor <init>(Lcom/mta/tehreer/unicode/BidiLine;)V
    .locals 0

    .line 239
    iput-object p1, p0, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterable;->this$0:Lcom/mta/tehreer/unicode/BidiLine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mta/tehreer/unicode/BidiLine;Lcom/mta/tehreer/unicode/BidiLine$1;)V
    .locals 0

    .line 239
    invoke-direct {p0, p1}, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterable;-><init>(Lcom/mta/tehreer/unicode/BidiLine;)V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/mta/tehreer/unicode/BidiPair;",
            ">;"
        }
    .end annotation

    .line 242
    new-instance v0, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterator;

    iget-object v1, p0, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterable;->this$0:Lcom/mta/tehreer/unicode/BidiLine;

    invoke-direct {v0, v1}, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterator;-><init>(Lcom/mta/tehreer/unicode/BidiLine;)V

    return-object v0
.end method
