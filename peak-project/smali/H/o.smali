.class public final synthetic LH/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:LH/r;

.field public final synthetic J:I

.field public final synthetic K:I


# direct methods
.method public synthetic constructor <init>(LH/r;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LH/o;->I:LH/r;

    iput p2, p0, LH/o;->J:I

    iput p3, p0, LH/o;->K:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-object v0, p0, LH/o;->I:LH/r;

    iget v1, v0, LH/r;->h:I

    iget v2, p0, LH/o;->J:I

    const/4 v3, 0x1

    if-eq v1, v2, :cond_0

    iput v2, v0, LH/r;->h:I

    move v1, v3

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iget v2, v0, LH/r;->g:I

    iget v4, p0, LH/o;->K:I

    if-eq v2, v4, :cond_1

    iput v4, v0, LH/r;->g:I

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    if-eqz v3, :cond_2

    invoke-virtual {v0}, LH/r;->e()V

    :cond_2
    return-void
.end method
