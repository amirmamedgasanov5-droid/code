.class public final Lf1/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lh1/v;

.field public final b:Lx0/b;

.field public final c:Lx0/b;

.field public final d:Lx0/b;

.field public final e:Lx0/b;

.field public f:Z


# direct methods
.method public constructor <init>(Lh1/v;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf1/c;->a:Lh1/v;

    new-instance p1, Lx0/b;

    const/16 v0, 0x10

    new-array v1, v0, [Lg1/c;

    invoke-direct {p1, v1}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object p1, p0, Lf1/c;->b:Lx0/b;

    new-instance p1, Lx0/b;

    new-array v1, v0, [Lf1/f;

    invoke-direct {p1, v1}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object p1, p0, Lf1/c;->c:Lx0/b;

    new-instance p1, Lx0/b;

    new-array v1, v0, [Lg1/I;

    invoke-direct {p1, v1}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object p1, p0, Lf1/c;->d:Lx0/b;

    new-instance p1, Lx0/b;

    new-array v0, v0, [Lf1/f;

    invoke-direct {p1, v0}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object p1, p0, Lf1/c;->e:Lx0/b;

    return-void
.end method

.method public static b(LH0/p;Lf1/f;Ljava/util/HashSet;)V
    .locals 10

    iget-object v0, p0, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "visitSubtreeIf called on an unattached node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    new-instance v0, Lx0/b;

    const/16 v1, 0x10

    new-array v2, v1, [LH0/p;

    invoke-direct {v0, v2}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iget-object p0, p0, LH0/p;->I:LH0/p;

    iget-object v2, p0, LH0/p;->N:LH0/p;

    if-nez v2, :cond_1

    invoke-static {v0, p0}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v2}, Lx0/b;->b(Ljava/lang/Object;)V

    :goto_0
    iget p0, v0, Lx0/b;->K:I

    if-eqz p0, :cond_c

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, LH0/p;

    iget v2, p0, LH0/p;->L:I

    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_b

    move-object v2, p0

    :goto_1
    if-eqz v2, :cond_b

    iget v3, v2, LH0/p;->K:I

    and-int/lit8 v3, v3, 0x20

    if-eqz v3, :cond_a

    const/4 v3, 0x0

    move-object v4, v2

    move-object v5, v3

    :goto_2
    if-eqz v4, :cond_a

    instance-of v6, v4, Lf1/d;

    if-eqz v6, :cond_3

    check-cast v4, Lf1/d;

    instance-of v6, v4, Lg1/c;

    if-eqz v6, :cond_2

    move-object v6, v4

    check-cast v6, Lg1/c;

    iget-object v7, v6, Lg1/c;->W:LH0/o;

    instance-of v7, v7, LY/Q;

    if-eqz v7, :cond_2

    iget-object v6, v6, Lg1/c;->Y:Ljava/util/HashSet;

    invoke-virtual {v6, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {p2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_2
    invoke-interface {v4}, Lf1/d;->C()LO3/B4;

    move-result-object v4

    invoke-virtual {v4, p1}, LO3/B4;->a(Lf1/f;)Z

    move-result v4

    if-eqz v4, :cond_9

    goto :goto_0

    :cond_3
    iget v6, v4, LH0/p;->K:I

    and-int/lit8 v6, v6, 0x20

    if-eqz v6, :cond_9

    instance-of v6, v4, Lg1/n;

    if-eqz v6, :cond_9

    move-object v6, v4

    check-cast v6, Lg1/n;

    iget-object v6, v6, Lg1/n;->X:LH0/p;

    const/4 v7, 0x0

    :goto_3
    const/4 v8, 0x1

    if-eqz v6, :cond_8

    iget v9, v6, LH0/p;->K:I

    and-int/lit8 v9, v9, 0x20

    if-eqz v9, :cond_7

    add-int/lit8 v7, v7, 0x1

    if-ne v7, v8, :cond_4

    move-object v4, v6

    goto :goto_4

    :cond_4
    if-nez v5, :cond_5

    new-instance v5, Lx0/b;

    new-array v8, v1, [LH0/p;

    invoke-direct {v5, v8}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_5
    if-eqz v4, :cond_6

    invoke-virtual {v5, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v4, v3

    :cond_6
    invoke-virtual {v5, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_7
    :goto_4
    iget-object v6, v6, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_8
    if-ne v7, v8, :cond_9

    goto :goto_2

    :cond_9
    invoke-static {v5}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v4

    goto :goto_2

    :cond_a
    iget-object v2, v2, LH0/p;->N:LH0/p;

    goto :goto_1

    :cond_b
    invoke-static {v0, p0}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto/16 :goto_0

    :cond_c
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget-boolean v0, p0, Lf1/c;->f:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lf1/c;->f:Z

    new-instance v0, LH1/G;

    const/16 v1, 0x9

    invoke-direct {v0, v1, p0}, LH1/G;-><init>(ILjava/lang/Object;)V

    iget-object v1, p0, Lf1/c;->a:Lh1/v;

    iget-object v1, v1, Lh1/v;->d1:LO/H;

    invoke-virtual {v1, v0}, LO/H;->f(Ljava/lang/Object;)I

    move-result v2

    if-ltz v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1, v0}, LO/H;->a(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method
