.class public final LP3/E;
.super LP3/u;
.source "SourceFile"


# instance fields
.field public final transient K:LO3/g5;

.field public final transient L:LP3/F;


# direct methods
.method public constructor <init>(LO3/g5;LP3/F;)V
    .locals 0

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    iput-object p1, p0, LP3/E;->K:LO3/g5;

    iput-object p2, p0, LP3/E;->L:LP3/F;

    return-void
.end method


# virtual methods
.method public final b([Ljava/lang/Object;)I
    .locals 1

    iget-object v0, p0, LP3/E;->L:LP3/F;

    invoke-virtual {v0, p1}, LP3/t;->b([Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public final contains(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, LP3/E;->K:LO3/g5;

    invoke-virtual {v0, p1}, LO3/g5;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final synthetic iterator()Ljava/util/Iterator;
    .locals 2

    iget-object v0, p0, LP3/E;->L:LP3/F;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LP3/t;->i(I)LP3/r;

    move-result-object v0

    return-object v0
.end method

.method public final size()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
