.class public final LX4/s;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LW/n;

.field public synthetic M:Ljava/lang/Object;

.field public N:I

.field public final synthetic O:LW/n;

.field public P:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LW/n;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX4/s;->O:LW/n;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LX4/s;->M:Ljava/lang/Object;

    iget p1, p0, LX4/s;->N:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LX4/s;->N:I

    iget-object p1, p0, LX4/s;->O:LW/n;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, LW/n;->b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
