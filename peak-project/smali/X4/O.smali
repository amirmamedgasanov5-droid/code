.class public final LX4/O;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LX4/P;

.field public M:LX4/f;

.field public N:LX4/Q;

.field public O:LU4/Y;

.field public P:Ljava/lang/Object;

.field public synthetic Q:Ljava/lang/Object;

.field public final synthetic R:LX4/P;

.field public S:I


# direct methods
.method public constructor <init>(LX4/P;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX4/O;->R:LX4/P;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LX4/O;->Q:Ljava/lang/Object;

    iget p1, p0, LX4/O;->S:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LX4/O;->S:I

    iget-object p1, p0, LX4/O;->R:LX4/P;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, LX4/P;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method
