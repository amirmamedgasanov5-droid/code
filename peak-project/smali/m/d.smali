.class public final Lm/d;
.super Lm/e;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field public I:Lm/c;

.field public J:Z

.field public final synthetic K:Lm/f;


# direct methods
.method public constructor <init>(Lm/f;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm/d;->K:Lm/f;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lm/d;->J:Z

    return-void
.end method


# virtual methods
.method public final a(Lm/c;)V
    .locals 1

    iget-object v0, p0, Lm/d;->I:Lm/c;

    if-ne p1, v0, :cond_1

    iget-object p1, v0, Lm/c;->L:Lm/c;

    iput-object p1, p0, Lm/d;->I:Lm/c;

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lm/d;->J:Z

    :cond_1
    return-void
.end method

.method public final hasNext()Z
    .locals 3

    iget-boolean v0, p0, Lm/d;->J:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lm/d;->K:Lm/f;

    iget-object v0, v0, Lm/f;->I:Lm/c;

    if-eqz v0, :cond_0

    move v1, v2

    :cond_0
    return v1

    :cond_1
    iget-object v0, p0, Lm/d;->I:Lm/c;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lm/c;->K:Lm/c;

    if-eqz v0, :cond_2

    move v1, v2

    :cond_2
    return v1
.end method

.method public final next()Ljava/lang/Object;
    .locals 1

    iget-boolean v0, p0, Lm/d;->J:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lm/d;->J:Z

    iget-object v0, p0, Lm/d;->K:Lm/f;

    iget-object v0, v0, Lm/f;->I:Lm/c;

    iput-object v0, p0, Lm/d;->I:Lm/c;

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lm/d;->I:Lm/c;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lm/c;->K:Lm/c;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-object v0, p0, Lm/d;->I:Lm/c;

    :goto_1
    iget-object v0, p0, Lm/d;->I:Lm/c;

    return-object v0
.end method
