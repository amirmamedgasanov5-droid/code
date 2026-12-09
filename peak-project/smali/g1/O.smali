.class public final Lg1/O;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:Lg1/Q;

.field public final synthetic J:J

.field public final synthetic K:J

.field public final synthetic L:Lg1/w0;


# direct methods
.method public constructor <init>(Lg1/Q;JJLg1/w0;)V
    .locals 0

    iput-object p1, p0, Lg1/O;->I:Lg1/Q;

    iput-wide p2, p0, Lg1/O;->J:J

    iput-wide p4, p0, Lg1/O;->K:J

    iput-object p6, p0, Lg1/O;->L:Lg1/w0;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, Lg1/O;->I:Lg1/Q;

    invoke-virtual {v0}, Lg1/Q;->e1()Lg1/N;

    move-result-object v1

    const/4 v2, 0x0

    iput-boolean v2, v1, Lg1/N;->I:Z

    invoke-virtual {v0}, Lg1/Q;->e1()Lg1/N;

    move-result-object v1

    iget-wide v2, p0, Lg1/O;->J:J

    iput-wide v2, v1, Lg1/N;->J:J

    invoke-virtual {v0}, Lg1/Q;->e1()Lg1/N;

    move-result-object v1

    iget-wide v2, p0, Lg1/O;->K:J

    iput-wide v2, v1, Lg1/N;->K:J

    iget-object v1, p0, Lg1/O;->L:Lg1/w0;

    iget-object v1, v1, Lg1/w0;->I:Le1/M;

    invoke-interface {v1}, Le1/M;->e()LK4/c;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lg1/Q;->e1()Lg1/N;

    move-result-object v0

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
