.class public final LU/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LF0/v;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LF0/v;

    invoke-direct {v0}, LF0/v;-><init>()V

    iput-object v0, p0, LU/e;->a:LF0/v;

    return-void
.end method

.method public static b(LU/e;LK4/e;LD0/g;LK4/a;I)V
    .locals 6

    sget-object v3, LH0/n;->a:LH0/n;

    and-int/lit8 p4, p4, 0x8

    if-eqz p4, :cond_0

    const/4 p2, 0x0

    :cond_0
    move-object v4, p2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, LU/d;

    const/4 v2, 0x1

    move-object v0, p2

    move-object v1, p1

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, LU/d;-><init>(LK4/e;ZLH0/q;LK4/f;LK4/a;)V

    new-instance p1, LD0/g;

    const p3, 0x194839ac

    const/4 p4, 0x1

    invoke-direct {p1, p3, p2, p4}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    iget-object p0, p0, LU/e;->a:LF0/v;

    invoke-virtual {p0, p1}, LF0/v;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public final a(LU/c;Lv0/r;I)V
    .locals 6

    const v0, 0x4eb252f8

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p2, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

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

    const/4 v3, 0x0

    if-eq v1, v2, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    move v1, v3

    :goto_3
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {p2, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, LU/e;->a:LF0/v;

    invoke-virtual {v1}, LF0/v;->size()I

    move-result v2

    :goto_4
    if-ge v3, v2, :cond_6

    invoke-virtual {v1, v3}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LK4/f;

    and-int/lit8 v5, v0, 0xe

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, p1, p2, v5}, LK4/f;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_5
    invoke-virtual {p2}, Lv0/r;->U()V

    :cond_6
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_7

    new-instance v0, LD0/e;

    const/4 v1, 0x5

    invoke-direct {v0, p0, p1, p3, v1}, LD0/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_7
    return-void
.end method
