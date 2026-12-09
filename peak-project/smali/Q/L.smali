.class public final LQ/L;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Le1/X;

.field public final synthetic J:J

.field public final synthetic K:J

.field public final synthetic L:LG1/i;


# direct methods
.method public constructor <init>(Le1/X;JJLG1/i;)V
    .locals 0

    iput-object p1, p0, LQ/L;->I:Le1/X;

    iput-wide p2, p0, LQ/L;->J:J

    iput-wide p4, p0, LQ/L;->K:J

    iput-object p6, p0, LQ/L;->L:LG1/i;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    check-cast p1, Le1/W;

    iget-wide v0, p0, LQ/L;->J:J

    const/16 v2, 0x20

    shr-long v3, v0, v2

    long-to-int v3, v3

    iget-wide v4, p0, LQ/L;->K:J

    shr-long v6, v4, v2

    long-to-int v6, v6

    add-int/2addr v3, v6

    const-wide v6, 0xffffffffL

    and-long/2addr v0, v6

    long-to-int v0, v0

    and-long/2addr v4, v6

    long-to-int v1, v4

    add-int/2addr v0, v1

    iget-object v1, p0, LQ/L;->L:LG1/i;

    iget-object v4, p0, LQ/L;->I:Le1/X;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    int-to-long v8, v3

    shl-long v2, v8, v2

    int-to-long v8, v0

    and-long v5, v8, v6

    or-long/2addr v2, v5

    invoke-static {p1, v4}, Le1/W;->c(Le1/W;Le1/X;)V

    iget-wide v5, v4, Le1/X;->M:J

    invoke-static {v2, v3, v5, v6}, LD1/j;->d(JJ)J

    move-result-wide v2

    const/4 p1, 0x0

    invoke-virtual {v4, v2, v3, p1, v1}, Le1/X;->H0(JFLK4/c;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
