.class public final synthetic LY/s0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:LY/t0;

.field public final synthetic J:I

.field public final synthetic K:Le1/X;

.field public final synthetic L:I

.field public final synthetic M:Le1/N;


# direct methods
.method public synthetic constructor <init>(LY/t0;ILe1/X;ILe1/N;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LY/s0;->I:LY/t0;

    iput p2, p0, LY/s0;->J:I

    iput-object p3, p0, LY/s0;->K:Le1/X;

    iput p4, p0, LY/s0;->L:I

    iput-object p5, p0, LY/s0;->M:Le1/N;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    check-cast p1, Le1/W;

    iget-object v0, p0, LY/s0;->I:LY/t0;

    iget-object v0, v0, LY/t0;->Y:LK4/e;

    iget-object v1, p0, LY/s0;->K:Le1/X;

    iget v2, v1, Le1/X;->I:I

    iget v3, p0, LY/s0;->J:I

    sub-int/2addr v3, v2

    iget v2, v1, Le1/X;->J:I

    iget v4, p0, LY/s0;->L:I

    sub-int/2addr v4, v2

    int-to-long v2, v3

    const/16 v5, 0x20

    shl-long/2addr v2, v5

    int-to-long v4, v4

    const-wide v6, 0xffffffffL

    and-long/2addr v4, v6

    or-long/2addr v2, v4

    new-instance v4, LD1/l;

    invoke-direct {v4, v2, v3}, LD1/l;-><init>(J)V

    iget-object v2, p0, LY/s0;->M:Le1/N;

    invoke-interface {v2}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v2

    invoke-interface {v0, v4, v2}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/j;

    iget-wide v2, v0, LD1/j;->a:J

    invoke-static {p1, v1, v2, v3}, Le1/W;->C(Le1/W;Le1/X;J)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
