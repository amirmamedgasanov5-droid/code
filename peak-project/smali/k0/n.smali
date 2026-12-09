.class public final Lk0/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LH1/M;


# instance fields
.field public final I:LC/f;

.field public J:LD1/l;

.field public K:LD1/m;

.field public L:LD1/l;

.field public M:LD1/j;


# direct methods
.method public constructor <init>(LC/f;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk0/n;->I:LC/f;

    return-void
.end method


# virtual methods
.method public final f(LD1/k;JLD1/m;J)J
    .locals 7

    iget-object v0, p0, Lk0/n;->M:LD1/j;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lk0/n;->J:LD1/l;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    iget-wide v3, v1, LD1/l;->a:J

    invoke-static {v3, v4, p2, p3}, LD1/l;->a(JJ)Z

    move-result v1

    :goto_0
    if-eqz v1, :cond_2

    iget-object v1, p0, Lk0/n;->K:LD1/m;

    if-ne v1, p4, :cond_2

    iget-object v1, p0, Lk0/n;->L:LD1/l;

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    iget-wide v1, v1, LD1/l;->a:J

    invoke-static {v1, v2, p5, p6}, LD1/l;->a(JJ)Z

    move-result v2

    :goto_1
    if-eqz v2, :cond_2

    iget-wide p1, v0, LD1/j;->a:J

    return-wide p1

    :cond_2
    iget-object v0, p0, Lk0/n;->I:LC/f;

    move-object v1, p1

    move-wide v2, p2

    move-object v4, p4

    move-wide v5, p5

    invoke-virtual/range {v0 .. v6}, LC/f;->f(LD1/k;JLD1/m;J)J

    move-result-wide v0

    new-instance p1, LD1/l;

    invoke-direct {p1, p2, p3}, LD1/l;-><init>(J)V

    iput-object p1, p0, Lk0/n;->J:LD1/l;

    iput-object p4, p0, Lk0/n;->K:LD1/m;

    new-instance p1, LD1/l;

    invoke-direct {p1, p5, p6}, LD1/l;-><init>(J)V

    iput-object p1, p0, Lk0/n;->L:LD1/l;

    new-instance p1, LD1/j;

    invoke-direct {p1, v0, v1}, LD1/j;-><init>(J)V

    iput-object p1, p0, Lk0/n;->M:LD1/j;

    return-wide v0
.end method
