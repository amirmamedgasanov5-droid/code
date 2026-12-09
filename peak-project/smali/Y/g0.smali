.class public abstract LY/g0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LY/i0;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LY/i0;

    sget-object v1, LY/i;->a:LY/b;

    sget-object v2, LH0/c;->R:LH0/g;

    invoke-direct {v0, v1, v2}, LY/i0;-><init>(LY/f;LH0/g;)V

    sput-object v0, LY/g0;->a:LY/i0;

    return-void
.end method

.method public static final a(LY/f;LH0/g;Lv0/r;I)LY/i0;
    .locals 5

    sget-object v0, LY/i;->a:LY/b;

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, LH0/c;->R:LH0/g;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const p0, -0x4000d2b7

    invoke-virtual {p2, p0}, Lv0/r;->Z(I)V

    invoke-virtual {p2, v1}, Lv0/r;->p(Z)V

    sget-object p0, LY/g0;->a:LY/i0;

    goto :goto_2

    :cond_0
    const v0, -0x40000c00    # -1.9996338f

    invoke-virtual {p2, v0}, Lv0/r;->Z(I)V

    and-int/lit8 v0, p3, 0xe

    xor-int/lit8 v0, v0, 0x6

    const/4 v2, 0x1

    const/4 v3, 0x4

    if-le v0, v3, :cond_1

    invoke-virtual {p2, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    and-int/lit8 v0, p3, 0x6

    if-ne v0, v3, :cond_3

    :cond_2
    move v0, v2

    goto :goto_0

    :cond_3
    move v0, v1

    :goto_0
    and-int/lit8 v3, p3, 0x70

    xor-int/lit8 v3, v3, 0x30

    const/16 v4, 0x20

    if-le v3, v4, :cond_4

    invoke-virtual {p2, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    :cond_4
    and-int/lit8 p3, p3, 0x30

    if-ne p3, v4, :cond_5

    goto :goto_1

    :cond_5
    move v2, v1

    :cond_6
    :goto_1
    or-int p3, v0, v2

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez p3, :cond_7

    sget-object p3, Lv0/n;->a:Lv0/U;

    if-ne v0, p3, :cond_8

    :cond_7
    new-instance v0, LY/i0;

    invoke-direct {v0, p0, p1}, LY/i0;-><init>(LY/f;LH0/g;)V

    invoke-virtual {p2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    move-object p0, v0

    check-cast p0, LY/i0;

    invoke-virtual {p2, v1}, Lv0/r;->p(Z)V

    :goto_2
    return-object p0
.end method
