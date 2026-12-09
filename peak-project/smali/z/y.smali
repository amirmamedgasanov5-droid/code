.class public final Lz/y;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lz/x;


# direct methods
.method public constructor <init>()V
    .locals 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object v1

    sget-object v6, Lz/f;->e:Landroid/util/Range;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Lz/O;->a()Lz/O;

    move-result-object v3

    new-instance v11, Lz/x;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v1}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v0

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sget-object v1, Lz/d0;->b:Lz/d0;

    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iget-object v2, v3, Lz/d0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v2, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v1, v5, v8}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    new-instance v9, Lz/d0;

    invoke-direct {v9, v1}, Lz/d0;-><init>(Landroid/util/ArrayMap;)V

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v5, -0x1

    move-object v2, v11

    move-object v3, v4

    move-object v4, v0

    invoke-direct/range {v2 .. v10}, Lz/x;-><init>(Ljava/util/ArrayList;Lz/P;ILandroid/util/Range;Ljava/util/ArrayList;ZLz/d0;Lz/m;)V

    iput-object v11, p0, Lz/y;->a:Lz/x;

    return-void
.end method
