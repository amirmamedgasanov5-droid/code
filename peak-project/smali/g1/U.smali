.class public final Lg1/U;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:Lg1/W;

.field public final synthetic J:J


# direct methods
.method public constructor <init>(Lg1/W;J)V
    .locals 0

    iput-object p1, p0, Lg1/U;->I:Lg1/W;

    iput-wide p2, p0, Lg1/U;->J:J

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lg1/U;->I:Lg1/W;

    iget-object v0, v0, Lg1/W;->N:Lg1/M;

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-wide v1, p0, Lg1/U;->J:J

    invoke-interface {v0, v1, v2}, Le1/K;->q(J)Le1/X;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
