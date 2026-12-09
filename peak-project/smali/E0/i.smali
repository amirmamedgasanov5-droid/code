.class public final LE0/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LE0/d;


# static fields
.field public static final M:Lo0/p;


# instance fields
.field public final I:Ljava/util/Map;

.field public final J:LO/L;

.field public K:LE0/k;

.field public final L:LE0/e;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LB4/b;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, LB4/b;-><init>(I)V

    new-instance v1, LE0/g;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, LE0/g;-><init>(I)V

    new-instance v2, Lo0/p;

    const/4 v3, 0x3

    invoke-direct {v2, v0, v3, v1}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    sput-object v2, LE0/i;->M:Lo0/p;

    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LE0/i;->I:Ljava/util/Map;

    sget-object p1, LO/T;->a:[J

    new-instance p1, LO/L;

    invoke-direct {p1}, LO/L;-><init>()V

    iput-object p1, p0, LE0/i;->J:LO/L;

    new-instance p1, LE0/e;

    const/4 v0, 0x0

    invoke-direct {p1, v0, p0}, LE0/e;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, LE0/i;->L:LE0/e;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;LD0/g;Lv0/r;I)V
    .locals 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    const v2, 0x1fcd8740

    invoke-virtual {p3, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, p4, 0x6

    if-nez v2, :cond_1

    invoke-virtual {p3, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, p4

    goto :goto_1

    :cond_1
    move v2, p4

    :goto_1
    and-int/lit8 v3, p4, 0x30

    if-nez v3, :cond_3

    invoke-virtual {p3, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v3, 0x20

    goto :goto_2

    :cond_2
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v2, v3

    :cond_3
    and-int/lit16 v3, p4, 0x180

    if-nez v3, :cond_5

    invoke-virtual {p3, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0x100

    goto :goto_3

    :cond_4
    const/16 v3, 0x80

    :goto_3
    or-int/2addr v2, v3

    :cond_5
    and-int/lit16 v3, v2, 0x93

    const/16 v4, 0x92

    if-eq v3, v4, :cond_6

    move v3, v0

    goto :goto_4

    :cond_6
    move v3, v1

    :goto_4
    and-int/2addr v0, v2

    invoke-virtual {p3, v0, v3}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p3, p1}, Lv0/r;->c0(Ljava/lang/Object;)V

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v0, v3, :cond_8

    iget-object v0, p0, LE0/i;->L:LE0/e;

    invoke-virtual {v0, p1}, LE0/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_7

    new-instance v4, LE0/n;

    iget-object v5, p0, LE0/i;->I:Ljava/util/Map;

    invoke-interface {v5, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    sget-object v6, LE0/m;->a:Lv0/U0;

    new-instance v6, LE0/l;

    invoke-direct {v6, v5, v0}, LE0/l;-><init>(Ljava/util/Map;LK4/c;)V

    invoke-direct {v4, v6}, LE0/n;-><init>(LE0/l;)V

    invoke-virtual {p3, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v0, v4

    goto :goto_5

    :cond_7
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Type of the key "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is not supported. On Android you can only use types which can be stored inside the Bundle."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_8
    :goto_5
    check-cast v0, LE0/n;

    sget-object v4, LE0/m;->a:Lv0/U0;

    invoke-virtual {v4, v0}, Lv0/U0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v4

    sget-object v5, LB2/b;->a:Lv0/o0;

    invoke-virtual {v5, v0}, Lv0/o0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v5

    filled-new-array {v4, v5}, [Lq/u0;

    move-result-object v4

    and-int/lit8 v2, v2, 0x70

    const/16 v5, 0x8

    or-int/2addr v2, v5

    invoke-static {v4, p2, p3, v2}, Lv0/b;->b([Lq/u0;LD0/g;Lv0/r;I)V

    sget-object v2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p3, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {p3, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v4, v5

    invoke-virtual {p3, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v4, v5

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_9

    if-ne v5, v3, :cond_a

    :cond_9
    new-instance v5, LE0/f;

    invoke-direct {v5, p0, p1, v0, v1}, LE0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p3, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v5, LK4/c;

    invoke-static {v2, v5, p3}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    iget-boolean v0, p3, Lv0/r;->y:Z

    if-eqz v0, :cond_b

    iget-object v0, p3, Lv0/r;->G:Lv0/B0;

    iget v0, v0, Lv0/B0;->i:I

    iget v2, p3, Lv0/r;->z:I

    if-ne v0, v2, :cond_b

    const/4 v0, -0x1

    iput v0, p3, Lv0/r;->z:I

    iput-boolean v1, p3, Lv0/r;->y:Z

    :cond_b
    invoke-virtual {p3, v1}, Lv0/r;->p(Z)V

    goto :goto_6

    :cond_c
    invoke-virtual {p3}, Lv0/r;->U()V

    :goto_6
    invoke-virtual {p3}, Lv0/r;->t()Lv0/p0;

    move-result-object p3

    if-eqz p3, :cond_d

    new-instance v6, LD0/d;

    const/4 v5, 0x1

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p4

    invoke-direct/range {v0 .. v5}, LD0/d;-><init>(LE0/d;Ljava/lang/Object;LD0/g;II)V

    iput-object v6, p3, Lv0/p0;->d:LK4/e;

    :cond_d
    return-void
.end method

.method public final b(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, LE0/i;->J:LO/L;

    invoke-virtual {v0, p1}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, LE0/i;->I:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
