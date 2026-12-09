.class public final LM3/x;
.super LM3/y;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final I:LM3/x;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LM3/x;

    invoke-direct {v0}, LM3/y;-><init>()V

    sput-object v0, LM3/x;->I:LM3/x;

    return-void
.end method


# virtual methods
.method public final a()LM3/y;
    .locals 1

    sget-object v0, LM3/C;->I:LM3/C;

    return-object v0
.end method

.method public final bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Ljava/lang/Comparable;

    check-cast p2, Ljava/lang/Comparable;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1, p2}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    const-string v0, "Ordering.natural()"

    return-object v0
.end method
