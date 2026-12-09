.class public final LQ/n;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:LQ/p;

.field public final synthetic J:Le1/X;

.field public final synthetic K:J


# direct methods
.method public constructor <init>(LQ/p;Le1/X;J)V
    .locals 0

    iput-object p1, p0, LQ/n;->I:LQ/p;

    iput-object p2, p0, LQ/n;->J:Le1/X;

    iput-wide p3, p0, LQ/n;->K:J

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    check-cast p1, Le1/W;

    iget-object v0, p0, LQ/n;->I:LQ/p;

    iget-object v0, v0, LQ/p;->Y:LQ/q;

    iget-object v1, v0, LQ/q;->b:LH0/d;

    iget-object v0, p0, LQ/n;->J:Le1/X;

    iget v2, v0, Le1/X;->I:I

    iget v3, v0, Le1/X;->J:I

    int-to-long v4, v2

    const/16 v2, 0x20

    shl-long/2addr v4, v2

    int-to-long v2, v3

    const-wide v6, 0xffffffffL

    and-long/2addr v2, v6

    or-long/2addr v2, v4

    sget-object v6, LD1/m;->I:LD1/m;

    iget-wide v4, p0, LQ/n;->K:J

    invoke-interface/range {v1 .. v6}, LH0/d;->a(JJLD1/m;)J

    move-result-wide v1

    invoke-static {p1, v0, v1, v2}, Le1/W;->C(Le1/W;Le1/X;J)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
