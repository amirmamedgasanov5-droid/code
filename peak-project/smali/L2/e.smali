.class public abstract LL2/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x395

    int-to-float v0, v0

    sput v0, LL2/e;->a:F

    return-void
.end method

.method public static final a(LH0/q;LD0/g;Lv0/r;II)V
    .locals 8

    const v0, -0x1e05c667

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p4, 0x1

    if-eqz v0, :cond_0

    or-int/lit8 v1, p3, 0x6

    goto :goto_1

    :cond_0
    and-int/lit8 v1, p3, 0x6

    if-nez v1, :cond_2

    invoke-virtual {p2, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x4

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    :goto_0
    or-int/2addr v1, p3

    goto :goto_1

    :cond_2
    move v1, p3

    :goto_1
    and-int/lit8 v2, p3, 0x30

    if-nez v2, :cond_4

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x20

    goto :goto_2

    :cond_3
    const/16 v2, 0x10

    :goto_2
    or-int/2addr v1, v2

    :cond_4
    and-int/lit8 v2, v1, 0x13

    const/16 v3, 0x12

    const/4 v4, 0x1

    if-eq v2, v3, :cond_5

    move v2, v4

    goto :goto_3

    :cond_5
    const/4 v2, 0x0

    :goto_3
    and-int/2addr v1, v4

    invoke-virtual {p2, v1, v2}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_7

    if-eqz v0, :cond_6

    sget-object p0, LH0/n;->a:LH0/n;

    :cond_6
    sget-object v0, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    sget-wide v1, LO2/a;->a:J

    sget-object v3, LO0/q;->a:LO0/L;

    invoke-static {v0, v1, v2, v3}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v0

    invoke-interface {v0, p0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    new-instance v0, LL2/c;

    const/4 v2, 0x0

    invoke-direct {v0, p1, v2}, LL2/c;-><init>(LD0/g;I)V

    const v2, 0x6270a283

    invoke-static {v2, v0, p2}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v4

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/16 v6, 0xc00

    const/4 v7, 0x6

    move-object v5, p2

    invoke-static/range {v1 .. v7}, LY/c;->a(LH0/q;LH0/d;ZLD0/g;Lv0/r;II)V

    goto :goto_4

    :cond_7
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_4
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_8

    new-instance v0, LL2/d;

    invoke-direct {v0, p0, p1, p3, p4}, LL2/d;-><init>(LH0/q;LD0/g;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_8
    return-void
.end method
