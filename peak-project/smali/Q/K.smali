.class public abstract LQ/K;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LR/E0;

.field public static final b:LR/i0;

.field public static final c:LR/i0;

.field public static final d:LR/i0;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    sget-object v0, LQ/c;->P:LQ/c;

    sget-object v1, LQ/c;->Q:LQ/c;

    new-instance v2, LR/E0;

    invoke-direct {v2, v0, v1}, LR/E0;-><init>(LK4/c;LK4/c;)V

    sput-object v2, LQ/K;->a:LR/E0;

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/high16 v2, 0x43c80000    # 400.0f

    const/4 v3, 0x5

    invoke-static {v1, v2, v0, v3}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v0

    sput-object v0, LQ/K;->b:LR/i0;

    const/4 v0, 0x1

    int-to-long v3, v0

    const/16 v5, 0x20

    shl-long v5, v3, v5

    const-wide v7, 0xffffffffL

    and-long/2addr v3, v7

    or-long/2addr v3, v5

    new-instance v5, LD1/j;

    invoke-direct {v5, v3, v4}, LD1/j;-><init>(J)V

    invoke-static {v1, v2, v5, v0}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v5

    sput-object v5, LQ/K;->c:LR/i0;

    new-instance v5, LD1/l;

    invoke-direct {v5, v3, v4}, LD1/l;-><init>(J)V

    invoke-static {v1, v2, v5, v0}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v0

    sput-object v0, LQ/K;->d:LR/i0;

    return-void
.end method

.method public static final a(LH0/d;LK4/c;LR/z;Z)LQ/P;
    .locals 10

    new-instance v0, LQ/P;

    new-instance v9, LQ/c0;

    new-instance v4, LQ/A;

    invoke-direct {v4, p0, p1, p2, p3}, LQ/A;-><init>(LH0/d;LK4/c;LR/z;Z)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/16 v8, 0x3b

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, LQ/c0;-><init>(LQ/S;LQ/a0;LQ/A;LQ/X;ZLjava/util/LinkedHashMap;I)V

    invoke-direct {v0, v9}, LQ/P;-><init>(LQ/c0;)V

    return-object v0
.end method

