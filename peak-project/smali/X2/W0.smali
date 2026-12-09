.class public final LX2/W0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:LY2/i;

.field public final synthetic J:LY2/g;

.field public final synthetic K:LY2/h;


# direct methods
.method public constructor <init>(LY2/i;LY2/g;LY2/h;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/W0;->I:LY2/i;

    iput-object p2, p0, LX2/W0;->J:LY2/g;

    iput-object p3, p0, LX2/W0;->K:LY2/h;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 15

    iget-object v0, p0, LX2/W0;->J:LY2/g;

    iget-object v1, p0, LX2/W0;->K:LY2/h;

    iget-wide v1, v1, LY2/h;->a:J

    iget-object v3, p0, LX2/W0;->I:LY2/i;

    invoke-virtual {v3}, LY2/i;->c()Ljava/util/List;

    move-result-object v4

    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v4, v6}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LY2/g;

    iget-wide v8, v7, LY2/g;->a:J

    iget-wide v10, v0, LY2/g;->a:J

    cmp-long v8, v8, v10

    if-eqz v8, :cond_0

    goto :goto_2

    :cond_0
    new-instance v8, Ljava/util/ArrayList;

    iget-object v9, v7, LY2/g;->c:Ljava/util/List;

    invoke-static {v9, v6}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v8, v10}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, LY2/h;

    iget-wide v11, v10, LY2/h;->a:J

    cmp-long v11, v11, v1

    if-nez v11, :cond_1

    iget-boolean v11, v10, LY2/h;->d:Z

    xor-int/lit8 v11, v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x7

    invoke-static {v10, v12, v13, v11, v14}, LY2/h;->a(LY2/h;FIZI)LY2/h;

    move-result-object v10

    :cond_1
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-static {v7, v8}, LY2/g;->a(LY2/g;Ljava/util/ArrayList;)LY2/g;

    move-result-object v7

    :goto_2
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    invoke-virtual {v3, v5}, LY2/i;->h(Ljava/util/List;)V

    invoke-virtual {v3}, LY2/i;->e()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
