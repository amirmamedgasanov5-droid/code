.class public final Ln0/b;
.super Lg1/n;
.source "SourceFile"

# interfaces
.implements Lg1/x0;
.implements LM0/e;
.implements LM0/s;


# instance fields
.field public Y:LK4/a;

.field public Z:Z

.field public final a0:La1/H;


# direct methods
.method public constructor <init>(LK4/a;)V
    .locals 2

    invoke-direct {p0}, Lg1/n;-><init>()V

    iput-object p1, p0, Ln0/b;->Y:LK4/a;

    new-instance p1, LT/q;

    const/4 v0, 0x5

    invoke-direct {p1, v0, p0}, LT/q;-><init>(ILjava/lang/Object;)V

    sget-object v0, La1/B;->a:La1/j;

    new-instance v0, La1/H;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1, p1}, La1/H;-><init>(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)V

    invoke-virtual {p0, v0}, Lg1/n;->k1(Lg1/m;)Lg1/m;

    iput-object v0, p0, Ln0/b;->a0:La1/H;

    return-void
.end method


# virtual methods
.method public final P0(La1/j;La1/k;J)V
    .locals 1

    iget-object v0, p0, Ln0/b;->a0:La1/H;

    invoke-virtual {v0, p1, p2, p3, p4}, La1/H;->P0(La1/j;La1/k;J)V

    return-void
.end method

.method public final W0(LM0/u;)V
    .locals 0

    invoke-virtual {p1}, LM0/u;->a()Z

    move-result p1

    iput-boolean p1, p0, Ln0/b;->Z:Z

    return-void
.end method

.method public final X()J
    .locals 5

    sget-object v0, Landroidx/compose/foundation/text/handwriting/a;->a:Lg1/o;

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v1

    iget-object v1, v1, Lg1/I;->f0:LD1/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v2, Lg1/E0;->b:I

    iget v2, v0, Lg1/o;->a:F

    invoke-interface {v1, v2}, LD1/c;->A(F)I

    move-result v2

    iget v3, v0, Lg1/o;->b:F

    invoke-interface {v1, v3}, LD1/c;->A(F)I

    move-result v3

    iget v4, v0, Lg1/o;->c:F

    invoke-interface {v1, v4}, LD1/c;->A(F)I

    move-result v4

    iget v0, v0, Lg1/o;->d:F

    invoke-interface {v1, v0}, LD1/c;->A(F)I

    move-result v0

    invoke-static {v2, v3, v4, v0}, Lg1/d;->c(IIII)J

    move-result-wide v0

    return-wide v0
.end method

.method public final v0()V
    .locals 1

    iget-object v0, p0, Ln0/b;->a0:La1/H;

    invoke-virtual {v0}, La1/H;->v0()V

    return-void
.end method