.method public static b(LR/i0;I)LQ/P;
    .locals 5

    const/4 v0, 0x1

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    int-to-long p0, v0

    const/16 v1, 0x20

    shl-long v1, p0, v1

    const-wide v3, 0xffffffffL

    and-long/2addr p0, v3

    or-long/2addr p0, v1

    new-instance v1, LD1/l;

    invoke-direct {v1, p0, p1}, LD1/l;-><init>(J)V

    const/4 p0, 0x0

    const/high16 p1, 0x43c80000    # 400.0f

    invoke-static {p0, p1, v1, v0}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object p0

    :cond_0
    sget-object p1, LH0/c;->T:LH0/g;

    sget-object v1, LQ/c;->T:LQ/c;

    sget-object v2, LH0/c;->R:LH0/g;

    invoke-static {p1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object p1, LH0/c;->J:LH0/h;

    goto :goto_0

    :cond_1
    invoke-static {p1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, LH0/c;->P:LH0/h;

    goto :goto_0

    :cond_2
    sget-object p1, LH0/c;->M:LH0/h;

    :goto_0
    new-instance v2, LQ/J;

    const/4 v3, 0x1

    invoke-direct {v2, v3, v1}, LQ/J;-><init>(ILK4/c;)V

    invoke-static {p1, v2, p0, v0}, LQ/K;->a(LH0/d;LK4/c;LR/z;Z)LQ/P;

    move-result-object p0

    return-object p0
.end method

.method public static c(LR/D0;I)LQ/P;
    .locals 10

    and-int/lit8 p1, p1, 0x1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 p0, 0x5

    const/4 p1, 0x0

    const/high16 v1, 0x43c80000    # 400.0f

    invoke-static {v0, v1, p1, p0}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object p0

    :cond_0
    new-instance p1, LQ/P;

    new-instance v9, LQ/c0;

    new-instance v2, LQ/S;

    invoke-direct {v2, v0, p0}, LQ/S;-><init>(FLR/z;)V

    const/4 v5, 0x0

    const/16 v8, 0x3e

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, LQ/c0;-><init>(LQ/S;LQ/a0;LQ/A;LQ/X;ZLjava/util/LinkedHashMap;I)V

    invoke-direct {p1, v9}, LQ/P;-><init>(LQ/c0;)V

    return-object p1
.end method

.method public static d(LR/D0;I)LQ/Q;
    .locals 10

    and-int/lit8 p1, p1, 0x1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 p0, 0x5

    const/4 p1, 0x0

    const/high16 v1, 0x43c80000    # 400.0f

    invoke-static {v0, v1, p1, p0}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object p0

    :cond_0
    new-instance p1, LQ/Q;

    new-instance v9, LQ/c0;

    new-instance v2, LQ/S;

    invoke-direct {v2, v0, p0}, LQ/S;-><init>(FLR/z;)V

    const/4 v5, 0x0

    const/16 v8, 0x3e

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, LQ/c0;-><init>(LQ/S;LQ/a0;LQ/A;LQ/X;ZLjava/util/LinkedHashMap;I)V

    invoke-direct {p1, v9}, LQ/Q;-><init>(LQ/c0;)V

    return-object p1
.end method

.method public static final e(FJLR/z;)LQ/P;
    .locals 10

    new-instance v0, LQ/P;

    new-instance v9, LQ/c0;

    new-instance v5, LQ/X;

    invoke-direct {v5, p0, p1, p2, p3}, LQ/X;-><init>(FJLR/z;)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v8, 0x37

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, LQ/c0;-><init>(LQ/S;LQ/a0;LQ/A;LQ/X;ZLjava/util/LinkedHashMap;I)V

    invoke-direct {v0, v9}, LQ/P;-><init>(LQ/c0;)V

    return-object v0
.end method

.method public static f(LR/D0;F)LQ/Q;
    .locals 12

    sget-wide v0, LO0/T;->b:J

    new-instance v2, LQ/Q;

    new-instance v11, LQ/c0;

    new-instance v7, LQ/X;

    invoke-direct {v7, p1, v0, v1, p0}, LQ/X;-><init>(FJLR/z;)V

    const/4 v6, 0x0

    const/16 v10, 0x37

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v3, v11

    invoke-direct/range {v3 .. v10}, LQ/c0;-><init>(LQ/S;LQ/a0;LQ/A;LQ/X;ZLjava/util/LinkedHashMap;I)V

    invoke-direct {v2, v11}, LQ/Q;-><init>(LQ/c0;)V

    return-object v2
.end method

.method public static final g(LH0/d;LK4/c;LR/z;Z)LQ/Q;
    .locals 10

    new-instance v0, LQ/Q;

    new-instance v9, LQ/c0;

    new-instance v4, LQ/A;

    invoke-direct {v4, p0, p1, p2, p3}, LQ/A;-><init>(LH0/d;LK4/c;LR/z;Z)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/16 v8, 0x3b

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, LQ/c0;-><init>(LQ/S;LQ/a0;LQ/A;LQ/X;ZLjava/util/LinkedHashMap;I)V

    invoke-direct {v0, v9}, LQ/Q;-><init>(LQ/c0;)V

    return-object v0
.end method

.method public static h(LR/i0;I)LQ/Q;
    .locals 5

    const/4 v0, 0x1

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    int-to-long p0, v0

    const/16 v1, 0x20

    shl-long v1, p0, v1

    const-wide v3, 0xffffffffL

    and-long/2addr p0, v3

    or-long/2addr p0, v1

    new-instance v1, LD1/l;

    invoke-direct {v1, p0, p1}, LD1/l;-><init>(J)V

    const/4 p0, 0x0

    const/high16 p1, 0x43c80000    # 400.0f

    invoke-static {p0, p1, v1, v0}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object p0

    :cond_0
    sget-object p1, LH0/c;->T:LH0/g;

    sget-object v1, LQ/c;->V:LQ/c;

    sget-object v2, LH0/c;->R:LH0/g;

    invoke-static {p1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object p1, LH0/c;->J:LH0/h;

    goto :goto_0

    :cond_1
    invoke-static {p1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, LH0/c;->P:LH0/h;

    goto :goto_0

    :cond_2
    sget-object p1, LH0/c;->M:LH0/h;

    :goto_0
    new-instance v2, LQ/J;

    const/4 v3, 0x3

    invoke-direct {v2, v3, v1}, LQ/J;-><init>(ILK4/c;)V

    invoke-static {p1, v2, p0, v0}, LQ/K;->g(LH0/d;LK4/c;LR/z;Z)LQ/Q;

    move-result-object p0

    return-object p0
.end method

.method public static final i(LR/i0;LK4/c;)LQ/P;
    .locals 10

    new-instance v0, LQ/J;

    const/4 v1, 0x4

    invoke-direct {v0, v1, p1}, LQ/J;-><init>(ILK4/c;)V

    new-instance p1, LQ/P;

    new-instance v9, LQ/c0;

    new-instance v3, LQ/a0;

    invoke-direct {v3, v0, p0}, LQ/a0;-><init>(LK4/c;LR/z;)V

    const/4 v5, 0x0

    const/16 v8, 0x3d

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, LQ/c0;-><init>(LQ/S;LQ/a0;LQ/A;LQ/X;ZLjava/util/LinkedHashMap;I)V

    invoke-direct {p1, v9}, LQ/P;-><init>(LQ/c0;)V

    return-object p1
.end method

.method public static final j(LR/i0;LK4/c;)LQ/P;
    .locals 10

    new-instance v0, LQ/J;

    const/4 v1, 0x5

    invoke-direct {v0, v1, p1}, LQ/J;-><init>(ILK4/c;)V

    new-instance p1, LQ/P;

    new-instance v9, LQ/c0;

    new-instance v3, LQ/a0;

    invoke-direct {v3, v0, p0}, LQ/a0;-><init>(LK4/c;LR/z;)V

    const/4 v5, 0x0

    const/16 v8, 0x3d

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, LQ/c0;-><init>(LQ/S;LQ/a0;LQ/A;LQ/X;ZLjava/util/LinkedHashMap;I)V

    invoke-direct {p1, v9}, LQ/P;-><init>(LQ/c0;)V

    return-object p1
.end method

.method public static final k(LK4/c;LR/z;)LQ/Q;
    .locals 10

    new-instance v0, LQ/J;

    const/4 v1, 0x6

    invoke-direct {v0, v1, p0}, LQ/J;-><init>(ILK4/c;)V

    new-instance p0, LQ/Q;

    new-instance v9, LQ/c0;

    new-instance v3, LQ/a0;

    invoke-direct {v3, v0, p1}, LQ/a0;-><init>(LK4/c;LR/z;)V

    const/4 v5, 0x0

    const/16 v8, 0x3d

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, LQ/c0;-><init>(LQ/S;LQ/a0;LQ/A;LQ/X;ZLjava/util/LinkedHashMap;I)V

    invoke-direct {p0, v9}, LQ/Q;-><init>(LQ/c0;)V

    return-object p0
.end method

.method public static final l(LK4/c;LR/z;)LQ/Q;
    .locals 10

    new-instance v0, LQ/J;

    const/4 v1, 0x7

    invoke-direct {v0, v1, p0}, LQ/J;-><init>(ILK4/c;)V

    new-instance p0, LQ/Q;

    new-instance v9, LQ/c0;

    new-instance v3, LQ/a0;

    invoke-direct {v3, v0, p1}, LQ/a0;-><init>(LK4/c;LR/z;)V

    const/4 v5, 0x0

    const/16 v8, 0x3d

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, LQ/c0;-><init>(LQ/S;LQ/a0;LQ/A;LQ/X;ZLjava/util/LinkedHashMap;I)V

    invoke-direct {p0, v9}, LQ/Q;-><init>(LQ/c0;)V

    return-object p0
.end method
