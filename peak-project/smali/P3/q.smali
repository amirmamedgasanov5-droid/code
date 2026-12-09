.class public final LP3/q;
.super LP3/h;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public final I:Ljava/lang/Object;

.field public final J:LP3/g;


# direct methods
.method public constructor <init>(Ljava/lang/Object;LP3/g;)V
    .locals 0

    invoke-direct {p0}, LP3/h;-><init>()V

    iput-object p1, p0, LP3/q;->I:Ljava/lang/Object;

    iput-object p2, p0, LP3/q;->J:LP3/g;

    return-void
.end method


# virtual methods
.method public final getKey()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LP3/q;->I:Ljava/lang/Object;

    return-object v0
.end method

.method public final getValue()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LP3/q;->J:LP3/g;

    return-object v0
.end method

.method public final setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method
