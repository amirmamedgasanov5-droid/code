.class public abstract LE0/p;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lo0/p;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LB4/b;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, LB4/b;-><init>(I)V

    new-instance v1, LE0/g;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, LE0/g;-><init>(I)V

    new-instance v2, Lo0/p;

    const/4 v3, 0x3

    invoke-direct {v2, v0, v3, v1}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    sput-object v2, LE0/p;->a:Lo0/p;

    return-void
.end method

.method public static final a(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " cannot be saved using the current SaveableStateRegistry. The default implementation only supports types which can be stored inside the Bundle. Please consider implementing a custom Saver for this class and pass it to rememberSaveable()."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final b([Ljava/lang/Object;LK4/a;Lv0/r;)Ljava/lang/Object;
    .locals 7

    array-length v0, p0

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    sget-object v2, LE0/p;->a:Lo0/p;

    const/16 v5, 0xd80

    const/4 v6, 0x0

    move-object v3, p1

    move-object v4, p2

    invoke-static/range {v1 .. v6}, LE0/p;->d([Ljava/lang/Object;Lo0/p;LK4/a;Lv0/r;II)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final c([Ljava/lang/Object;Lo0/p;LK4/a;Lv0/r;I)Ljava/lang/Object;
    .locals 7

    array-length v0, p0

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    shl-int/lit8 p0, p4, 0x3

    and-int/lit16 p0, p0, 0x1c00

    const/16 p4, 0x180

    or-int v5, p4, p0

    const/4 v6, 0x0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-static/range {v1 .. v6}, LE0/p;->d([Ljava/lang/Object;Lo0/p;LK4/a;Lv0/r;II)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final d([Ljava/lang/Object;Lo0/p;LK4/a;Lv0/r;II)Ljava/lang/Object;
    .locals 10

    and-int/lit8 p5, p5, 0x2

    if-eqz p5, :cond_0

    sget-object p1, LE0/p;->a:Lo0/p;

    :cond_0
    iget-wide v0, p3, Lv0/r;->T:J

    const/16 p5, 0x24

    invoke-static {p5}, LO3/F3;->a(I)V

    invoke-static {v0, v1, p5}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object p5

    const-string v0, "toString(...)"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "null cannot be cast to non-null type androidx.compose.runtime.saveable.Saver<T of androidx.compose.runtime.saveable.RememberSaveableKt.rememberSaveable, kotlin.Any>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, LE0/m;->a:Lv0/U0;

    invoke-virtual {p3, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, LE0/k;

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v7, Lv0/n;->a:Lv0/U;

    const/4 v8, 0x0

    if-ne v0, v7, :cond_3

    if-eqz v6, :cond_1

    invoke-interface {v6, p5}, LE0/k;->h(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, p1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v1, LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v8

    :goto_0
    if-nez v0, :cond_2

    invoke-interface {p2}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    :cond_2
    move-object v4, v0

    new-instance v9, LE0/c;

    move-object v0, v9

    move-object v1, p1

    move-object v2, v6

    move-object v3, p5

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, LE0/c;-><init>(LE0/o;LE0/k;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)V

    invoke-virtual {p3, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    move-object v1, v0

    check-cast v1, LE0/c;

    iget-object v0, v1, LE0/c;->M:[Ljava/lang/Object;

    invoke-static {p0, v0}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v8, v1, LE0/c;->L:Ljava/lang/Object;

    :cond_4
    if-nez v8, :cond_5

    invoke-interface {p2}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v8

    :cond_5
    invoke-virtual {p3, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result p2

    and-int/lit8 v0, p4, 0x70

    xor-int/lit8 v0, v0, 0x30

    const/16 v2, 0x20

    if-le v0, v2, :cond_6

    invoke-virtual {p3, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    :cond_6
    and-int/lit8 p4, p4, 0x30

    if-ne p4, v2, :cond_8

    :cond_7
    const/4 p4, 0x1

    goto :goto_1

    :cond_8
    const/4 p4, 0x0

    :goto_1
    or-int/2addr p2, p4

    invoke-virtual {p3, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result p4

    or-int/2addr p2, p4

    invoke-virtual {p3, p5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p4

    or-int/2addr p2, p4

    invoke-virtual {p3, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result p4

    or-int/2addr p2, p4

    invoke-virtual {p3, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result p4

    or-int/2addr p2, p4

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p4

    if-nez p2, :cond_9

    if-ne p4, v7, :cond_a

    :cond_9
    new-instance p4, LE0/b;

    const/4 v7, 0x0

    move-object v0, p4

    move-object v2, p1

    move-object v3, v6

    move-object v4, p5

    move-object v5, v8

    move-object v6, p0

    invoke-direct/range {v0 .. v7}, LE0/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p3, p4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast p4, LK4/a;

    invoke-static {p4, p3}, Lv0/b;->g(LK4/a;Lv0/r;)V

    return-object v8
.end method

.method public static final e(Lv0/r;)LE0/i;
    .locals 5

    const v0, 0x753e2915

    invoke-virtual {p0, v0}, Lv0/r;->Z(I)V

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v2, LE0/i;->M:Lo0/p;

    invoke-virtual {p0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-ne v3, v4, :cond_0

    new-instance v3, LB2/a;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, LB2/a;-><init>(I)V

    invoke-virtual {p0, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    check-cast v3, LK4/a;

    const/16 v4, 0x180

    invoke-static {v1, v2, v3, p0, v4}, LE0/p;->c([Ljava/lang/Object;Lo0/p;LK4/a;Lv0/r;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LE0/i;

    sget-object v2, LE0/m;->a:Lv0/U0;

    invoke-virtual {p0, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LE0/k;

    iput-object v2, v1, LE0/i;->K:LE0/k;

    invoke-virtual {p0, v0}, Lv0/r;->p(Z)V

    return-object v1
.end method
