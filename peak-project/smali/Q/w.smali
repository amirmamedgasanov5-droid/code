.class public final LQ/w;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:LK4/c;

.field public final synthetic J:LR/x0;


# direct methods
.method public constructor <init>(LK4/c;LR/x0;)V
    .locals 0

    iput-object p1, p0, LQ/w;->I:LK4/c;

    iput-object p2, p0, LQ/w;->J:LR/x0;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    check-cast p1, Le1/N;

    check-cast p2, Le1/K;

    check-cast p3, LD1/a;

    iget-wide v0, p3, LD1/a;->a:J

    invoke-interface {p2, v0, v1}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    invoke-interface {p1}, Le1/q;->c0()Z

    move-result p3

    const-wide v0, 0xffffffffL

    const/16 v2, 0x20

    if-eqz p3, :cond_0

    iget-object p3, p0, LQ/w;->J:LR/x0;

    iget-object p3, p3, LR/x0;->d:Lv0/g0;

    invoke-virtual {p3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p3

    iget-object v3, p0, LQ/w;->I:LK4/c;

    invoke-interface {v3, p3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-nez p3, :cond_0

    const-wide/16 v3, 0x0

    goto :goto_0

    :cond_0
    iget p3, p2, Le1/X;->I:I

    iget v3, p2, Le1/X;->J:I

    int-to-long v4, p3

    shl-long/2addr v4, v2

    int-to-long v6, v3

    and-long/2addr v6, v0

    or-long v3, v4, v6

    :goto_0
    shr-long v5, v3, v2

    long-to-int p3, v5

    and-long/2addr v0, v3

    long-to-int v0, v0

    new-instance v1, LH1/s;

    const/4 v2, 0x2

    invoke-direct {v1, p2, v2}, LH1/s;-><init>(Le1/X;I)V

    sget-object p2, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, p3, v0, p2, v1}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method
