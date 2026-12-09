.class public abstract LP3/n5;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Lx2/A;Ljava/lang/String;Ljava/util/List;LK4/c;LK4/c;LK4/c;LK4/c;LD0/g;I)V
    .locals 3

    and-int/lit8 v0, p8, 0x2

    sget-object v1, Ly4/s;->I:Ly4/s;

    if-eqz v0, :cond_0

    move-object p2, v1

    :cond_0
    and-int/lit8 v0, p8, 0x8

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    move-object p3, v1

    :cond_1
    and-int/lit8 v0, p8, 0x10

    if-eqz v0, :cond_2

    move-object p4, v1

    :cond_2
    and-int/lit8 v0, p8, 0x20

    if-eqz v0, :cond_3

    move-object p5, p3

    :cond_3
    and-int/lit8 p8, p8, 0x40

    if-eqz p8, :cond_4

    move-object p6, p4

    :cond_4
    new-instance p8, Ly2/j;

    iget-object v0, p0, Lx2/A;->f:Lx2/N;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-class v2, Ly2/i;

    invoke-static {v2}, Lx2/g;->c(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lx2/N;->b(Ljava/lang/String;)Lx2/M;

    move-result-object v0

    check-cast v0, Ly2/i;

    invoke-direct {p8, v0, p1, p7}, Ly2/j;-><init>(Ly2/i;Ljava/lang/String;LD0/g;)V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lx2/e;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p2, p2, Lx2/e;->a:Lx2/f;

    iget-object p7, p8, Lx2/x;->c:Ljava/util/LinkedHashMap;

    const-string v0, "name"

    invoke-interface {p7, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_5
    iput-object p3, p8, Ly2/j;->h:LK4/c;

    iput-object p4, p8, Ly2/j;->i:LK4/c;

    iput-object p5, p8, Ly2/j;->j:LK4/c;

    iput-object p6, p8, Ly2/j;->k:LK4/c;

    iput-object v1, p8, Ly2/j;->l:LK4/c;

    iget-object p0, p0, Lx2/A;->h:Ljava/util/ArrayList;

    invoke-virtual {p8}, Ly2/j;->a()Lx2/w;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
