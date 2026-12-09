.class public abstract LP3/u0;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lg1/m;LQ0/d;LR0/c;JLK4/c;)V
    .locals 6

    const-string v0, "node"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$this$recordLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "layer"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "block"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p0

    iget-object v1, p0, Lg1/I;->f0:LD1/c;

    invoke-interface {p1}, LQ0/d;->getLayoutDirection()LD1/m;

    move-result-object v2

    new-instance v5, LZ2/d;

    const/4 p0, 0x7

    invoke-direct {v5, p1, p0, p5}, LZ2/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    move-object v0, p2

    move-wide v3, p3

    invoke-virtual/range {v0 .. v5}, LR0/c;->f(LD1/c;LD1/m;JLK4/c;)V

    return-void
.end method
