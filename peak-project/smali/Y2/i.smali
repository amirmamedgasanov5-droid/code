.class public final LY2/i;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LY2/l;

.field public final b:Lv0/g0;

.field public final c:Lv0/e0;

.field public final d:Lv0/e0;

.field public final e:Lv0/e0;

.field public final f:Lv0/g0;

.field public g:J


# direct methods
.method public constructor <init>(LY2/l;)V
    .locals 7

    const-string v0, "store"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LY2/i;->a:LY2/l;

    sget-object v0, Ly4/s;->I:Ly4/s;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, LY2/i;->b:Lv0/g0;

    new-instance v0, Lv0/e0;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Lv0/e0;-><init>(J)V

    iput-object v0, p0, LY2/i;->c:Lv0/e0;

    new-instance v0, Lv0/e0;

    invoke-direct {v0, v1, v2}, Lv0/e0;-><init>(J)V

    iput-object v0, p0, LY2/i;->d:Lv0/e0;

    new-instance v3, Lv0/e0;

    invoke-direct {v3, v1, v2}, Lv0/e0;-><init>(J)V

    iput-object v3, p0, LY2/i;->e:Lv0/e0;

    const/4 v3, 0x0

    invoke-static {v3}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v3

    iput-object v3, p0, LY2/i;->f:Lv0/g0;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/16 v5, 0x3e8

    int-to-long v5, v5

    mul-long/2addr v3, v5

    iput-wide v3, p0, LY2/i;->g:J

    invoke-virtual {p1}, LY2/l;->d()LY2/k;

    move-result-object p1

    iget-object v3, p1, LY2/k;->d:Ljava/lang/Object;

    invoke-virtual {p0, v3}, LY2/i;->h(Ljava/util/List;)V

    iget-wide v3, p1, LY2/k;->c:J

    invoke-virtual {p0, v3, v4}, LY2/i;->g(J)V

    iget-wide v3, p1, LY2/k;->a:J

    invoke-virtual {v0, v3, v4}, Lv0/e0;->i(J)V

    iget-wide v3, p1, LY2/k;->b:J

    invoke-virtual {p0, v3, v4}, LY2/i;->i(J)V

    invoke-virtual {p0}, LY2/i;->c()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LY2/g;

    iget-wide v3, v0, LY2/g;->a:J

    iget-object v0, p0, LY2/i;->c:Lv0/e0;

    invoke-virtual {v0}, Lv0/e0;->h()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_1

    goto :goto_1

    :cond_2
    :goto_0
    invoke-virtual {p0}, LY2/i;->c()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LY2/g;

    if-eqz p1, :cond_3

    iget-wide v1, p1, LY2/g;->a:J

    :cond_3
    invoke-virtual {p0, v1, v2}, LY2/i;->g(J)V

    :goto_1
    return-void
.end method


