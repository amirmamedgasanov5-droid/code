.class public final LX4/D;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LX4/E;

.field public M:LX4/f;

.field public N:LX4/G;

.field public O:LU4/Y;

.field public synthetic P:Ljava/lang/Object;

.field public final synthetic Q:LX4/E;

.field public R:I


# direct methods
.method public constructor <init>(LX4/E;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX4/D;->Q:LX4/E;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LX4/D;->P:Ljava/lang/Object;

    iget p1, p0, LX4/D;->R:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LX4/D;->R:I

    iget-object p1, p0, LX4/D;->Q:LX4/E;

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, LX4/E;->k(LX4/E;LX4/f;LB4/d;)V

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method
