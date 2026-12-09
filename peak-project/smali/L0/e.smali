.class public final LL0/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LD1/c;


# instance fields
.field public I:LL0/b;

.field public J:LC/f;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, LL0/h;->I:LL0/h;

    iput-object v0, p0, LL0/e;->I:LL0/b;

    return-void
.end method


# virtual methods
.method public final L()F
    .locals 1

    iget-object v0, p0, LL0/e;->I:LL0/b;

    invoke-interface {v0}, LL0/b;->j()LD1/c;

    move-result-object v0

    invoke-interface {v0}, LD1/c;->L()F

    move-result v0

    return v0
.end method

.method public final c(LK4/c;)LC/f;
    .locals 3

    new-instance v0, LC/f;

    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, LC/f;-><init>(IZ)V

    iput-object p1, v0, LC/f;->J:Ljava/lang/Object;

    iput-object v0, p0, LL0/e;->J:LC/f;

    return-object v0
.end method

.method public final j()F
    .locals 1

    iget-object v0, p0, LL0/e;->I:LL0/b;

    invoke-interface {v0}, LL0/b;->j()LD1/c;

    move-result-object v0

    invoke-interface {v0}, LD1/c;->j()F

    move-result v0

    return v0
.end method
