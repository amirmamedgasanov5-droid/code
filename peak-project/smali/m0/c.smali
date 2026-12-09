.class public final Lm0/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lm0/f;


# instance fields
.field public final a:LD0/g;

.field public final b:LT/q0;

.field public final c:Lv0/g0;


# direct methods
.method public constructor <init>(LD0/g;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm0/c;->a:LD0/g;

    new-instance p1, LT/q0;

    invoke-direct {p1}, LT/q0;-><init>()V

    iput-object p1, p0, Lm0/c;->b:LT/q0;

    const/4 p1, 0x0

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Lm0/c;->c:Lv0/g0;

    return-void
.end method


# virtual methods
.method public final a(Lm0/e;LD4/j;)Ljava/lang/Object;
    .locals 4

    new-instance v0, Lm0/b;

    invoke-direct {v0, p1}, Lm0/b;-><init>(Lm0/e;)V

    new-instance p1, Lk0/f;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {p1, p0, v0, v1, v2}, Lk0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;LB4/d;I)V

    sget-object v0, LT/l0;->I:LT/l0;

    iget-object v2, p0, Lm0/c;->b:LT/q0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, LT/o0;

    invoke-direct {v3, v0, v2, p1, v1}, LT/o0;-><init>(LT/l0;LT/q0;LK4/c;LB4/d;)V

    invoke-static {v3, p2}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final b(LK4/a;Lv0/r;I)V
    .locals 8

    const v0, 0x2b25d11e

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p3

    goto :goto_1

    :cond_1
    move v0, p3

    :goto_1
    and-int/lit8 v1, p3, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p2, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit8 v1, v0, 0x13

    const/16 v2, 0x12

    if-eq v1, v2, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {p2, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_7

    iget-object v1, p0, Lm0/c;->c:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lm0/b;

    if-nez v3, :cond_6

    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_5

    new-instance v0, Lm0/a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p3, v1}, Lm0/a;-><init>(Lm0/c;LK4/a;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_5
    return-void

    :cond_6
    shl-int/lit8 v0, v0, 0x6

    and-int/lit16 v0, v0, 0x380

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-object v2, p0, Lm0/c;->a:LD0/g;

    iget-object v4, v3, Lm0/b;->a:Lm0/e;

    move-object v5, p1

    move-object v6, p2

    invoke-virtual/range {v2 .. v7}, LD0/g;->e(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_7
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_4
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_8

    new-instance v0, Lm0/a;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, p3, v1}, Lm0/a;-><init>(Lm0/c;LK4/a;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_8
    return-void
.end method
