.class public final Lt1/a;
.super Landroid/text/SegmentFinder;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lk/t;


# direct methods
.method public constructor <init>(Lk/t;)V
    .locals 0

    iput-object p1, p0, Lt1/a;->a:Lk/t;

    invoke-direct {p0}, Landroid/text/SegmentFinder;-><init>()V

    return-void
.end method


# virtual methods
.method public final nextEndBoundary(I)I
    .locals 1

    iget-object v0, p0, Lt1/a;->a:Lk/t;

    invoke-virtual {v0, p1}, Lk/t;->m(I)I

    move-result p1

    return p1
.end method

.method public final nextStartBoundary(I)I
    .locals 1

    iget-object v0, p0, Lt1/a;->a:Lk/t;

    invoke-virtual {v0, p1}, Lk/t;->p(I)I

    move-result p1

    return p1
.end method

.method public final previousEndBoundary(I)I
    .locals 1

    iget-object v0, p0, Lt1/a;->a:Lk/t;

    invoke-virtual {v0, p1}, Lk/t;->q(I)I

    move-result p1

    return p1
.end method

.method public final previousStartBoundary(I)I
    .locals 1

    iget-object v0, p0, Lt1/a;->a:Lk/t;

    invoke-virtual {v0, p1}, Lk/t;->h(I)I

    move-result p1

    return p1
.end method