# virtual methods
.method public final a(J)V
    .locals 13

    invoke-virtual {p0}, LY2/i;->c()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LY2/g;

    iget-wide v4, v3, LY2/g;->a:J

    cmp-long v4, v4, p1

    if-eqz v4, :cond_0

    goto :goto_4

    :cond_0
    iget-object v4, v3, LY2/g;->c:Ljava/util/List;

    invoke-static {v4}, Ly4/l;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LY2/h;

    new-instance v12, LY2/h;

    iget-wide v6, p0, LY2/i;->g:J

    const-wide/16 v8, 0x1

    add-long v9, v6, v8

    iput-wide v9, p0, LY2/i;->g:J

    if-eqz v5, :cond_1

    iget v6, v5, LY2/h;->b:F

    :goto_1
    move v7, v6

    goto :goto_2

    :cond_1
    const/high16 v6, 0x41a00000    # 20.0f

    goto :goto_1

    :goto_2
    if-eqz v5, :cond_2

    iget v5, v5, LY2/h;->c:I

    move v8, v5

    goto :goto_3

    :cond_2
    move v8, v2

    :goto_3
    const/4 v11, 0x0

    move-object v6, v12

    invoke-direct/range {v6 .. v11}, LY2/h;-><init>(FIJZ)V

    invoke-static {v4, v12}, Ly4/l;->D(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-static {v3, v4}, LY2/g;->a(LY2/g;Ljava/util/ArrayList;)LY2/g;

    move-result-object v3

    :goto_4
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    invoke-virtual {p0, v1}, LY2/i;->h(Ljava/util/List;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, LY2/i;->i(J)V

    invoke-virtual {p0}, LY2/i;->e()V

    return-void
.end method

.method public final b()LY2/g;
    .locals 6

    invoke-virtual {p0}, LY2/i;->c()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, LY2/g;

    iget-wide v2, v2, LY2/g;->a:J

    iget-object v4, p0, LY2/i;->c:Lv0/e0;

    invoke-virtual {v4}, Lv0/e0;->h()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    check-cast v1, LY2/g;

    return-object v1
.end method

.method public final c()Ljava/util/List;
    .locals 1

    iget-object v0, p0, LY2/i;->b:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final d()Ljava/util/ArrayList;
    .locals 7

    invoke-virtual {p0}, LY2/i;->c()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, LY2/g;

    iget-wide v3, v3, LY2/g;->a:J

    iget-object v5, p0, LY2/i;->c:Lv0/e0;

    invoke-virtual {v5}, Lv0/e0;->h()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-eqz v3, :cond_0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public final e()V
    .locals 14

    iget-object v0, p0, LY2/i;->d:Lv0/e0;

    invoke-virtual {v0}, Lv0/e0;->h()J

    move-result-wide v0

    iget-object v2, p0, LY2/i;->e:Lv0/e0;

    invoke-virtual {v2}, Lv0/e0;->h()J

    move-result-wide v2

    iget-object v4, p0, LY2/i;->c:Lv0/e0;

    invoke-virtual {v4}, Lv0/e0;->h()J

    move-result-wide v4

    invoke-virtual {p0}, LY2/i;->c()Ljava/util/List;

    move-result-object v6

    const-string v7, "exercises"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v8, p0, LY2/i;->a:LY2/l;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    const-string v10, "startedAt"

    invoke-virtual {v9, v10, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "lastSetAt"

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "activeId"

    invoke-virtual {v0, v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LY2/g;

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    iget-wide v5, v3, LY2/g;->a:J

    const-string v9, "id"

    invoke-virtual {v4, v9, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "name"

    iget-object v6, v3, LY2/g;->b:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    iget-object v3, v3, LY2/g;->c:Ljava/util/List;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LY2/h;

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    iget-wide v11, v6, LY2/h;->a:J

    invoke-virtual {v10, v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v10

    iget v11, v6, LY2/h;->b:F

    float-to-double v11, v11

    const-string v13, "w"

    invoke-virtual {v10, v13, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v10

    const-string v11, "r"

    iget v12, v6, LY2/h;->c:I

    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v10

    const-string v11, "wu"

    iget-boolean v6, v6, LY2/h;->d:Z

    invoke-virtual {v10, v11, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1

    :cond_0
    const-string v3, "sets"

    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, v8, LY2/l;->b:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "current"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final f(J)V
    .locals 5

    invoke-virtual {p0}, LY2/i;->c()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, LY2/g;

    iget-wide v3, v3, LY2/g;->a:J

    cmp-long v3, v3, p1

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v1}, LY2/i;->h(Ljava/util/List;)V

    iget-object v0, p0, LY2/i;->c:Lv0/e0;

    invoke-virtual {v0}, Lv0/e0;->h()J

    move-result-wide v0

    cmp-long p1, v0, p1

    const-wide/16 v0, 0x0

    if-nez p1, :cond_3

    invoke-virtual {p0}, LY2/i;->c()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LY2/g;

    if-eqz p1, :cond_2

    iget-wide p1, p1, LY2/g;->a:J

    goto :goto_1

    :cond_2
    move-wide p1, v0

    :goto_1
    invoke-virtual {p0, p1, p2}, LY2/i;->g(J)V

    :cond_3
    invoke-virtual {p0}, LY2/i;->c()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, LY2/i;->d:Lv0/e0;

    invoke-virtual {p1, v0, v1}, Lv0/e0;->i(J)V

    invoke-virtual {p0, v0, v1}, LY2/i;->i(J)V

    :cond_4
    invoke-virtual {p0}, LY2/i;->e()V

    return-void
.end method

.method public final g(J)V
    .locals 1

    iget-object v0, p0, LY2/i;->c:Lv0/e0;

    invoke-virtual {v0, p1, p2}, Lv0/e0;->i(J)V

    return-void
.end method

.method public final h(Ljava/util/List;)V
    .locals 1

    iget-object v0, p0, LY2/i;->b:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final i(J)V
    .locals 1

    iget-object v0, p0, LY2/i;->e:Lv0/e0;

    invoke-virtual {v0, p1, p2}, Lv0/e0;->i(J)V

    return-void
.end method

.method public final j(JJFI)V
    .locals 9

    invoke-virtual {p0}, LY2/i;->c()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LY2/g;

    iget-wide v4, v3, LY2/g;->a:J

    cmp-long v4, v4, p1

    if-eqz v4, :cond_0

    goto :goto_2

    :cond_0
    new-instance v4, Ljava/util/ArrayList;

    iget-object v5, v3, LY2/g;->c:Ljava/util/List;

    invoke-static {v5, v2}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LY2/h;

    iget-wide v7, v6, LY2/h;->a:J

    cmp-long v7, v7, p3

    if-nez v7, :cond_1

    const/16 v7, 0x9

    const/4 v8, 0x0

    invoke-static {v6, p5, p6, v8, v7}, LY2/h;->a(LY2/h;FIZI)LY2/h;

    move-result-object v6

    :cond_1
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-static {v3, v4}, LY2/g;->a(LY2/g;Ljava/util/ArrayList;)LY2/g;

    move-result-object v3

    :goto_2
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    invoke-virtual {p0, v1}, LY2/i;->h(Ljava/util/List;)V

    invoke-virtual {p0}, LY2/i;->e()V

    return-void
.end method
