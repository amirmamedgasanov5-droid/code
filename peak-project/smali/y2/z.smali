.class public final Ly2/z;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:LR/x0;

.field public final synthetic N:Lx2/C;

.field public final synthetic O:Ljava/util/Map;

.field public final synthetic P:Lv0/T0;

.field public final synthetic Q:Ly2/i;


# direct methods
.method public constructor <init>(LR/x0;Lx2/C;Ljava/util/Map;Lv0/T0;Ly2/i;LB4/d;)V
    .locals 0

    iput-object p1, p0, Ly2/z;->M:LR/x0;

    iput-object p2, p0, Ly2/z;->N:Lx2/C;

    iput-object p3, p0, Ly2/z;->O:Ljava/util/Map;

    iput-object p4, p0, Ly2/z;->P:Lv0/T0;

    iput-object p5, p0, Ly2/z;->Q:Ly2/i;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance p2, Ly2/z;

    iget-object v4, p0, Ly2/z;->P:Lv0/T0;

    iget-object v5, p0, Ly2/z;->Q:Ly2/i;

    iget-object v1, p0, Ly2/z;->M:LR/x0;

    iget-object v2, p0, Ly2/z;->N:Lx2/C;

    iget-object v3, p0, Ly2/z;->O:Ljava/util/Map;

    move-object v0, p2

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Ly2/z;-><init>(LR/x0;Lx2/C;Ljava/util/Map;Lv0/T0;Ly2/i;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Ly2/z;->M:LR/x0;

    iget-object v0, p1, LR/x0;->a:LG0/a;

    invoke-virtual {v0}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v0

    iget-object p1, p1, LR/x0;->d:Lv0/g0;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Ly2/z;->N:Lx2/C;

    iget-object v1, v0, Lx2/C;->g:Ly4/j;

    invoke-virtual {v1}, Ly4/j;->j()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/k;

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    iget-object v0, v0, Lx2/C;->g:Ly4/j;

    invoke-virtual {v0}, Ly4/j;->j()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/k;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_0
    iget-object v0, p0, Ly2/z;->P:Lv0/T0;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/k;

    iget-object v2, p0, Ly2/z;->Q:Ly2/i;

    invoke-virtual {v2}, Lx2/M;->b()Lx2/m;

    move-result-object v2

    invoke-virtual {v2, v1}, Lx2/m;->b(Lx2/k;)V

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v1, p0, Ly2/z;->O:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lx2/k;

    iget-object v5, v5, Lx2/k;->N:Ljava/lang/String;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_4
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Ly2/z;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Ly2/z;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Ly2/z;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
