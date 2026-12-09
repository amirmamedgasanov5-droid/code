.class public abstract LQ/Y;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x7

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v1, v1, v2, v0}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    return-void
.end method

.method public static final a(JLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;
    .locals 9

    invoke-static {p0, p1}, LO0/u;->f(J)LP0/c;

    move-result-object v0

    invoke-virtual {p4, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_0

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne v1, v0, :cond_1

    :cond_0
    invoke-static {p0, p1}, LO0/u;->f(J)LP0/c;

    move-result-object v0

    sget-object v1, LQ/c;->N:LQ/c;

    new-instance v2, LG1/e;

    const/16 v3, 0x8

    invoke-direct {v2, v3, v0}, LG1/e;-><init>(ILjava/lang/Object;)V

    new-instance v0, LR/E0;

    invoke-direct {v0, v1, v2}, LR/E0;-><init>(LK4/c;LK4/c;)V

    invoke-virtual {p4, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v1, v0

    :cond_1
    check-cast v1, LR/E0;

    new-instance v0, LO0/u;

    invoke-direct {v0, p0, p1}, LO0/u;-><init>(J)V

    and-int/lit8 v2, p5, 0xe

    shl-int/lit8 v3, p5, 0x3

    and-int/lit16 v3, v3, 0x380

    or-int/2addr v2, v3

    shl-int/lit8 v3, p5, 0x6

    const v4, 0xe000

    and-int/2addr v4, v3

    or-int/2addr v2, v4

    const/high16 v4, 0x70000

    and-int/2addr v3, v4

    or-int v7, v2, v3

    const/16 v8, 0x8

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v2, p2

    move-object v4, p3

    move-object v6, p4

    invoke-static/range {v0 .. v8}, LR/g;->c(Ljava/lang/Object;LR/E0;LR/l;Ljava/lang/Float;Ljava/lang/String;LK4/c;Lv0/r;II)Lv0/T0;

    move-result-object v0

    return-object v0
.end method
