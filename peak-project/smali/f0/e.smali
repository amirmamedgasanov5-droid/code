.class public abstract Lf0/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:F

.field public static final b:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x19

    int-to-float v0, v0

    sput v0, Lf0/e;->a:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    const v1, 0x401a827a

    div-float/2addr v0, v1

    sput v0, Lf0/e;->b:F

    return-void
.end method

.method public static final a(Lq0/j;LH0/q;JLv0/r;I)V
    .locals 9

    const v0, 0x69deb1cb

    invoke-virtual {p4, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p5, 0x6

    const/4 v1, 0x4

    if-nez v0, :cond_2

    and-int/lit8 v0, p5, 0x8

    if-nez v0, :cond_0

    invoke-virtual {p4, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p4, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    const/4 v0, 0x2

    :goto_1
    or-int/2addr v0, p5

    goto :goto_2

    :cond_2
    move v0, p5

    :goto_2
    and-int/lit8 v2, p5, 0x30

    if-nez v2, :cond_4

    invoke-virtual {p4, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x20

    goto :goto_3

    :cond_3
    const/16 v2, 0x10

    :goto_3
    or-int/2addr v0, v2

    :cond_4
    and-int/lit16 v2, p5, 0x180

    if-nez v2, :cond_5

    or-int/lit16 v0, v0, 0x80

    :cond_5
    and-int/lit16 v2, v0, 0x93

    const/4 v3, 0x1

    const/16 v4, 0x92

    const/4 v5, 0x0

    if-eq v2, v4, :cond_6

    move v2, v3

    goto :goto_4

    :cond_6
    move v2, v5

    :goto_4
    and-int/lit8 v4, v0, 0x1

    invoke-virtual {p4, v4, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-virtual {p4}, Lv0/r;->W()V

    and-int/lit8 v2, p5, 0x1

    if-eqz v2, :cond_8

    invoke-virtual {p4}, Lv0/r;->A()Z

    move-result v2

    if-eqz v2, :cond_7

    goto :goto_5

    :cond_7
    invoke-virtual {p4}, Lv0/r;->U()V

    and-int/lit16 v0, v0, -0x381

    goto :goto_6

    :cond_8
    :goto_5
    and-int/lit16 v0, v0, -0x381

    const-wide p2, 0x7fc000007fc00000L    # 2.247117487993712E307

    :goto_6
    invoke-virtual {p4}, Lv0/r;->q()V

    and-int/lit8 v2, v0, 0xe

    if-eq v2, v1, :cond_a

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_9

    invoke-virtual {p4, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_7

    :cond_9
    move v3, v5

    :cond_a
    :goto_7
    invoke-virtual {p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez v3, :cond_b

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v0, v1, :cond_c

    :cond_b
    new-instance v0, Lf0/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lf0/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p4, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v0, LK4/c;

    invoke-static {p1, v0}, Lo1/l;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    sget-object v1, LH0/c;->J:LH0/h;

    new-instance v3, Lf0/c;

    invoke-direct {v3, p2, p3, v0}, Lf0/c;-><init>(JLH0/q;)V

    const v0, -0x628ed1fe

    invoke-static {v0, v3, p4}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    or-int/lit16 v2, v2, 0x1b0

    invoke-static {p0, v1, v0, p4, v2}, LP3/j0;->a(Lq0/j;LH0/d;LD0/g;Lv0/r;I)V

    :goto_8
    move-wide v6, p2

    goto :goto_9

    :cond_d
    invoke-virtual {p4}, Lv0/r;->U()V

    goto :goto_8

    :goto_9
    invoke-virtual {p4}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_e

    new-instance p3, LX2/T0;

    move-object v3, p3

    move-object v4, p0

    move-object v5, p1

    move v8, p5

    invoke-direct/range {v3 .. v8}, LX2/T0;-><init>(Lq0/j;LH0/q;JI)V

    iput-object p3, p2, Lv0/p0;->d:LK4/e;

    :cond_e
    return-void
.end method

.method public static final b(LH0/q;Lv0/r;II)V
    .locals 5

    const v0, 0x29616e63

    invoke-virtual {p1, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x1

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    or-int/lit8 v2, p2, 0x6

    goto :goto_1

    :cond_0
    and-int/lit8 v2, p2, 0x6

    if-nez v2, :cond_2

    invoke-virtual {p1, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x4

    goto :goto_0

    :cond_1
    move v2, v1

    :goto_0
    or-int/2addr v2, p2

    goto :goto_1

    :cond_2
    move v2, p2

    :goto_1
    and-int/lit8 v3, v2, 0x3

    const/4 v4, 0x1

    if-eq v3, v1, :cond_3

    move v1, v4

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :goto_2
    and-int/2addr v2, v4

    invoke-virtual {p1, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_5

    if-eqz v0, :cond_4

    sget-object p0, LH0/n;->a:LH0/n;

    :cond_4
    sget v0, Lf0/e;->b:F

    sget v1, Lf0/e;->a:F

    invoke-static {p0, v0, v1}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v0

    sget-object v1, Lf0/d;->J:Lf0/d;

    invoke-static {v0, v1}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object v0

    invoke-static {v0, p1}, LY/c;->d(LH0/q;Lv0/r;)V

    goto :goto_3

    :cond_5
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_3
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_6

    new-instance v0, Lf0/b;

    invoke-direct {v0, p0, p2, p3}, Lf0/b;-><init>(LH0/q;II)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_6
    return-void
.end method
