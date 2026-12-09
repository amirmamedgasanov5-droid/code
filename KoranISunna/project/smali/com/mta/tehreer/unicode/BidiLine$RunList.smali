.class Lcom/mta/tehreer/unicode/BidiLine$RunList;
.super Ljava/util/AbstractList;
.source "BidiLine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/unicode/BidiLine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RunList"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Lcom/mta/tehreer/unicode/BidiRun;",
        ">;"
    }
.end annotation


# instance fields
.field size:I

.field final synthetic this$0:Lcom/mta/tehreer/unicode/BidiLine;


# direct methods
.method private constructor <init>(Lcom/mta/tehreer/unicode/BidiLine;)V
    .locals 2

    .line 181
    iput-object p1, p0, Lcom/mta/tehreer/unicode/BidiLine$RunList;->this$0:Lcom/mta/tehreer/unicode/BidiLine;

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 182
    iget-object p1, p0, Lcom/mta/tehreer/unicode/BidiLine$RunList;->this$0:Lcom/mta/tehreer/unicode/BidiLine;

    iget-wide v0, p1, Lcom/mta/tehreer/unicode/BidiLine;->nativeLine:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/unicode/BidiLine;->access$200(J)I

    move-result p1

    iput p1, p0, Lcom/mta/tehreer/unicode/BidiLine$RunList;->size:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/mta/tehreer/unicode/BidiLine;Lcom/mta/tehreer/unicode/BidiLine$1;)V
    .locals 0

    .line 181
    invoke-direct {p0, p1}, Lcom/mta/tehreer/unicode/BidiLine$RunList;-><init>(Lcom/mta/tehreer/unicode/BidiLine;)V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/mta/tehreer/unicode/BidiRun;
    .locals 2

    .line 191
    iget v0, p0, Lcom/mta/tehreer/unicode/BidiLine$RunList;->size:I

    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkElementIndex(II)V

    .line 193
    iget-object v0, p0, Lcom/mta/tehreer/unicode/BidiLine$RunList;->this$0:Lcom/mta/tehreer/unicode/BidiLine;

    iget-wide v0, v0, Lcom/mta/tehreer/unicode/BidiLine;->nativeLine:J

    invoke-static {v0, v1, p1}, Lcom/mta/tehreer/unicode/BidiLine;->access$300(JI)Lcom/mta/tehreer/unicode/BidiRun;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 181
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/unicode/BidiLine$RunList;->get(I)Lcom/mta/tehreer/unicode/BidiRun;

    move-result-object p1

    return-object p1
.end method

.method public size()I
    .locals 1

    .line 186
    iget v0, p0, Lcom/mta/tehreer/unicode/BidiLine$RunList;->size:I

    return v0
.end method
