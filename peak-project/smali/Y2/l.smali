.class public final LY2/l;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, LY2/l;->a:Landroid/content/Context;

    const-string v0, "workout"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, LY2/l;->b:Landroid/content/SharedPreferences;

    return-void
.end method

.method public static synthetic c(LY2/l;)Ljava/util/List;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, LY2/l;->b(Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a()Lorg/json/JSONArray;
    .locals 4

    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    iget-object v1, p0, LY2/l;->b:Landroid/content/SharedPreferences;

    const-string v2, "history"

    const-string v3, "[]"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {v0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lx4/i;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :goto_1
    check-cast v0, Lorg/json/JSONArray;

    return-object v0
.end method

.method public final b(Z)Ljava/util/List;
    .locals 25

    const/16 v1, 0xa

    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    move-object/from16 v2, p0

    iget-object v3, v2, LY2/l;->b:Landroid/content/SharedPreferences;

    const-string v4, "history"

    const-string v5, "[]"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v3}, LO3/y3;->j(II)LP4/e;

    move-result-object v3

    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v3, v1}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v3}, LP4/c;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    move-object v6, v3

    check-cast v6, LP4/d;

    iget-boolean v6, v6, LP4/d;->K:Z

    if-eqz v6, :cond_2

    move-object v6, v3

    check-cast v6, Ly4/w;

    invoke-virtual {v6}, Ly4/w;->a()I

    move-result v6

    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "startedAt"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v9

    const-string v7, "finishedAt"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v11

    const-string v7, "exercises"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v7

    invoke-static {v4, v7}, LO3/y3;->j(II)LP4/e;

    move-result-object v7

    new-instance v13, Ljava/util/ArrayList;

    invoke-static {v7, v1}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v13, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v7}, LP4/c;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    move-object v8, v7

    check-cast v8, LP4/d;

    iget-boolean v8, v8, LP4/d;->K:Z

    if-eqz v8, :cond_1

    move-object v8, v7

    check-cast v8, Ly4/w;

    invoke-virtual {v8}, Ly4/w;->a()I

    move-result v8

    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v14, "name"

    invoke-virtual {v8, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "getString(...)"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "sets"

    invoke-virtual {v8, v15}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v15

    invoke-static {v4, v15}, LO3/y3;->j(II)LP4/e;

    move-result-object v15

    new-instance v4, Ljava/util/ArrayList;

    move-object/from16 v16, v0

    invoke-static {v15, v1}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v15}, LP4/c;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    move-object v15, v0

    check-cast v15, LP4/d;

    iget-boolean v15, v15, LP4/d;->K:Z

    if-eqz v15, :cond_0

    move-object v15, v0

    check-cast v15, Ly4/w;

    invoke-virtual {v15}, Ly4/w;->a()I

    move-result v15

    invoke-virtual {v8, v15}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    new-instance v1, LY2/h;

    move-object/from16 v23, v0

    const-string v0, "w"

    move-object/from16 v24, v3

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float v0, v2

    const-string v2, "r"

    invoke-virtual {v15, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v19

    const-string v2, "wu"

    const/4 v3, 0x0

    invoke-virtual {v15, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v22

    const-wide/16 v20, 0x0

    move-object/from16 v17, v1

    move/from16 v18, v0

    invoke-direct/range {v17 .. v22}, LY2/h;-><init>(FIJZ)V

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, p0

    move-object/from16 v0, v23

    move-object/from16 v3, v24

    const/16 v1, 0xa

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_0
    move-object/from16 v24, v3

    const/4 v3, 0x0

    new-instance v0, LY2/g;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2, v14, v4}, LY2/g;-><init>(JLjava/lang/String;Ljava/util/List;)V

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, p0

    move v4, v3

    move-object/from16 v0, v16

    move-object/from16 v3, v24

    const/16 v1, 0xa

    goto/16 :goto_1

    :cond_1
    move-object/from16 v16, v0

    move-object/from16 v24, v3

    move v3, v4

    new-instance v0, LY2/f;

    move-object v8, v0

    invoke-direct/range {v8 .. v13}, LY2/f;-><init>(JJLjava/util/List;)V

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v2, p0

    move v4, v3

    move-object/from16 v0, v16

    move-object/from16 v3, v24

    const/16 v1, 0xa

    goto/16 :goto_0

    :goto_3
    invoke-static {v0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v5

    :cond_2
    sget-object v0, Ly4/s;->I:Ly4/s;

    instance-of v1, v5, Lx4/h;

    if-eqz v1, :cond_3

    move-object v5, v0

    :cond_3
    check-cast v5, Ljava/util/List;

    if-eqz p1, :cond_4

    goto :goto_5

    :cond_4
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {v5, v1}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LY2/f;

    invoke-static {v2}, LY2/j;->a(LY2/f;)LY2/f;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_5
    move-object v5, v0

    :goto_5
    return-object v5
.end method

.method public final d()LY2/k;
    .locals 24

    const-string v0, "id"

    const/4 v1, 0x0

    move-object/from16 v2, p0

    iget-object v3, v2, LY2/l;->b:Landroid/content/SharedPreferences;

    const-string v4, "current"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v10, Ly4/s;->I:Ly4/s;

    if-nez v1, :cond_0

    new-instance v0, LY2/k;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    move-object v3, v0

    invoke-direct/range {v3 .. v10}, LY2/k;-><init>(JJJLjava/util/List;)V

    return-object v0

    :cond_0
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "exercises"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x0

    invoke-static {v5, v4}, LO3/y3;->j(II)LP4/e;

    move-result-object v4

    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v4, v7}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v6, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v4}, LP4/c;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    move-object v8, v4

    check-cast v8, LP4/d;

    iget-boolean v8, v8, LP4/d;->K:Z

    if-eqz v8, :cond_2

    move-object v8, v4

    check-cast v8, Ly4/w;

    invoke-virtual {v8}, Ly4/w;->a()I

    move-result v8

    invoke-virtual {v1, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v11

    const-string v9, "name"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v13, "getString(...)"

    invoke-static {v9, v13}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "sets"

    invoke-virtual {v8, v13}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v13

    invoke-static {v5, v13}, LO3/y3;->j(II)LP4/e;

    move-result-object v13

    new-instance v14, Ljava/util/ArrayList;

    invoke-static {v13, v7}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v15

    invoke-direct {v14, v15}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v13}, LP4/c;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    move-object v15, v13

    check-cast v15, LP4/d;

    iget-boolean v15, v15, LP4/d;->K:Z

    if-eqz v15, :cond_1

    move-object v15, v13

    check-cast v15, Ly4/w;

    invoke-virtual {v15}, Ly4/w;->a()I

    move-result v15

    invoke-virtual {v8, v15}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    new-instance v7, LY2/h;

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v19

    const-string v5, "w"

    move-object/from16 v22, v0

    move-object/from16 v23, v1

    invoke-virtual {v15, v5}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    const-string v1, "r"

    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v18

    const-string v1, "wu"

    const/4 v5, 0x0

    invoke-virtual {v15, v1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v21

    move-object/from16 v16, v7

    move/from16 v17, v0

    invoke-direct/range {v16 .. v21}, LY2/h;-><init>(FIJZ)V

    invoke-virtual {v14, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v22

    move-object/from16 v1, v23

    const/16 v7, 0xa

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :cond_1
    move-object/from16 v22, v0

    move-object/from16 v23, v1

    new-instance v0, LY2/g;

    invoke-direct {v0, v11, v12, v9, v14}, LY2/g;-><init>(JLjava/lang/String;Ljava/util/List;)V

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v22

    move-object/from16 v1, v23

    const/16 v7, 0xa

    goto/16 :goto_0

    :cond_2
    new-instance v0, LY2/k;

    const-string v1, "startedAt"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v12

    const-string v1, "lastSetAt"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v14

    const-string v1, "activeId"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v16

    move-object v11, v0

    move-object/from16 v18, v6

    invoke-direct/range {v11 .. v18}, LY2/k;-><init>(JJJLjava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :goto_2
    invoke-static {v0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v0

    :goto_3
    invoke-static {v0}, Lx4/i;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_3

    goto :goto_4

    :cond_3
    new-instance v0, LY2/k;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    move-object v3, v0

    invoke-direct/range {v3 .. v10}, LY2/k;-><init>(JJJLjava/util/List;)V

    :goto_4
    check-cast v0, LY2/k;

    return-object v0
.end method
