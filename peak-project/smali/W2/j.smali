.class public abstract LW2/j;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final b:J

.field public static final c:J

.field public static final d:J

.field public static final e:J

.field public static final f:J

.field public static final g:J

.field public static final h:J

.field public static final i:J

.field public static final j:J

.field public static final k:J

.field public static final l:J

.field public static final m:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 63

    const-wide v0, 0xfff2b98cL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LW2/j;->a:J

    const-wide v0, 0xffd99668L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LW2/j;->b:J

    const-wide v0, 0xff3b2a20L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LW2/j;->c:J

    const-wide v0, 0xffffa000L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v2

    sput-wide v2, LW2/j;->d:J

    const-wide v2, 0xff0b0b0cL

    invoke-static {v2, v3}, LO0/q;->d(J)J

    move-result-wide v2

    sput-wide v2, LW2/j;->e:J

    const-wide v2, 0xff3a3a3cL

    invoke-static {v2, v3}, LO0/q;->d(J)J

    move-result-wide v2

    sput-wide v2, LW2/j;->f:J

    sget-wide v2, LO0/u;->c:J

    sput-wide v2, LW2/j;->g:J

    const-wide v2, 0xffc8c8ceL

    invoke-static {v2, v3}, LO0/q;->d(J)J

    move-result-wide v2

    sput-wide v2, LW2/j;->h:J

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LW2/j;->i:J

    const-wide v0, 0xff1c1c1eL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v2

    sput-wide v2, LW2/j;->j:J

    const-wide v2, 0xff5a5a5eL

    invoke-static {v2, v3}, LO0/q;->d(J)J

    move-result-wide v2

    sput-wide v2, LW2/j;->k:J

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LW2/j;->l:J

    sget-object v0, LW2/f;->I:LW2/f;

    new-instance v14, LW2/a;

    const/16 v15, 0x14

    const/4 v13, 0x6

    filled-new-array {v15, v13}, [I

    move-result-object v2

    const/16 v12, 0xa

    filled-new-array {v15, v12}, [I

    move-result-object v3

    const/16 v11, 0x13

    filled-new-array {v11, v15}, [I

    move-result-object v4

    const/16 v10, 0x19

    filled-new-array {v15, v10}, [I

    move-result-object v5

    const/16 v9, 0x1f

    filled-new-array {v11, v9}, [I

    move-result-object v6

    const/16 v8, 0x11

    const/16 v7, 0xd

    filled-new-array {v8, v7}, [I

    move-result-object v16

    filled-new-array {v11, v12}, [I

    move-result-object v17

    filled-new-array {v15, v12}, [I

    move-result-object v18

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x700

    move-object v1, v14

    move v15, v7

    move-object/from16 v7, v16

    move v15, v8

    move-object/from16 v8, v17

    move v15, v9

    move-object/from16 v9, v18

    move v15, v10

    move/from16 v10, v21

    move/from16 v11, v19

    move/from16 v12, v20

    move/from16 v13, v22

    invoke-direct/range {v1 .. v13}, LW2/a;-><init>([I[I[I[I[I[I[I[IZZZI)V

    new-instance v1, LW2/a;

    const/16 v2, 0x18

    const/16 v3, 0xb

    filled-new-array {v2, v3}, [I

    move-result-object v24

    const/16 v4, 0x17

    const/16 v5, 0xf

    filled-new-array {v4, v5}, [I

    move-result-object v25

    const/16 v6, 0x10

    filled-new-array {v6, v4}, [I

    move-result-object v26

    filled-new-array {v2, v15}, [I

    move-result-object v27

    const/16 v7, 0x15

    const/16 v8, 0x1f

    filled-new-array {v7, v8}, [I

    move-result-object v28

    const/16 v8, 0x13

    const/16 v9, 0x11

    filled-new-array {v8, v9}, [I

    move-result-object v29

    const/16 v9, 0x16

    const/16 v10, 0xe

    filled-new-array {v9, v10}, [I

    move-result-object v30

    filled-new-array {v4, v10}, [I

    move-result-object v31

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v32, 0x0

    const/16 v35, 0x700

    move-object/from16 v23, v1

    invoke-direct/range {v23 .. v35}, LW2/a;-><init>([I[I[I[I[I[I[I[IZZZI)V

    filled-new-array {v14, v1}, [LW2/a;

    move-result-object v1

    invoke-static {v1}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance v11, Lx4/f;

    invoke-direct {v11, v0, v1}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, LW2/f;->J:LW2/f;

    new-instance v1, LW2/a;

    const/16 v12, 0x8

    const/16 v13, 0x12

    filled-new-array {v12, v13}, [I

    move-result-object v24

    const/16 v14, 0xc

    filled-new-array {v14, v8}, [I

    move-result-object v25

    const/16 v2, 0x1a

    filled-new-array {v2, v8}, [I

    move-result-object v26

    const/16 v5, 0x20

    const/16 v15, 0x11

    filled-new-array {v5, v15}, [I

    move-result-object v27

    const/16 v15, 0x21

    const/16 v4, 0x1c

    filled-new-array {v15, v4}, [I

    move-result-object v28

    const/16 v9, 0xd

    filled-new-array {v9, v9}, [I

    move-result-object v29

    const/4 v7, 0x7

    filled-new-array {v9, v7}, [I

    move-result-object v30

    const/4 v3, 0x5

    filled-new-array {v9, v3}, [I

    move-result-object v31

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v32, 0x1

    const/16 v35, 0x600

    move-object/from16 v23, v1

    invoke-direct/range {v23 .. v35}, LW2/a;-><init>([I[I[I[I[I[I[I[IZZZI)V

    new-instance v9, LW2/a;

    filled-new-array {v12, v13}, [I

    move-result-object v38

    filled-new-array {v14, v8}, [I

    move-result-object v39

    filled-new-array {v2, v8}, [I

    move-result-object v40

    const/16 v12, 0x11

    filled-new-array {v5, v12}, [I

    move-result-object v41

    filled-new-array {v15, v4}, [I

    move-result-object v42

    filled-new-array {v6, v12}, [I

    move-result-object v43

    const/16 v5, 0xd

    filled-new-array {v5, v10}, [I

    move-result-object v44

    filled-new-array {v5, v14}, [I

    move-result-object v45

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v46, 0x1

    const/16 v49, 0x600

    move-object/from16 v37, v9

    invoke-direct/range {v37 .. v49}, LW2/a;-><init>([I[I[I[I[I[I[I[IZZZI)V

    filled-new-array {v1, v9}, [LW2/a;

    move-result-object v1

    invoke-static {v1}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance v5, Lx4/f;

    invoke-direct {v5, v0, v1}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, LW2/f;->K:LW2/f;

    new-instance v1, LW2/a;

    filled-new-array {v13, v7}, [I

    move-result-object v38

    const/16 v6, 0xb

    filled-new-array {v13, v6}, [I

    move-result-object v39

    const/16 v6, 0x15

    filled-new-array {v13, v6}, [I

    move-result-object v40

    filled-new-array {v2, v6}, [I

    move-result-object v41

    const/16 v6, 0x1b

    const/16 v9, 0x1e

    filled-new-array {v6, v9}, [I

    move-result-object v42

    const/4 v10, 0x6

    const/16 v12, 0x16

    filled-new-array {v12, v10}, [I

    move-result-object v43

    const/4 v12, 0x2

    const/16 v3, 0x14

    filled-new-array {v3, v12}, [I

    move-result-object v44

    const/4 v12, 0x1

    filled-new-array {v3, v12}, [I

    move-result-object v45

    const/16 v47, 0x1

    const/16 v48, 0x0

    const/16 v46, 0x0

    const/16 v49, 0x500

    move-object/from16 v37, v1

    invoke-direct/range {v37 .. v49}, LW2/a;-><init>([I[I[I[I[I[I[I[IZZZI)V

    new-instance v3, LW2/a;

    filled-new-array {v13, v7}, [I

    move-result-object v51

    const/16 v12, 0xb

    filled-new-array {v13, v12}, [I

    move-result-object v52

    const/16 v15, 0x15

    filled-new-array {v13, v15}, [I

    move-result-object v53

    filled-new-array {v2, v15}, [I

    move-result-object v54

    filled-new-array {v6, v9}, [I

    move-result-object v55

    const/16 v9, 0x17

    filled-new-array {v9, v12}, [I

    move-result-object v56

    filled-new-array {v15, v7}, [I

    move-result-object v57

    filled-new-array {v15, v10}, [I

    move-result-object v58

    const/16 v60, 0x1

    const/16 v61, 0x0

    const/16 v59, 0x0

    const/16 v62, 0x500

    move-object/from16 v50, v3

    invoke-direct/range {v50 .. v62}, LW2/a;-><init>([I[I[I[I[I[I[I[IZZZI)V

    filled-new-array {v1, v3}, [LW2/a;

    move-result-object v1

    invoke-static {v1}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance v3, Lx4/f;

    invoke-direct {v3, v0, v1}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, LW2/f;->L:LW2/f;

    new-instance v1, LW2/a;

    const/16 v7, 0x14

    filled-new-array {v7, v10}, [I

    move-result-object v38

    const/16 v9, 0xa

    filled-new-array {v7, v9}, [I

    move-result-object v39

    filled-new-array {v8, v7}, [I

    move-result-object v40

    const/16 v7, 0x19

    filled-new-array {v8, v7}, [I

    move-result-object v41

    const/16 v7, 0x1f

    filled-new-array {v8, v7}, [I

    move-result-object v42

    const/16 v7, 0xf

    const/16 v12, 0x15

    filled-new-array {v12, v7}, [I

    move-result-object v43

    const/16 v7, 0x17

    filled-new-array {v7, v12}, [I

    move-result-object v44

    const/16 v12, 0x16

    filled-new-array {v7, v12}, [I

    move-result-object v45

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v46, 0x0

    const/16 v49, 0x700

    move-object/from16 v37, v1

    invoke-direct/range {v37 .. v49}, LW2/a;-><init>([I[I[I[I[I[I[I[IZZZI)V

    new-instance v7, LW2/a;

    const/16 v12, 0x14

    filled-new-array {v12, v10}, [I

    move-result-object v51

    filled-new-array {v12, v9}, [I

    move-result-object v52

    filled-new-array {v8, v12}, [I

    move-result-object v53

    const/16 v12, 0x19

    filled-new-array {v8, v12}, [I

    move-result-object v54

    const/16 v13, 0x1f

    filled-new-array {v8, v13}, [I

    move-result-object v55

    const/16 v13, 0xf

    const/16 v15, 0x16

    filled-new-array {v15, v13}, [I

    move-result-object v56

    const/16 v13, 0xb

    filled-new-array {v12, v13}, [I

    move-result-object v57

    filled-new-array {v12, v9}, [I

    move-result-object v58

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v59, 0x0

    const/16 v62, 0x700

    move-object/from16 v50, v7

    invoke-direct/range {v50 .. v62}, LW2/a;-><init>([I[I[I[I[I[I[I[IZZZI)V

    filled-new-array {v1, v7}, [LW2/a;

    move-result-object v1

    invoke-static {v1}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance v7, Lx4/f;

    invoke-direct {v7, v0, v1}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, LW2/f;->M:LW2/f;

    new-instance v1, LW2/a;

    const/16 v12, 0x14

    filled-new-array {v12, v10}, [I

    move-result-object v38

    filled-new-array {v12, v9}, [I

    move-result-object v39

    filled-new-array {v8, v12}, [I

    move-result-object v40

    const/16 v12, 0x19

    filled-new-array {v8, v12}, [I

    move-result-object v41

    const/16 v12, 0x1f

    filled-new-array {v8, v12}, [I

    move-result-object v42

    const/16 v12, 0xf

    const/16 v13, 0x15

    filled-new-array {v13, v12}, [I

    move-result-object v43

    const/16 v12, 0x16

    filled-new-array {v12, v13}, [I

    move-result-object v44

    filled-new-array {v12, v12}, [I

    move-result-object v45

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v46, 0x0

    const/16 v49, 0x700

    move-object/from16 v37, v1

    invoke-direct/range {v37 .. v49}, LW2/a;-><init>([I[I[I[I[I[I[I[IZZZI)V

    new-instance v12, LW2/a;

    filled-new-array {v6, v14}, [I

    move-result-object v51

    const/16 v13, 0x19

    const/16 v15, 0xf

    filled-new-array {v13, v15}, [I

    move-result-object v52

    filled-new-array {v15, v8}, [I

    move-result-object v53

    const/16 v15, 0x15

    filled-new-array {v15, v13}, [I

    move-result-object v54

    const/16 v14, 0x1f

    filled-new-array {v8, v14}, [I

    move-result-object v55

    filled-new-array {v2, v15}, [I

    move-result-object v56

    filled-new-array {v13, v2}, [I

    move-result-object v57

    filled-new-array {v13, v6}, [I

    move-result-object v58

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v59, 0x0

    const/16 v62, 0x700

    move-object/from16 v50, v12

    invoke-direct/range {v50 .. v62}, LW2/a;-><init>([I[I[I[I[I[I[I[IZZZI)V

    filled-new-array {v1, v12}, [LW2/a;

    move-result-object v1

    invoke-static {v1}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance v12, Lx4/f;

    invoke-direct {v12, v0, v1}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, LW2/f;->N:LW2/f;

    new-instance v1, LW2/a;

    const/16 v13, 0x14

    const/16 v14, 0xb

    filled-new-array {v13, v14}, [I

    move-result-object v25

    const/16 v14, 0xf

    filled-new-array {v13, v14}, [I

    move-result-object v26

    const/16 v14, 0x18

    filled-new-array {v13, v14}, [I

    move-result-object v27

    filled-new-array {v13, v4}, [I

    move-result-object v28

    const/16 v4, 0x21

    filled-new-array {v13, v4}, [I

    move-result-object v29

    filled-new-array {v13, v9}, [I

    move-result-object v30

    const/4 v4, 0x5

    filled-new-array {v13, v4}, [I

    move-result-object v31

    const/16 v34, 0x0

    const/16 v35, 0x1

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v36, 0x380

    move-object/from16 v24, v1

    invoke-direct/range {v24 .. v36}, LW2/a;-><init>([I[I[I[I[I[I[I[IZZZI)V

    new-instance v4, LW2/a;

    const/4 v13, 0x4

    const/16 v14, 0x14

    filled-new-array {v14, v13}, [I

    move-result-object v38

    const/16 v15, 0x8

    filled-new-array {v14, v15}, [I

    move-result-object v39

    const/16 v2, 0x11

    filled-new-array {v14, v2}, [I

    move-result-object v40

    const/16 v2, 0x16

    filled-new-array {v14, v2}, [I

    move-result-object v41

    filled-new-array {v14, v6}, [I

    move-result-object v42

    const/16 v2, 0x17

    filled-new-array {v2, v15}, [I

    move-result-object v43

    filled-new-array {v14, v13}, [I

    move-result-object v44

    const/16 v47, 0x0

    const/16 v48, 0x1

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v49, 0x380

    move-object/from16 v37, v4

    invoke-direct/range {v37 .. v49}, LW2/a;-><init>([I[I[I[I[I[I[I[IZZZI)V

    filled-new-array {v1, v4}, [LW2/a;

    move-result-object v1

    invoke-static {v1}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Lx4/f;

    invoke-direct {v2, v0, v1}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, LW2/f;->O:LW2/f;

    new-instance v1, LW2/a;

    const/16 v4, 0x14

    filled-new-array {v4, v10}, [I

    move-result-object v25

    filled-new-array {v4, v9}, [I

    move-result-object v26

    filled-new-array {v8, v4}, [I

    move-result-object v27

    const/16 v4, 0x19

    filled-new-array {v8, v4}, [I

    move-result-object v28

    const/16 v6, 0x1f

    filled-new-array {v8, v6}, [I

    move-result-object v29

    const/16 v6, 0x17

    const/16 v13, 0xc

    filled-new-array {v6, v13}, [I

    move-result-object v30

    const/16 v6, 0x8

    filled-new-array {v4, v6}, [I

    move-result-object v31

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v36, 0x780

    move-object/from16 v24, v1

    invoke-direct/range {v24 .. v36}, LW2/a;-><init>([I[I[I[I[I[I[I[IZZZI)V

    new-instance v4, LW2/a;

    const/16 v6, 0x14

    filled-new-array {v6, v10}, [I

    move-result-object v38

    filled-new-array {v6, v9}, [I

    move-result-object v39

    filled-new-array {v8, v6}, [I

    move-result-object v40

    const/16 v6, 0x19

    filled-new-array {v8, v6}, [I

    move-result-object v41

    const/16 v6, 0x1f

    filled-new-array {v8, v6}, [I

    move-result-object v42

    const/16 v6, 0x18

    const/16 v8, 0xb

    filled-new-array {v6, v8}, [I

    move-result-object v43

    const/16 v6, 0x1a

    filled-new-array {v6, v10}, [I

    move-result-object v44

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v49, 0x780

    move-object/from16 v37, v4

    invoke-direct/range {v37 .. v49}, LW2/a;-><init>([I[I[I[I[I[I[I[IZZZI)V

    filled-new-array {v1, v4}, [LW2/a;

    move-result-object v1

    invoke-static {v1}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance v4, Lx4/f;

    invoke-direct {v4, v0, v1}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v23, v11

    move-object/from16 v24, v5

    move-object/from16 v25, v3

    move-object/from16 v26, v7

    move-object/from16 v27, v12

    move-object/from16 v28, v2

    move-object/from16 v29, v4

    filled-new-array/range {v23 .. v29}, [Lx4/f;

    move-result-object v0

    invoke-static {v0}, Ly4/y;->e([Lx4/f;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, LW2/j;->m:Ljava/lang/Object;

    return-void
.end method

.method public static final a(LW2/f;IFLH0/q;Lv0/r;I)V
    .locals 26

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v0, p4

    move/from16 v5, p5

    const-string v4, "move"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v4, -0x4f19a3a

    invoke-virtual {v0, v4}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v4, v5, 0x6

    const/4 v6, 0x4

    if-nez v4, :cond_1

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    invoke-virtual {v0, v4}, Lv0/r;->d(I)Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v6

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    :goto_0
    or-int/2addr v4, v5

    goto :goto_1

    :cond_1
    move v4, v5

    :goto_1
    and-int/lit8 v8, v5, 0x30

    const/16 v9, 0x20

    if-nez v8, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->d(I)Z

    move-result v8

    if-eqz v8, :cond_2

    move v8, v9

    goto :goto_2

    :cond_2
    const/16 v8, 0x10

    :goto_2
    or-int/2addr v4, v8

    :cond_3
    and-int/lit16 v8, v5, 0x180

    if-nez v8, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->c(F)Z

    move-result v8

    if-eqz v8, :cond_4

    const/16 v8, 0x100

    goto :goto_3

    :cond_4
    const/16 v8, 0x80

    :goto_3
    or-int/2addr v4, v8

    :cond_5
    or-int/lit16 v4, v4, 0xc00

    and-int/lit16 v8, v4, 0x493

    const/4 v10, 0x1

    const/16 v11, 0x492

    const/4 v12, 0x0

    if-eq v8, v11, :cond_6

    move v8, v10

    goto :goto_4

    :cond_6
    move v8, v12

    :goto_4
    and-int/lit8 v11, v4, 0x1

    invoke-virtual {v0, v11, v8}, Lv0/r;->R(IZ)Z

    move-result v8

    if-eqz v8, :cond_13

    sget-object v8, LH0/n;->a:LH0/n;

    and-int/lit8 v11, v4, 0xe

    if-ne v11, v6, :cond_7

    move v6, v10

    goto :goto_5

    :cond_7
    move v6, v12

    :goto_5
    and-int/lit8 v4, v4, 0x70

    if-ne v4, v9, :cond_8

    move v4, v10

    goto :goto_6

    :cond_8
    move v4, v12

    :goto_6
    or-int/2addr v4, v6

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    sget-object v9, Lv0/n;->a:Lv0/U;

    if-nez v4, :cond_9

    if-ne v6, v9, :cond_10

    :cond_9
    sget-object v4, LW2/j;->m:Ljava/lang/Object;

    invoke-static {v1, v4}, Ly4/y;->b(Ljava/lang/Object;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v2, v12, v10}, LO3/y3;->e(III)I

    move-result v6

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LW2/a;

    new-instance v6, Lq3/i;

    const/16 v11, 0xe

    invoke-direct {v6, v11}, Lq3/i;-><init>(I)V

    iget-boolean v11, v4, LW2/a;->i:Z

    if-eqz v11, :cond_a

    const/4 v14, 0x5

    const/16 v15, 0x15

    const/16 v16, 0x21

    const/16 v17, 0x17

    sget-wide v20, LW2/j;->k:J

    move-object v13, v6

    move-wide/from16 v18, v20

    invoke-virtual/range {v13 .. v19}, Lq3/i;->B(IIIIJ)V

    const/16 v16, 0x9

    const/16 v17, 0x1f

    const/16 v14, 0x8

    const/16 v15, 0x18

    invoke-virtual/range {v13 .. v19}, Lq3/i;->B(IIIIJ)V

    const/16 v16, 0x1d

    const/16 v14, 0x1c

    invoke-virtual/range {v13 .. v19}, Lq3/i;->B(IIIIJ)V

    :cond_a
    iget-boolean v11, v4, LW2/a;->j:Z

    if-eqz v11, :cond_b

    const/16 v14, 0xd

    const/16 v15, 0x16

    const/16 v16, 0x18

    const/16 v17, 0x18

    sget-wide v20, LW2/j;->k:J

    move-object v13, v6

    move-wide/from16 v18, v20

    invoke-virtual/range {v13 .. v19}, Lq3/i;->B(IIIIJ)V

    const/16 v16, 0xe

    const/16 v14, 0xc

    const/16 v15, 0x8

    invoke-virtual/range {v13 .. v19}, Lq3/i;->B(IIIIJ)V

    const/16 v16, 0x11

    const/16 v17, 0x1f

    const/16 v14, 0x10

    const/16 v15, 0x19

    invoke-virtual/range {v13 .. v19}, Lq3/i;->B(IIIIJ)V

    :cond_b
    iget-boolean v11, v4, LW2/a;->k:Z

    if-eqz v11, :cond_c

    const/16 v17, 0x3

    sget-wide v18, LW2/j;->h:J

    const/16 v14, 0x8

    const/4 v15, 0x2

    const/16 v16, 0x20

    move-object v13, v6

    invoke-virtual/range {v13 .. v19}, Lq3/i;->B(IIIIJ)V

    :cond_c
    iget-object v11, v4, LW2/a;->b:[I

    aget v14, v11, v12

    aget v15, v11, v10

    iget-object v13, v4, LW2/a;->c:[I

    aget v16, v13, v12

    aget v17, v13, v10

    sget-wide v19, LW2/j;->e:J

    const/16 v18, 0x4

    move-object v7, v13

    move-object v13, v6

    invoke-virtual/range {v13 .. v20}, Lq3/i;->z(IIIIIJ)V

    iget-object v13, v4, LW2/a;->d:[I

    iget-object v14, v4, LW2/a;->e:[I

    invoke-static {v6, v7, v13, v14, v10}, LW2/j;->b(Lq3/i;[I[I[II)V

    const/4 v15, -0x1

    invoke-static {v6, v7, v13, v14, v15}, LW2/j;->b(Lq3/i;[I[I[II)V

    iget-object v7, v4, LW2/a;->a:[I

    aget v20, v7, v12

    aget v7, v7, v10

    add-int/lit8 v22, v20, -0x2

    add-int/lit8 v23, v7, -0x2

    add-int/lit8 v15, v20, 0x2

    add-int/lit8 v17, v7, 0x2

    sget-wide v24, LW2/j;->a:J

    move-object v13, v6

    move/from16 v14, v22

    move/from16 p3, v15

    move/from16 v15, v23

    move/from16 v16, p3

    move-wide/from16 v18, v24

    invoke-virtual/range {v13 .. v19}, Lq3/i;->B(IIIIJ)V

    add-int/lit8 v17, v7, -0x3

    sget-wide v18, LW2/j;->c:J

    move/from16 v15, v17

    invoke-virtual/range {v13 .. v19}, Lq3/i;->B(IIIIJ)V

    add-int/lit8 v17, v7, -0x1

    sget-wide v18, LW2/j;->d:J

    move/from16 v15, v23

    invoke-virtual/range {v13 .. v19}, Lq3/i;->B(IIIIJ)V

    add-int/lit8 v13, v20, 0x1

    int-to-double v14, v13

    move-object/from16 v20, v11

    int-to-double v10, v7

    sget-wide v18, LW2/j;->l:J

    move-object v13, v6

    move-wide/from16 v16, v10

    invoke-virtual/range {v13 .. v19}, Lq3/i;->A(DDJ)V

    move/from16 v10, p3

    int-to-double v14, v10

    const/4 v10, 0x1

    add-int/2addr v7, v10

    int-to-double v10, v7

    sget-wide v18, LW2/j;->b:J

    move-wide/from16 v16, v10

    invoke-virtual/range {v13 .. v19}, Lq3/i;->A(DDJ)V

    aget v14, v20, v12

    const/4 v7, 0x1

    aget v15, v20, v7

    iget-object v10, v4, LW2/a;->f:[I

    aget v16, v10, v12

    aget v17, v10, v7

    const/16 v18, 0x2

    move-object v13, v6

    move-wide/from16 v19, v24

    invoke-virtual/range {v13 .. v20}, Lq3/i;->z(IIIIIJ)V

    aget v14, v10, v12

    const/4 v7, 0x1

    aget v15, v10, v7

    iget-object v10, v4, LW2/a;->g:[I

    aget v16, v10, v12

    aget v17, v10, v7

    const/16 v18, 0x2

    move-object v13, v6

    move-wide/from16 v19, v24

    invoke-virtual/range {v13 .. v20}, Lq3/i;->z(IIIIIJ)V

    iget-object v4, v4, LW2/a;->h:[I

    if-eqz v4, :cond_f

    sget-object v7, LW2/f;->L:LW2/f;

    if-eq v1, v7, :cond_e

    sget-object v7, LW2/f;->K:LW2/f;

    if-ne v1, v7, :cond_d

    goto :goto_7

    :cond_d
    aget v14, v4, v12

    const/4 v7, 0x1

    aget v15, v4, v7

    const/16 v16, 0x3

    sget-wide v17, LW2/j;->i:J

    move-object v13, v6

    invoke-virtual/range {v13 .. v18}, Lq3/i;->w(IIIJ)V

    aget v14, v4, v12

    aget v15, v4, v7

    const/16 v16, 0x1

    sget-wide v17, LW2/j;->j:J

    invoke-virtual/range {v13 .. v18}, Lq3/i;->w(IIIJ)V

    goto :goto_8

    :cond_e
    :goto_7
    aget v7, v4, v12

    add-int/lit8 v14, v7, -0x2

    const/4 v10, 0x1

    aget v11, v4, v10

    add-int/lit8 v15, v11, -0x1

    const/4 v13, 0x2

    add-int/lit8 v16, v7, 0x2

    add-int/lit8 v17, v11, 0x1

    sget-wide v18, LW2/j;->i:J

    move-object v13, v6

    invoke-virtual/range {v13 .. v19}, Lq3/i;->B(IIIIJ)V

    aget v7, v4, v12

    int-to-double v14, v7

    aget v4, v4, v10

    int-to-double v10, v4

    sget-wide v18, LW2/j;->h:J

    move-wide/from16 v16, v10

    invoke-virtual/range {v13 .. v19}, Lq3/i;->A(DDJ)V

    :cond_f
    :goto_8
    iget-object v4, v6, Lq3/i;->J:Ljava/lang/Object;

    move-object v6, v4

    check-cast v6, [LO0/u;

    invoke-virtual {v0, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v6, [LO0/u;

    invoke-static {v8, v3}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v4

    const/16 v7, 0x24

    int-to-float v7, v7

    mul-float/2addr v7, v3

    const/16 v10, 0x28

    int-to-float v10, v10

    div-float/2addr v7, v10

    invoke-static {v4, v7}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v4

    invoke-virtual {v0, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v7, :cond_11

    if-ne v10, v9, :cond_12

    :cond_11
    new-instance v10, LE0/e;

    const/16 v7, 0x10

    invoke-direct {v10, v7, v6}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    check-cast v10, LK4/c;

    invoke-static {v12, v4, v10, v0}, LO3/I3;->a(ILH0/q;LK4/c;Lv0/r;)V

    move-object v4, v8

    goto :goto_9

    :cond_13
    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    move-object/from16 v4, p3

    :goto_9
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_14

    new-instance v8, LW2/i;

    const/4 v6, 0x0

    move-object v0, v8

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v5, p5

    invoke-direct/range {v0 .. v6}, LW2/i;-><init>(Ljava/lang/Object;IFLH0/q;II)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_14
    return-void
.end method

.method public static final b(Lq3/i;[I[I[II)V
    .locals 10

    const/4 v0, 0x0

    aget v1, p1, v0

    add-int v3, v1, p4

    const/4 v1, 0x1

    aget v4, p1, v1

    aget p1, p2, v0

    add-int v5, p1, p4

    aget v6, p2, v1

    sget-wide v8, LW2/j;->f:J

    const/4 v7, 0x3

    move-object v2, p0

    invoke-virtual/range {v2 .. v9}, Lq3/i;->z(IIIIIJ)V

    aget p1, p2, v0

    add-int v3, p1, p4

    aget v4, p2, v1

    aget p1, p3, v0

    add-int v5, p1, p4

    aget v6, p3, v1

    sget-wide v8, LW2/j;->a:J

    const/4 v7, 0x2

    invoke-virtual/range {v2 .. v9}, Lq3/i;->z(IIIIIJ)V

    aget p1, p3, v0

    add-int v3, p1, p4

    aget v4, p3, v1

    add-int/lit8 v5, v3, 0x2

    add-int/lit8 v6, v4, 0x1

    sget-wide v7, LW2/j;->g:J

    invoke-virtual/range {v2 .. v8}, Lq3/i;->B(IIIIJ)V

    return-void
.end method
