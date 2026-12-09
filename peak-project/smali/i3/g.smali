.class public final Li3/g;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Le3/f;

.field public final c:Lj3/c;

.field public final d:Li3/d;

.field public final e:Ljava/util/concurrent/Executor;

.field public final f:Lk3/c;

.field public final g:Ll3/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Le3/f;Lj3/c;Li3/d;Ljava/util/concurrent/Executor;Lk3/c;Ll3/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li3/g;->a:Landroid/content/Context;

    iput-object p2, p0, Li3/g;->b:Le3/f;

    iput-object p3, p0, Li3/g;->c:Lj3/c;

    iput-object p4, p0, Li3/g;->d:Li3/d;

    iput-object p5, p0, Li3/g;->e:Ljava/util/concurrent/Executor;

    iput-object p6, p0, Li3/g;->f:Lk3/c;

    iput-object p7, p0, Li3/g;->g:Ll3/a;

    return-void
.end method


# virtual methods
.method public final a(Ld3/b;I)V
    .locals 39

    move-object/from16 v7, p0

    move-object/from16 v5, p1

    iget-object v0, v7, Li3/g;->b:Le3/f;

    iget-object v1, v5, Ld3/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Le3/f;->a(Ljava/lang/String;)Le3/g;

    move-result-object v0

    new-instance v1, Lo0/p;

    const/16 v2, 0x1c

    invoke-direct {v1, v7, v2, v5}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v2, v7, Li3/g;->f:Lk3/c;

    move-object v8, v2

    check-cast v8, Lj3/h;

    invoke-virtual {v8, v1}, Lj3/h;->g(Lk3/b;)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x3

    const-wide/16 v2, -0x1

    if-nez v0, :cond_1

    const-string v0, "Uploader"

    const-string v6, "Unknown backend for %s, deleting event batch for it..."

    invoke-static {v0, v6, v5}, LO3/D4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Le3/a;

    invoke-direct {v0, v1, v2, v3}, Le3/a;-><init>(IJ)V

    :goto_0
    move-object v3, v0

    goto/16 :goto_10

    :cond_1
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lj3/b;

    iget-object v10, v10, Lj3/b;->c:Ld3/a;

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    check-cast v0, Lb3/d;

    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ld3/a;

    iget-object v11, v10, Ld3/a;->a:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_3

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v12, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v9, v11, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_3
    invoke-virtual {v9, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    invoke-interface {v11, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v9}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const-string v11, "TransportRuntime."

    const/4 v12, 0x0

    const-string v13, "CctTransportBackend"

    if-eqz v10, :cond_e

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/List;

    const/4 v15, 0x0

    invoke-interface {v14, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ld3/a;

    sget-object v15, Lc3/w;->I:Lc3/w;

    iget-object v15, v0, Lb3/d;->f:Ll3/a;

    invoke-interface {v15}, Ll3/a;->d()J

    move-result-wide v17

    iget-object v15, v0, Lb3/d;->e:Ll3/a;

    invoke-interface {v15}, Ll3/a;->d()J

    move-result-wide v19

    const-string v15, "sdk-version"

    invoke-virtual {v14, v15}, Ld3/a;->b(Ljava/lang/String;)I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    const-string v15, "model"

    invoke-virtual {v14, v15}, Ld3/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    const-string v15, "hardware"

    invoke-virtual {v14, v15}, Ld3/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    const-string v15, "device"

    invoke-virtual {v14, v15}, Ld3/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    const-string v15, "product"

    invoke-virtual {v14, v15}, Ld3/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    const-string v15, "os-uild"

    invoke-virtual {v14, v15}, Ld3/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    const-string v15, "manufacturer"

    invoke-virtual {v14, v15}, Ld3/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v28

    const-string v15, "fingerprint"

    invoke-virtual {v14, v15}, Ld3/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v29

    const-string v15, "country"

    invoke-virtual {v14, v15}, Ld3/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v31

    const-string v15, "locale"

    invoke-virtual {v14, v15}, Ld3/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v30

    const-string v15, "mcc_mnc"

    invoke-virtual {v14, v15}, Ld3/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v32

    const-string v15, "application_build"

    invoke-virtual {v14, v15}, Ld3/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v33

    new-instance v14, Lc3/h;

    move-object/from16 v21, v14

    invoke-direct/range {v21 .. v33}, Lc3/h;-><init>(Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v15, Lc3/j;

    invoke-direct {v15, v14}, Lc3/j;-><init>(Lc3/h;)V

    :try_start_0
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v23, v12

    move-object/from16 v22, v14

    goto :goto_4

    :catch_0
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    move-object/from16 v22, v12

    move-object/from16 v23, v14

    :goto_4
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_5
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_d

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ld3/a;

    iget-object v1, v14, Ld3/a;->c:Ld3/e;

    iget-object v2, v1, Ld3/e;->a:La3/b;

    new-instance v3, La3/b;

    const-string v7, "proto"

    invoke-direct {v3, v7}, La3/b;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, La3/b;->equals(Ljava/lang/Object;)Z

    move-result v3

    iget-object v1, v1, Ld3/e;->b:[B

    if-eqz v3, :cond_5

    new-instance v2, LO3/i3;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v1, v2, LO3/i3;->d:Ljava/lang/Object;

    :goto_6
    move-object v1, v9

    move-object v3, v10

    goto :goto_7

    :cond_5
    new-instance v3, La3/b;

    const-string v7, "json"

    invoke-direct {v3, v7}, La3/b;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, La3/b;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v1, LO3/i3;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v2, v1, LO3/i3;->e:Ljava/io/Serializable;

    move-object v2, v1

    goto :goto_6

    :goto_7
    iget-wide v9, v14, Ld3/a;->d:J

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    iput-object v7, v2, LO3/i3;->a:Ljava/lang/Object;

    iget-wide v9, v14, Ld3/a;->e:J

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    iput-object v7, v2, LO3/i3;->c:Ljava/lang/Object;

    iget-object v7, v14, Ld3/a;->f:Ljava/util/HashMap;

    const-string v9, "tz-offset"

    invoke-virtual {v7, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_6

    const-wide/16 v9, 0x0

    goto :goto_8

    :cond_6
    invoke-static {v7}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    :goto_8
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    iput-object v7, v2, LO3/i3;->f:Ljava/lang/Object;

    const-string v7, "net-type"

    invoke-virtual {v14, v7}, Ld3/a;->b(Ljava/lang/String;)I

    move-result v7

    sget-object v9, Lc3/u;->I:Landroid/util/SparseArray;

    invoke-virtual {v9, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lc3/u;

    const-string v9, "mobile-subtype"

    invoke-virtual {v14, v9}, Ld3/a;->b(Ljava/lang/String;)I

    move-result v9

    sget-object v10, Lc3/t;->I:Landroid/util/SparseArray;

    invoke-virtual {v10, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lc3/t;

    new-instance v10, Lc3/n;

    invoke-direct {v10, v7, v9}, Lc3/n;-><init>(Lc3/u;Lc3/t;)V

    iput-object v10, v2, LO3/i3;->g:Ljava/lang/Object;

    iget-object v7, v14, Ld3/a;->b:Ljava/lang/Integer;

    if-eqz v7, :cond_7

    iput-object v7, v2, LO3/i3;->b:Ljava/lang/Object;

    :cond_7
    iget-object v7, v2, LO3/i3;->a:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Long;

    if-nez v7, :cond_8

    const-string v7, " eventTimeMs"

    goto :goto_9

    :cond_8
    const-string v7, ""

    :goto_9
    iget-object v9, v2, LO3/i3;->c:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Long;

    if-nez v9, :cond_9

    const-string v9, " eventUptimeMs"

    invoke-virtual {v7, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :cond_9
    iget-object v9, v2, LO3/i3;->f:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Long;

    if-nez v9, :cond_a

    const-string v9, " timezoneOffsetSeconds"

    invoke-static {v7, v9}, Lk/A;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :cond_a
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_b

    new-instance v7, Lc3/k;

    iget-object v9, v2, LO3/i3;->a:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v29

    iget-object v9, v2, LO3/i3;->b:Ljava/lang/Object;

    move-object/from16 v31, v9

    check-cast v31, Ljava/lang/Integer;

    iget-object v9, v2, LO3/i3;->c:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v32

    iget-object v9, v2, LO3/i3;->d:Ljava/lang/Object;

    move-object/from16 v34, v9

    check-cast v34, [B

    iget-object v9, v2, LO3/i3;->e:Ljava/io/Serializable;

    move-object/from16 v35, v9

    check-cast v35, Ljava/lang/String;

    iget-object v9, v2, LO3/i3;->f:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v36

    iget-object v2, v2, LO3/i3;->g:Ljava/lang/Object;

    move-object/from16 v38, v2

    check-cast v38, Lc3/n;

    move-object/from16 v28, v7

    invoke-direct/range {v28 .. v38}, Lc3/k;-><init>(JLjava/lang/Integer;J[BLjava/lang/String;JLc3/n;)V

    invoke-virtual {v12, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_a
    move-object v9, v1

    move-object v10, v3

    const/4 v1, 0x3

    const-wide/16 v2, -0x1

    move-object/from16 v7, p0

    goto/16 :goto_5

    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Missing required properties:"

    invoke-virtual {v1, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    move-object v1, v9

    move-object v3, v10

    invoke-virtual {v11, v13}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Received event of unsupported encoding "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ". Skipping..."

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a

    :cond_d
    move-object v1, v9

    new-instance v2, Lc3/l;

    move-object/from16 v16, v2

    move-object/from16 v21, v15

    move-object/from16 v24, v12

    invoke-direct/range {v16 .. v24}, Lc3/l;-><init>(JJLc3/j;Ljava/lang/Integer;Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v9, v1

    const/4 v1, 0x3

    const-wide/16 v2, -0x1

    move-object/from16 v7, p0

    goto/16 :goto_3

    :cond_e
    new-instance v1, Lc3/i;

    invoke-direct {v1, v6}, Lc3/i;-><init>(Ljava/util/ArrayList;)V

    iget-object v2, v5, Ld3/b;->b:[B

    iget-object v3, v0, Lb3/d;->d:Ljava/net/URL;

    if-eqz v2, :cond_10

    :try_start_1
    invoke-static {v2}, Lb3/a;->a([B)Lb3/a;

    move-result-object v2

    iget-object v6, v2, Lb3/a;->b:Ljava/lang/String;

    if-eqz v6, :cond_f

    goto :goto_b

    :cond_f
    move-object v6, v12

    :goto_b
    iget-object v2, v2, Lb3/a;->a:Ljava/lang/String;

    if-eqz v2, :cond_11

    invoke-static {v2}, Lb3/d;->b(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_c

    :catch_1
    new-instance v0, Le3/a;

    const/4 v1, 0x3

    const-wide/16 v2, -0x1

    invoke-direct {v0, v1, v2, v3}, Le3/a;-><init>(IJ)V

    goto/16 :goto_0

    :cond_10
    move-object v6, v12

    :cond_11
    :goto_c
    const/4 v2, 0x2

    :try_start_2
    new-instance v7, Lb3/b;

    invoke-direct {v7, v3, v1, v6}, Lb3/b;-><init>(Ljava/net/URL;Lc3/i;Ljava/lang/String;)V

    new-instance v1, Lq3/i;

    const/16 v3, 0xf

    invoke-direct {v1, v3, v0}, Lq3/i;-><init>(ILjava/lang/Object;)V

    const/4 v0, 0x5

    :cond_12
    invoke-virtual {v1, v7}, Lq3/i;->u(Ljava/lang/Object;)Lb3/c;

    move-result-object v3

    iget-object v6, v3, Lb3/c;->b:Ljava/net/URL;

    if-eqz v6, :cond_13

    const-string v9, "Following redirect to: %s"

    invoke-static {v13, v9, v6}, LO3/D4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v9, Lb3/b;

    iget-object v10, v7, Lb3/b;->b:Lc3/i;

    iget-object v7, v7, Lb3/b;->c:Ljava/lang/String;

    invoke-direct {v9, v6, v10, v7}, Lb3/b;-><init>(Ljava/net/URL;Lc3/i;Ljava/lang/String;)V

    move-object v7, v9

    goto :goto_d

    :cond_13
    move-object v7, v12

    :goto_d
    const/4 v6, 0x1

    if-eqz v7, :cond_14

    add-int/lit8 v0, v0, -0x1

    if-ge v0, v6, :cond_12

    :cond_14
    iget v0, v3, Lb3/c;->a:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_15

    iget-wide v0, v3, Lb3/c;->c:J

    new-instance v3, Le3/a;

    invoke-direct {v3, v6, v0, v1}, Le3/a;-><init>(IJ)V

    move-object v0, v3

    goto/16 :goto_0

    :catch_2
    move-exception v0

    goto :goto_f

    :cond_15
    const/16 v1, 0x1f4

    if-ge v0, v1, :cond_17

    const/16 v1, 0x194

    if-ne v0, v1, :cond_16

    goto :goto_e

    :cond_16
    new-instance v0, Le3/a;

    const/4 v1, 0x3

    const-wide/16 v6, -0x1

    invoke-direct {v0, v1, v6, v7}, Le3/a;-><init>(IJ)V

    goto/16 :goto_0

    :cond_17
    :goto_e
    new-instance v0, Le3/a;

    const-wide/16 v6, -0x1

    invoke-direct {v0, v2, v6, v7}, Le3/a;-><init>(IJ)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto/16 :goto_0

    :goto_f
    invoke-virtual {v11, v13}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "Could not make request to the backend"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v0, Le3/a;

    const-wide/16 v6, -0x1

    invoke-direct {v0, v2, v6, v7}, Le3/a;-><init>(IJ)V

    goto/16 :goto_0

    :goto_10
    new-instance v0, LX3/b;

    move-object v1, v0

    move-object/from16 v2, p0

    move-object/from16 v5, p1

    move/from16 v6, p2

    invoke-direct/range {v1 .. v6}, LX3/b;-><init>(Li3/g;Le3/a;Ljava/lang/Iterable;Ld3/b;I)V

    invoke-virtual {v8, v0}, Lj3/h;->g(Lk3/b;)Ljava/lang/Object;

    return-void
.end method
