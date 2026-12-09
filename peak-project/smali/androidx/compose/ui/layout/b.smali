.class public abstract Landroidx/compose/ui/layout/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LO/y;

.field public static final b:[Le1/m0;

.field public static final c:LO/y;


# direct methods
.method static constructor <clinit>()V
    .locals 17

    const/4 v0, 0x7

    const/4 v1, 0x4

    const/4 v2, 0x2

    const/4 v3, 0x1

    new-instance v4, LO/y;

    const/16 v5, 0x8

    invoke-direct {v4, v5}, LO/y;-><init>(I)V

    sget-object v6, Le1/m0;->a:Le1/l0;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Le1/l0;->g:Le1/n0;

    invoke-virtual {v4, v3, v6}, LO/y;->h(ILjava/lang/Object;)V

    sget-object v7, Le1/l0;->f:Le1/n0;

    invoke-virtual {v4, v2, v7}, LO/y;->h(ILjava/lang/Object;)V

    sget-object v8, Le1/l0;->b:Le1/n0;

    invoke-virtual {v4, v1, v8}, LO/y;->h(ILjava/lang/Object;)V

    sget-object v9, Le1/l0;->d:Le1/n0;

    invoke-virtual {v4, v5, v9}, LO/y;->h(ILjava/lang/Object;)V

    sget-object v10, Le1/l0;->h:Le1/n0;

    const/16 v11, 0x10

    invoke-virtual {v4, v11, v10}, LO/y;->h(ILjava/lang/Object;)V

    sget-object v12, Le1/l0;->e:Le1/n0;

    const/16 v13, 0x20

    invoke-virtual {v4, v13, v12}, LO/y;->h(ILjava/lang/Object;)V

    sget-object v14, Le1/l0;->i:Le1/n0;

    const/16 v15, 0x40

    invoke-virtual {v4, v15, v14}, LO/y;->h(ILjava/lang/Object;)V

    sput-object v4, Landroidx/compose/ui/layout/b;->a:LO/y;

    const/16 v4, 0x9

    new-array v4, v4, [Le1/m0;

    const/16 v16, 0x0

    aput-object v6, v4, v16

    aput-object v7, v4, v3

    aput-object v8, v4, v2

    const/16 v16, 0x3

    aput-object v14, v4, v16

    aput-object v10, v4, v1

    const/16 v16, 0x5

    aput-object v12, v4, v16

    const/16 v16, 0x6

    aput-object v9, v4, v16

    sget-object v16, Le1/l0;->j:Le1/n0;

    aput-object v16, v4, v0

    sget-object v16, Le1/l0;->c:Le1/n0;

    aput-object v16, v4, v5

    sput-object v4, Landroidx/compose/ui/layout/b;->b:[Le1/m0;

    new-instance v4, LO/y;

    invoke-direct {v4, v0}, LO/y;-><init>(I)V

    invoke-virtual {v4, v3, v6}, LO/y;->h(ILjava/lang/Object;)V

    invoke-virtual {v4, v2, v7}, LO/y;->h(ILjava/lang/Object;)V

    invoke-virtual {v4, v1, v8}, LO/y;->h(ILjava/lang/Object;)V

    invoke-virtual {v4, v11, v10}, LO/y;->h(ILjava/lang/Object;)V

    invoke-virtual {v4, v15, v14}, LO/y;->h(ILjava/lang/Object;)V

    invoke-virtual {v4, v13, v12}, LO/y;->h(ILjava/lang/Object;)V

    invoke-virtual {v4, v5, v9}, LO/y;->h(ILjava/lang/Object;)V

    sput-object v4, Landroidx/compose/ui/layout/b;->c:LO/y;

    return-void
.end method

.method public static final a(Lg1/N;Le1/o;JII)V
    .locals 6

    const-wide/16 v0, -0x1

    invoke-static {p2, p3, v0, v1}, Le1/d0;->h(JJ)Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x30

    ushr-long v0, p2, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    long-to-int v0, v0

    int-to-float v0, v0

    const/16 v1, 0x20

    ushr-long v4, p2, v1

    and-long/2addr v4, v2

    long-to-int v1, v4

    int-to-float v1, v1

    const/16 v4, 0x10

    ushr-long v4, p2, v4

    and-long/2addr v4, v2

    long-to-int v4, v4

    sub-int/2addr p4, v4

    int-to-float p4, p4

    and-long/2addr p2, v2

    long-to-int p2, p2

    sub-int/2addr p5, p2

    int-to-float p2, p5

    iget-object p3, p1, Le1/o;->b:Le1/n;

    invoke-virtual {p0, p3, v0}, Lg1/N;->c(Le1/n;F)V

    iget-object p3, p1, Le1/o;->c:Le1/n;

    invoke-virtual {p0, p3, v1}, Lg1/N;->c(Le1/n;F)V

    iget-object p3, p1, Le1/o;->d:Le1/n;

    invoke-virtual {p0, p3, p4}, Lg1/N;->c(Le1/n;F)V

    iget-object p1, p1, Le1/o;->e:Le1/n;

    invoke-virtual {p0, p1, p2}, Lg1/N;->c(Le1/n;F)V

    :cond_0
    return-void
.end method

.method public static final b(Le1/p;)LH0/q;
    .locals 1

    new-instance v0, Landroidx/compose/ui/layout/RulerProviderModifierElement;

    invoke-direct {v0, p0}, Landroidx/compose/ui/layout/RulerProviderModifierElement;-><init>(Le1/p;)V

    return-object v0
.end method
