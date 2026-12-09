.class public abstract Ls0/x;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/U0;

.field public static final b:Lv0/B;

.field public static final c:Ls0/y;

.field public static final d:Ls0/y;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    sget-object v0, Ls0/j;->Q:Ls0/j;

    new-instance v1, Lv0/U0;

    invoke-direct {v1, v0}, Lv0/o0;-><init>(LK4/a;)V

    sput-object v1, Ls0/x;->a:Lv0/U0;

    sget-object v0, Ls0/j;->P:Ls0/j;

    sget-object v1, Lv0/U;->N:Lv0/U;

    new-instance v2, Lv0/B;

    invoke-direct {v2, v1, v0}, Lv0/B;-><init>(Lv0/K0;LK4/a;)V

    sput-object v2, Ls0/x;->b:Lv0/B;

    new-instance v0, Ls0/y;

    sget-wide v1, LO0/u;->g:J

    const/4 v3, 0x1

    const/high16 v4, 0x7fc00000    # Float.NaN

    invoke-direct {v0, v3, v4, v1, v2}, Ls0/y;-><init>(ZFJ)V

    sput-object v0, Ls0/x;->c:Ls0/y;

    new-instance v0, Ls0/y;

    const/4 v3, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Ls0/y;-><init>(ZFJ)V

    sput-object v0, Ls0/x;->d:Ls0/y;

    return-void
.end method

.method public static final a(FLv0/r;II)LT/b0;
    .locals 6

    const/4 v0, 0x1

    and-int/lit8 v1, p3, 0x1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    and-int/lit8 p3, p3, 0x2

    const/high16 v3, 0x7fc00000    # Float.NaN

    if-eqz p3, :cond_1

    move p0, v3

    :cond_1
    sget-wide v4, LO0/u;->g:J

    const p3, -0x4c54e819

    invoke-virtual {p1, p3}, Lv0/r;->Z(I)V

    sget-object p3, Ls0/x;->a:Lv0/U0;

    invoke-virtual {p1, p3}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_a

    sget-object p3, Lr0/v;->a:LR/D0;

    new-instance p3, LO0/u;

    invoke-direct {p3, v4, v5}, LO0/u;-><init>(J)V

    invoke-static {p3, p1}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object p3

    and-int/lit8 v3, p2, 0xe

    xor-int/lit8 v3, v3, 0x6

    const/4 v4, 0x4

    if-le v3, v4, :cond_2

    invoke-virtual {p1, v1}, Lv0/r;->g(Z)Z

    move-result v3

    if-nez v3, :cond_3

    :cond_2
    and-int/lit8 v3, p2, 0x6

    if-ne v3, v4, :cond_4

    :cond_3
    move v3, v0

    goto :goto_1

    :cond_4
    move v3, v2

    :goto_1
    and-int/lit8 v4, p2, 0x70

    xor-int/lit8 v4, v4, 0x30

    const/16 v5, 0x20

    if-le v4, v5, :cond_5

    invoke-virtual {p1, p0}, Lv0/r;->c(F)Z

    move-result v4

    if-nez v4, :cond_7

    :cond_5
    and-int/lit8 p2, p2, 0x30

    if-ne p2, v5, :cond_6

    goto :goto_2

    :cond_6
    move v0, v2

    :cond_7
    :goto_2
    or-int p2, v3, v0

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez p2, :cond_8

    sget-object p2, Lv0/n;->a:Lv0/U;

    if-ne v0, p2, :cond_9

    :cond_8
    new-instance v0, Lr0/f;

    invoke-direct {v0, v1, p0, p3}, Lr0/f;-><init>(ZFLv0/Y;)V

    invoke-virtual {p1, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v0, Lr0/f;

    goto :goto_4

    :cond_a
    invoke-static {p0, v3}, LD1/f;->a(FF)Z

    move-result p2

    if-eqz p2, :cond_c

    invoke-static {v4, v5, v4, v5}, LO0/u;->c(JJ)Z

    move-result p2

    if-eqz p2, :cond_c

    if-eqz v1, :cond_b

    sget-object p0, Ls0/x;->c:Ls0/y;

    :goto_3
    move-object v0, p0

    goto :goto_4

    :cond_b
    sget-object p0, Ls0/x;->d:Ls0/y;

    goto :goto_3

    :cond_c
    new-instance p2, Ls0/y;

    invoke-direct {p2, v1, p0, v4, v5}, Ls0/y;-><init>(ZFJ)V

    move-object p0, p2

    goto :goto_3

    :goto_4
    invoke-virtual {p1, v2}, Lv0/r;->p(Z)V

    return-object v0
.end method
