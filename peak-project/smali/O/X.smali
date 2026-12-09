.class public final LO/X;
.super Ly4/w;
.source "SourceFile"


# instance fields
.field public I:I

.field public final synthetic J:LO/W;


# direct methods
.method public constructor <init>(LO/W;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LO/X;->J:LO/W;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 2

    iget v0, p0, LO/X;->I:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, LO/X;->I:I

    iget-object v1, p0, LO/X;->J:LO/W;

    invoke-virtual {v1, v0}, LO/W;->d(I)I

    move-result v0

    return v0
.end method

.method public final hasNext()Z
    .locals 2

    iget v0, p0, LO/X;->I:I

    iget-object v1, p0, LO/X;->J:LO/W;

    invoke-virtual {v1}, LO/W;->f()I

    move-result v1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
