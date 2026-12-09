.class public abstract LV2/q;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/List;

.field public static final b:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .locals 68

    new-instance v7, LV2/p;

    const/4 v8, 0x1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v30, 0x3

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v31, 0x5

    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v32, 0xa

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v33, 0xf

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/16 v34, 0x19

    invoke-static/range {v34 .. v34}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v35, 0x28

    invoke-static/range {v35 .. v35}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v36, 0x32

    invoke-static/range {v36 .. v36}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const/16 v37, 0x4b

    invoke-static/range {v37 .. v37}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 v38, 0x64

    invoke-static/range {v38 .. v38}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const/16 v39, 0x96

    invoke-static/range {v39 .. v39}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    const/16 v40, 0xc8

    invoke-static/range {v40 .. v40}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    const/16 v41, 0x12c

    invoke-static/range {v41 .. v41}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    const/16 v42, 0x190

    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    const/16 v43, 0x1f4

    invoke-static/range {v43 .. v43}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const/16 v44, 0x2ee

    invoke-static/range {v44 .. v44}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    const/16 v45, 0x3e8

    invoke-static/range {v45 .. v45}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    const/16 v0, 0x5dc

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    const/16 v46, 0x7d0

    invoke-static/range {v46 .. v46}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    const/16 v0, 0xbb8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    const/16 v47, 0x1388

    invoke-static/range {v47 .. v47}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    filled-new-array/range {v9 .. v29}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    new-instance v5, LR/F0;

    const/16 v0, 0x1c

    invoke-direct {v5, v0}, LR/F0;-><init>(I)V

    new-instance v6, LV2/m;

    const/4 v0, 0x0

    invoke-direct {v6, v0}, LV2/m;-><init>(I)V

    const-string v2, "workouts"

    const/16 v3, 0x28

    const-string v1, "w"

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, LV2/p;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;LK4/c;LK4/c;)V

    new-instance v1, LV2/p;

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static/range {v36 .. v36}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static/range {v38 .. v38}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v0, 0xfa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static/range {v43 .. v43}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static/range {v45 .. v45}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static/range {v46 .. v46}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v2, 0xdac

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-static/range {v47 .. v47}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 v2, 0x2710

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const/16 v3, 0x4e20

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    const v4, 0xc350

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    filled-new-array/range {v9 .. v20}, [Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v5}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    new-instance v14, LV2/m;

    const/16 v5, 0xc

    invoke-direct {v14, v5}, LV2/m;-><init>(I)V

    new-instance v15, LV2/m;

    const/16 v5, 0x11

    invoke-direct {v15, v5}, LV2/m;-><init>(I)V

    const-string v11, "sets"

    const/16 v12, 0x1e

    const-string v10, "s"

    move-object v9, v1

    invoke-direct/range {v9 .. v15}, LV2/p;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;LK4/c;LK4/c;)V

    new-instance v5, LV2/p;

    invoke-static/range {v38 .. v38}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static/range {v43 .. v43}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static/range {v45 .. v45}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static/range {v47 .. v47}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/16 v6, 0x61a8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const v23, 0x186a0

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const v24, 0x3d090

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const v25, 0x7a120

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    filled-new-array/range {v9 .. v18}, [Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v9}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v20

    new-instance v9, LV2/m;

    const/16 v10, 0x12

    invoke-direct {v9, v10}, LV2/m;-><init>(I)V

    new-instance v10, LV2/m;

    const/16 v11, 0x13

    invoke-direct {v10, v11}, LV2/m;-><init>(I)V

    const-string v18, "reps"

    const/16 v19, 0x19

    const-string v17, "r"

    move-object/from16 v16, v5

    move-object/from16 v21, v9

    move-object/from16 v22, v10

    invoke-direct/range {v16 .. v22}, LV2/p;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;LK4/c;LK4/c;)V

    new-instance v9, LV2/p;

    invoke-static/range {v43 .. v43}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static/range {v45 .. v45}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v12, 0x9c4

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static/range {v47 .. v47}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    const v6, 0xf4240

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    const v6, 0x4c4b40

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    filled-new-array/range {v10 .. v21}, [Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v6}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v52

    new-instance v6, LV2/m;

    const/16 v10, 0x15

    invoke-direct {v6, v10}, LV2/m;-><init>(I)V

    new-instance v10, LV2/m;

    const/16 v11, 0x16

    invoke-direct {v10, v11}, LV2/m;-><init>(I)V

    const-string v50, "kg"

    const/16 v51, 0x23

    const-string v49, "v"

    move-object/from16 v48, v9

    move-object/from16 v53, v6

    move-object/from16 v54, v10

    invoke-direct/range {v48 .. v54}, LV2/p;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;LK4/c;LK4/c;)V

    new-instance v6, LV2/p;

    const/4 v10, 0x2

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/16 v27, 0x7

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v28, 0xe

    invoke-static/range {v28 .. v28}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const/16 v17, 0x15

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 v29, 0x1e

    invoke-static/range {v29 .. v29}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const/16 v19, 0x2d

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    const/16 v48, 0x3c

    invoke-static/range {v48 .. v48}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    const/16 v21, 0x5a

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    const/16 v49, 0x78

    invoke-static/range {v49 .. v49}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    const/16 v50, 0xb4

    invoke-static/range {v50 .. v50}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const/16 v24, 0x16d

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    invoke-static/range {v43 .. v43}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    const/16 v26, 0x2da

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    filled-new-array/range {v11 .. v26}, [Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v11}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v15

    new-instance v14, LV2/m;

    const/16 v11, 0x17

    invoke-direct {v14, v11}, LV2/m;-><init>(I)V

    new-instance v13, LV2/m;

    const/16 v11, 0x18

    invoke-direct {v13, v11}, LV2/m;-><init>(I)V

    const-string v16, "days"

    const/16 v17, 0x2d

    const-string v12, "d"

    move-object v11, v6

    move-object/from16 v18, v13

    move-object/from16 v13, v16

    move-object/from16 v16, v14

    move/from16 v14, v17

    move-object/from16 v17, v18

    invoke-direct/range {v11 .. v17}, LV2/p;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;LK4/c;LK4/c;)V

    new-instance v11, LV2/p;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/4 v10, 0x4

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/16 v14, 0x8

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v15, 0xc

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v16, 0x1a

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const/16 v17, 0x34

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 v18, 0x68

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    filled-new-array/range {v12 .. v18}, [Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v12}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v23

    new-instance v12, LV2/m;

    const/16 v13, 0x9

    invoke-direct {v12, v13}, LV2/m;-><init>(I)V

    new-instance v13, LV2/m;

    const/16 v14, 0x14

    invoke-direct {v13, v14}, LV2/m;-><init>(I)V

    const-string v21, "weeks"

    const/16 v22, 0x3c

    const-string v20, "k"

    move-object/from16 v19, v11

    move-object/from16 v24, v12

    move-object/from16 v25, v13

    invoke-direct/range {v19 .. v25}, LV2/p;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;LK4/c;LK4/c;)V

    new-instance v12, LV2/p;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const/16 v26, 0x14

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    invoke-static/range {v29 .. v29}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-static/range {v36 .. v36}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-static/range {v37 .. v37}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    invoke-static/range {v38 .. v38}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    invoke-static/range {v39 .. v39}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    invoke-static/range {v40 .. v40}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    invoke-static/range {v41 .. v41}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    filled-new-array/range {v13 .. v25}, [Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v13}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v55

    new-instance v13, LV2/m;

    const/16 v14, 0x19

    invoke-direct {v13, v14}, LV2/m;-><init>(I)V

    new-instance v14, LV2/m;

    const/16 v15, 0x1a

    invoke-direct {v14, v15}, LV2/m;-><init>(I)V

    const-string v53, "exercises"

    const/16 v54, 0x23

    const-string v52, "e"

    move-object/from16 v51, v12

    move-object/from16 v56, v13

    move-object/from16 v57, v14

    invoke-direct/range {v51 .. v57}, LV2/p;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;LK4/c;LK4/c;)V

    new-instance v13, LV2/p;

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v51

    invoke-static/range {v35 .. v35}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v52

    invoke-static/range {v48 .. v48}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    const/16 v14, 0x50

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v54

    invoke-static/range {v38 .. v38}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v55

    invoke-static/range {v49 .. v49}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v56

    const/16 v14, 0x8c

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v57

    const/16 v14, 0xa0

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v58

    invoke-static/range {v50 .. v50}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v59

    invoke-static/range {v40 .. v40}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v60

    const/16 v14, 0xe1

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v61

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v62

    const/16 v14, 0x113

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v63

    invoke-static/range {v41 .. v41}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v64

    const/16 v14, 0x15e

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v65

    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v66

    const/16 v14, 0x1c2

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v67

    filled-new-array/range {v51 .. v67}, [Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v14}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v19

    new-instance v14, LV2/m;

    const/16 v15, 0x1b

    invoke-direct {v14, v15}, LV2/m;-><init>(I)V

    new-instance v15, LV2/m;

    const/16 v0, 0x1c

    invoke-direct {v15, v0}, LV2/m;-><init>(I)V

    const-string v17, "kg"

    const/16 v18, 0x28

    const-string v16, "m"

    move-object v0, v15

    move-object v15, v13

    move-object/from16 v20, v14

    move-object/from16 v21, v0

    invoke-direct/range {v15 .. v21}, LV2/p;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;LK4/c;LK4/c;)V

    new-instance v14, LV2/p;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v48

    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v49

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v50

    invoke-static/range {v34 .. v34}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v51

    invoke-static/range {v36 .. v36}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v52

    invoke-static/range {v38 .. v38}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    invoke-static/range {v40 .. v40}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v54

    invoke-static/range {v41 .. v41}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v55

    invoke-static/range {v43 .. v43}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v56

    invoke-static/range {v44 .. v44}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v57

    invoke-static/range {v45 .. v45}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v58

    invoke-static/range {v46 .. v46}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v59

    invoke-static/range {v47 .. v47}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v60

    filled-new-array/range {v48 .. v60}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v52

    new-instance v0, LV2/m;

    const/16 v15, 0x1d

    invoke-direct {v0, v15}, LV2/m;-><init>(I)V

    new-instance v15, LV2/n;

    const/4 v8, 0x0

    invoke-direct {v15, v8}, LV2/n;-><init>(I)V

    const-string v50, "hours"

    const/16 v51, 0x28

    const-string v49, "h"

    move-object/from16 v48, v14

    move-object/from16 v53, v0

    move-object/from16 v54, v15

    invoke-direct/range {v48 .. v54}, LV2/p;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;LK4/c;LK4/c;)V

    new-instance v15, LV2/p;

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v48

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v49

    invoke-static/range {v29 .. v29}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v50

    invoke-static/range {v36 .. v36}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v51

    invoke-static/range {v37 .. v37}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v52

    invoke-static/range {v38 .. v38}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    filled-new-array/range {v48 .. v53}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v57

    new-instance v0, LV2/n;

    const/4 v8, 0x1

    invoke-direct {v0, v8}, LV2/n;-><init>(I)V

    new-instance v8, LR/F0;

    const/16 v10, 0x1d

    invoke-direct {v8, v10}, LR/F0;-><init>(I)V

    const-string v55, "sets"

    const/16 v56, 0x28

    const-string v54, "sw"

    move-object/from16 v53, v15

    move-object/from16 v58, v0

    move-object/from16 v59, v8

    invoke-direct/range {v53 .. v59}, LV2/p;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;LK4/c;LK4/c;)V

    new-instance v10, LV2/p;

    invoke-static/range {v45 .. v45}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v47 .. v47}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v0, v8, v2, v3, v4}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v62

    new-instance v0, LV2/m;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, LV2/m;-><init>(I)V

    new-instance v2, LV2/m;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, LV2/m;-><init>(I)V

    const-string v60, "kg"

    const/16 v61, 0x2d

    const-string v59, "vw"

    move-object/from16 v58, v10

    move-object/from16 v63, v0

    move-object/from16 v64, v2

    invoke-direct/range {v58 .. v64}, LV2/p;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;LK4/c;LK4/c;)V

    new-instance v18, LV2/p;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    const/4 v0, 0x4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v43

    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v44

    const/4 v0, 0x6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v45

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v46

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v47

    invoke-static/range {v28 .. v28}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v48

    filled-new-array/range {v42 .. v48}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v46

    new-instance v0, LV2/m;

    const/4 v2, 0x3

    invoke-direct {v0, v2}, LV2/m;-><init>(I)V

    new-instance v2, LV2/m;

    const/4 v3, 0x4

    invoke-direct {v2, v3}, LV2/m;-><init>(I)V

    const-string v44, "workouts"

    const/16 v45, 0x32

    const-string v43, "pw"

    move-object/from16 v42, v18

    move-object/from16 v47, v0

    move-object/from16 v48, v2

    invoke-direct/range {v42 .. v48}, LV2/p;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;LK4/c;LK4/c;)V

    new-instance v17, LV2/p;

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v29 .. v29}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {v36 .. v36}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static/range {v38 .. v38}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v0, v2, v3, v4}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v51

    new-instance v0, LV2/m;

    const/4 v2, 0x5

    invoke-direct {v0, v2}, LV2/m;-><init>(I)V

    new-instance v2, LV2/m;

    const/4 v3, 0x6

    invoke-direct {v2, v3}, LV2/m;-><init>(I)V

    const-string v49, "reps"

    const/16 v50, 0x28

    const-string v48, "rs"

    move-object/from16 v47, v17

    move-object/from16 v52, v0

    move-object/from16 v53, v2

    invoke-direct/range {v47 .. v53}, LV2/p;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;LK4/c;LK4/c;)V

    new-instance v19, LV2/p;

    invoke-static/range {v38 .. v38}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v39 .. v39}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {v40 .. v40}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0xfa

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static/range {v41 .. v41}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v0, v2, v3, v4, v8}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v27

    new-instance v0, LV2/m;

    const/4 v2, 0x7

    invoke-direct {v0, v2}, LV2/m;-><init>(I)V

    new-instance v2, LV2/m;

    const/16 v3, 0x8

    invoke-direct {v2, v3}, LV2/m;-><init>(I)V

    const-string v25, "kg"

    const/16 v26, 0x3c

    const-string v24, "x"

    move-object/from16 v23, v19

    move-object/from16 v28, v0

    move-object/from16 v29, v2

    invoke-direct/range {v23 .. v29}, LV2/p;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;LK4/c;LK4/c;)V

    new-instance v20, LV2/p;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v36 .. v36}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static/range {v38 .. v38}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v2, v0, v3, v4}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v46

    new-instance v0, LV2/m;

    const/16 v2, 0xa

    invoke-direct {v0, v2}, LV2/m;-><init>(I)V

    new-instance v2, LV2/m;

    const/16 v3, 0xb

    invoke-direct {v2, v3}, LV2/m;-><init>(I)V

    const-string v44, "workouts"

    const/16 v45, 0x1e

    const-string v43, "eb"

    move-object/from16 v42, v20

    move-object/from16 v47, v0

    move-object/from16 v48, v2

    invoke-direct/range {v42 .. v48}, LV2/p;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;LK4/c;LK4/c;)V

    new-instance v28, LV2/p;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {v36 .. v36}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static/range {v38 .. v38}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v0, v2, v3, v4}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v25

    new-instance v0, LV2/m;

    const/16 v2, 0xd

    invoke-direct {v0, v2}, LV2/m;-><init>(I)V

    new-instance v2, LV2/m;

    const/16 v3, 0xe

    invoke-direct {v2, v3}, LV2/m;-><init>(I)V

    const-string v23, "workouts"

    const/16 v24, 0x1e

    const-string v22, "no"

    move-object/from16 v21, v28

    move-object/from16 v26, v0

    move-object/from16 v27, v2

    invoke-direct/range {v21 .. v27}, LV2/p;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;LK4/c;LK4/c;)V

    new-instance v16, LV2/p;

    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v34 .. v34}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {v38 .. v38}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static/range {v41 .. v41}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v0, v2, v3, v4}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v46

    new-instance v0, LV2/m;

    const/16 v2, 0xf

    invoke-direct {v0, v2}, LV2/m;-><init>(I)V

    new-instance v2, LV2/m;

    const/16 v3, 0x10

    invoke-direct {v2, v3}, LV2/m;-><init>(I)V

    const-string v44, "workouts"

    const/16 v45, 0x1e

    const-string v43, "we"

    move-object/from16 v42, v16

    move-object/from16 v47, v0

    move-object/from16 v48, v2

    invoke-direct/range {v42 .. v48}, LV2/p;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;LK4/c;LK4/c;)V

    move-object v0, v7

    move-object v2, v5

    move-object v3, v9

    move-object v4, v6

    move-object v5, v11

    move-object v6, v12

    move-object v7, v13

    move-object v8, v14

    move-object v9, v15

    move-object/from16 v11, v18

    move-object/from16 v12, v17

    move-object/from16 v13, v19

    move-object/from16 v14, v20

    move-object/from16 v15, v28

    filled-new-array/range {v0 .. v16}, [LV2/p;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, LV2/q;->a:Ljava/util/List;

    new-instance v0, LV2/i0;

    const/4 v3, 0x0

    const/16 v4, 0x5dc

    const-string v2, "Newbie"

    const-wide v5, 0xff9ca3afL

    const-string v7, "Logged a few workouts and still opens the app\'s tutorial every time."

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, LV2/i0;-><init>(Ljava/lang/String;IIJLjava/lang/String;)V

    new-instance v2, LV2/i0;

    const/16 v10, 0x5dd

    const/16 v11, 0x1d4c

    const-string v9, "Tourist"

    const-wide v12, 0xff60a5faL

    const-string v14, "Dozens of sessions, most of them just walking around the floor."

    move-object v8, v2

    invoke-direct/range {v8 .. v14}, LV2/i0;-><init>(Ljava/lang/String;IIJLjava/lang/String;)V

    new-instance v3, LV2/i0;

    const/16 v17, 0x1d4d

    const/16 v18, 0x4c2c

    const-string v16, "Lazy"

    const-wide v19, 0xff34d399L

    const-string v21, "Consistent enough to stay on the list, but rest days have taken over."

    move-object v15, v3

    invoke-direct/range {v15 .. v21}, LV2/i0;-><init>(Ljava/lang/String;IIJLjava/lang/String;)V

    new-instance v11, LV2/i0;

    const/16 v6, 0x4c2d

    const v7, 0x9a4c

    const-string v5, "Selfie"

    const-wide v8, 0xfff472b6L

    const-string v10, "Hundreds of sessions, and a camera roll that is mostly mirror photos."

    move-object v4, v11

    invoke-direct/range {v4 .. v10}, LV2/i0;-><init>(Ljava/lang/String;IIJLjava/lang/String;)V

    new-instance v5, LV2/i0;

    const v14, 0x9a4d

    const v15, 0x10f7c

    const-string v13, "Sweaty"

    const-wide v16, 0xff22d3eeL

    const-string v18, "Real volume now. Every session leaves a visible mark on the equipment."

    move-object v12, v5

    invoke-direct/range {v12 .. v18}, LV2/i0;-><init>(Ljava/lang/String;IIJLjava/lang/String;)V

    new-instance v6, LV2/i0;

    const v21, 0x10f7d

    const v22, 0x184ac

    const-string v20, "Stacker"

    const-wide v23, 0xfffb923cL

    const-string v25, "Serious plate numbers and serious consistency. The accent of Peak."

    move-object/from16 v19, v6

    invoke-direct/range {v19 .. v25}, LV2/i0;-><init>(Ljava/lang/String;IIJLjava/lang/String;)V

    new-instance v7, LV2/i0;

    const v14, 0x184ad

    const v15, 0x1f9dc

    const-string v13, "Sleepy"

    const-wide v16, 0xffa78bfaL

    const-string v18, "Long seasons of training with a lot of rest in between."

    move-object v12, v7

    invoke-direct/range {v12 .. v18}, LV2/i0;-><init>(Ljava/lang/String;IIJLjava/lang/String;)V

    new-instance v8, LV2/i0;

    const v21, 0x1f9dd

    const v22, 0x25b84

    const-string v20, "Ghost"

    const-wide v23, 0xff64748bL

    const-string v25, "Thousands of sessions, most logged at 6 AM with no one around."

    move-object/from16 v19, v8

    invoke-direct/range {v19 .. v25}, LV2/i0;-><init>(Ljava/lang/String;IIJLjava/lang/String;)V

    new-instance v9, LV2/i0;

    const v14, 0x25b85

    const v15, 0x2bd2c

    const-string v13, "Legend"

    const-wide v16, 0xfffacc15L

    const-string v18, "Years of training that people in the gym have heard about."

    move-object v12, v9

    invoke-direct/range {v12 .. v18}, LV2/i0;-><init>(Ljava/lang/String;IIJLjava/lang/String;)V

    new-instance v10, LV2/i0;

    const v21, 0x2bd2d

    const v22, 0x30b4b

    const-string v20, "Mystery"

    const-wide v23, 0xff991b1bL

    const-string v25, "Almost there. The last few sessions have no notes and no explanation."

    move-object/from16 v19, v10

    invoke-direct/range {v19 .. v25}, LV2/i0;-><init>(Ljava/lang/String;IIJLjava/lang/String;)V

    new-instance v19, LV2/i0;

    const v14, 0x30b4c

    const v15, 0x30b4c

    const-string v13, "Null"

    const-wide v16, 0xff000000L

    const-string v18, "Nobody has reached it. The color exists in the code but is never rendered."

    move-object/from16 v12, v19

    invoke-direct/range {v12 .. v18}, LV2/i0;-><init>(Ljava/lang/String;IIJLjava/lang/String;)V

    move-object/from16 v11, v19

    filled-new-array/range {v1 .. v11}, [LV2/i0;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, LV2/q;->b:Ljava/util/List;

    return-void
.end method

.method public static a(Ljava/util/List;)LV2/A;
    .locals 30

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    invoke-interface/range {p0 .. p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v6, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LY2/f;

    iget-object v4, v4, LY2/f;->c:Ljava/util/List;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LY2/g;

    iget-object v7, v7, LY2/g;->c:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    add-int/2addr v5, v7

    goto :goto_1

    :cond_0
    add-int/2addr v6, v5

    goto :goto_0

    :cond_1
    invoke-interface/range {p0 .. p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v7, 0x0

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LY2/f;

    iget-object v4, v4, LY2/f;->c:Ljava/util/List;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LY2/g;

    iget-object v8, v8, LY2/g;->c:Ljava/util/List;

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v9, 0x0

    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, LY2/h;

    iget v10, v10, LY2/h;->c:I

    add-int/2addr v9, v10

    goto :goto_4

    :cond_2
    add-int/2addr v5, v9

    goto :goto_3

    :cond_3
    add-int/2addr v7, v5

    goto :goto_2

    :cond_4
    invoke-interface/range {p0 .. p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide/16 v8, 0x0

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, LY2/f;

    iget-object v10, v10, LY2/f;->c:Ljava/util/List;

    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const-wide/16 v11, 0x0

    :goto_6
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_6

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, LY2/g;

    iget-object v13, v13, LY2/g;->c:Ljava/util/List;

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    const-wide/16 v14, 0x0

    :goto_7
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_5

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v3, v16

    check-cast v3, LY2/h;

    iget v4, v3, LY2/h;->b:F

    iget v3, v3, LY2/h;->c:I

    int-to-float v3, v3

    mul-float/2addr v4, v3

    float-to-double v3, v4

    add-double/2addr v14, v3

    goto :goto_7

    :cond_5
    add-double/2addr v11, v14

    goto :goto_6

    :cond_6
    add-double/2addr v8, v11

    goto :goto_5

    :cond_7
    double-to-int v8, v8

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p0 .. p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/16 v5, 0xa

    if-eqz v4, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LY2/f;

    iget-object v4, v4, LY2/f;->c:Ljava/util/List;

    new-instance v9, Ljava/util/ArrayList;

    invoke-static {v4, v5}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v9, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_9
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LY2/g;

    iget-object v5, v5, LY2/g;->b:Ljava/lang/String;

    invoke-static {v5}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v10, "toLowerCase(...)"

    invoke-static {v5, v10}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_8
    invoke-static {v2, v9}, Ly4/q;->m(Ljava/util/ArrayList;Ljava/util/List;)V

    goto :goto_8

    :cond_9
    invoke-static {v2}, Ly4/l;->P(Ljava/util/ArrayList;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v9

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p0 .. p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LY2/f;

    iget-object v4, v4, LY2/f;->c:Ljava/util/List;

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, LY2/g;

    iget-object v11, v11, LY2/g;->c:Ljava/util/List;

    invoke-static {v10, v11}, Ly4/q;->m(Ljava/util/ArrayList;Ljava/util/List;)V

    goto :goto_b

    :cond_a
    invoke-static {v2, v10}, Ly4/q;->m(Ljava/util/ArrayList;Ljava/util/List;)V

    goto :goto_a

    :cond_b
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/16 v22, 0x0

    if-nez v4, :cond_c

    move-object/from16 v3, v22

    goto :goto_d

    :cond_c
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LY2/h;

    iget v4, v4, LY2/h;->b:F

    :goto_c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, LY2/h;

    iget v10, v10, LY2/h;->b:F

    invoke-static {v4, v10}, Ljava/lang/Math;->max(FF)F

    move-result v4

    goto :goto_c

    :cond_d
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    :goto_d
    if-eqz v3, :cond_e

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    float-to-int v3, v3

    move v10, v3

    goto :goto_e

    :cond_e
    const/4 v10, 0x0

    :goto_e
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_f

    move-object/from16 v4, v22

    goto :goto_10

    :cond_f
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LY2/h;

    iget v4, v4, LY2/h;->c:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :cond_10
    :goto_f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_11

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, LY2/h;

    iget v11, v11, LY2/h;->c:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v12

    if-gez v12, :cond_10

    move-object v4, v11

    goto :goto_f

    :cond_11
    :goto_10
    if-eqz v4, :cond_12

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_11

    :cond_12
    const/4 v3, 0x0

    :goto_11
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_13

    move-object/from16 v2, v22

    goto :goto_13

    :cond_13
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LY2/h;

    iget v11, v4, LY2/h;->b:F

    iget v4, v4, LY2/h;->c:I

    int-to-float v4, v4

    const/high16 v12, 0x41f00000    # 30.0f

    div-float/2addr v4, v12

    const/high16 v13, 0x3f800000    # 1.0f

    add-float/2addr v4, v13

    mul-float/2addr v4, v11

    :goto_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_14

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, LY2/h;

    iget v14, v11, LY2/h;->b:F

    iget v11, v11, LY2/h;->c:I

    int-to-float v11, v11

    div-float/2addr v11, v12

    add-float/2addr v11, v13

    mul-float/2addr v11, v14

    invoke-static {v4, v11}, Ljava/lang/Math;->max(FF)F

    move-result v4

    goto :goto_12

    :cond_14
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    :goto_13
    if-eqz v2, :cond_15

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    float-to-int v2, v2

    move/from16 v18, v2

    goto :goto_14

    :cond_15
    const/16 v18, 0x0

    :goto_14
    invoke-interface/range {p0 .. p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide/16 v11, 0x0

    move-wide v13, v11

    :goto_15
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_18

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LY2/f;

    move v15, v6

    iget-wide v5, v4, LY2/f;->a:J

    cmp-long v20, v5, v11

    if-lez v20, :cond_17

    iget-wide v11, v4, LY2/f;->b:J

    sub-long/2addr v11, v5

    const-wide/16 v4, 0x0

    cmp-long v6, v11, v4

    if-gez v6, :cond_16

    const-wide/16 v11, 0x0

    :cond_16
    move-wide v4, v11

    goto :goto_16

    :cond_17
    const-wide/16 v4, 0x0

    :goto_16
    add-long/2addr v13, v4

    move v6, v15

    const/16 v5, 0xa

    const-wide/16 v11, 0x0

    goto :goto_15

    :cond_18
    move v15, v6

    const-wide/32 v4, 0x36ee80

    div-long/2addr v13, v4

    long-to-int v11, v13

    invoke-interface/range {p0 .. p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_19

    move-object/from16 v4, v22

    goto :goto_1a

    :cond_19
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LY2/f;

    iget-object v4, v4, LY2/f;->c:Ljava/util/List;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :goto_17
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LY2/g;

    iget-object v6, v6, LY2/g;->c:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    add-int/2addr v5, v6

    goto :goto_17

    :cond_1a
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :cond_1b
    :goto_18
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LY2/f;

    iget-object v5, v5, LY2/f;->c:Ljava/util/List;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    :goto_19
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, LY2/g;

    iget-object v12, v12, LY2/g;->c:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    add-int/2addr v6, v12

    goto :goto_19

    :cond_1c
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v6

    if-gez v6, :cond_1b

    move-object v4, v5

    goto :goto_18

    :cond_1d
    :goto_1a
    if-eqz v4, :cond_1e

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_1b

    :cond_1e
    const/4 v2, 0x0

    :goto_1b
    invoke-interface/range {p0 .. p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_1f

    move/from16 v23, v3

    move-object/from16 v3, v22

    goto/16 :goto_21

    :cond_1f
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LY2/f;

    iget-object v5, v5, LY2/f;->c:Ljava/util/List;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const-wide/16 v12, 0x0

    :goto_1c
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_21

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LY2/g;

    iget-object v6, v6, LY2/g;->c:Ljava/util/List;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const-wide/16 v23, 0x0

    :goto_1d
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_20

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, LY2/h;

    move-object/from16 v25, v5

    iget v5, v14, LY2/h;->b:F

    iget v14, v14, LY2/h;->c:I

    int-to-float v14, v14

    mul-float/2addr v5, v14

    move-object v14, v6

    float-to-double v5, v5

    add-double v23, v23, v5

    move-object v6, v14

    move-object/from16 v5, v25

    goto :goto_1d

    :cond_20
    move-object/from16 v25, v5

    add-double v12, v12, v23

    goto :goto_1c

    :cond_21
    :goto_1e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_24

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LY2/f;

    iget-object v5, v5, LY2/f;->c:Ljava/util/List;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move/from16 v23, v3

    move-object v6, v4

    const-wide/16 v3, 0x0

    :goto_1f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_23

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, LY2/g;

    iget-object v14, v14, LY2/g;->c:Ljava/util/List;

    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    const-wide/16 v24, 0x0

    :goto_20
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v26

    if-eqz v26, :cond_22

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v26

    move-object/from16 v27, v5

    move-object/from16 v5, v26

    check-cast v5, LY2/h;

    move-object/from16 v26, v6

    iget v6, v5, LY2/h;->b:F

    iget v5, v5, LY2/h;->c:I

    int-to-float v5, v5

    mul-float/2addr v6, v5

    float-to-double v5, v6

    add-double v24, v24, v5

    move-object/from16 v6, v26

    move-object/from16 v5, v27

    goto :goto_20

    :cond_22
    move-object/from16 v27, v5

    move-object/from16 v26, v6

    add-double v3, v3, v24

    goto :goto_1f

    :cond_23
    move-object/from16 v26, v6

    invoke-static {v12, v13, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v12

    move/from16 v3, v23

    move-object/from16 v4, v26

    goto :goto_1e

    :cond_24
    move/from16 v23, v3

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    :goto_21
    if-eqz v3, :cond_25

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    double-to-int v3, v3

    move/from16 v16, v3

    goto :goto_22

    :cond_25
    const/16 v16, 0x0

    :goto_22
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    move-object/from16 v14, p0

    invoke-static {v14, v4}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface/range {p0 .. p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_23
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_26

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LY2/f;

    iget-wide v5, v5, LY2/f;->b:J

    invoke-virtual {v0, v5, v6}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v12

    int-to-long v12, v12

    add-long/2addr v5, v12

    const-wide/32 v12, 0x5265c00

    invoke-static {v5, v6, v12, v13}, Ljava/lang/Math;->floorDiv(JJ)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_26
    new-instance v4, Ljava/util/TreeSet;

    invoke-direct {v4}, Ljava/util/TreeSet;-><init>()V

    invoke-static {v3, v4}, Ly4/l;->L(Ljava/lang/Iterable;Ljava/util/AbstractCollection;)V

    invoke-static {v4}, Ly4/l;->M(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v3, v5}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_24
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v12, 0x3

    const/4 v13, 0x7

    if-eqz v6, :cond_27

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v26

    move-object/from16 v17, v5

    int-to-long v5, v12

    add-long v26, v26, v5

    int-to-long v5, v13

    div-long v26, v26, v5

    invoke-static/range {v26 .. v27}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v5, v17

    goto :goto_24

    :cond_27
    new-instance v5, Ljava/util/TreeSet;

    invoke-direct {v5}, Ljava/util/TreeSet;-><init>()V

    invoke-static {v4, v5}, Ly4/l;->L(Ljava/lang/Iterable;Ljava/util/AbstractCollection;)V

    invoke-static {v5}, Ly4/l;->M(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v6

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_25
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_29

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object/from16 v19, v13

    check-cast v19, Ljava/lang/Long;

    invoke-virtual/range {v19 .. v19}, Ljava/lang/Long;->longValue()J

    move-result-wide v26

    move/from16 v19, v10

    move/from16 v28, v11

    int-to-long v10, v12

    add-long v26, v26, v10

    move-object/from16 v29, v13

    const/4 v10, 0x7

    int-to-long v12, v10

    div-long v26, v26, v12

    invoke-static/range {v26 .. v27}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-nez v12, :cond_28

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4, v10, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_28
    check-cast v12, Ljava/util/List;

    move-object/from16 v10, v29

    invoke-interface {v12, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v10, v19

    move/from16 v11, v28

    const/4 v12, 0x3

    const/4 v13, 0x7

    goto :goto_25

    :cond_29
    move/from16 v19, v10

    move/from16 v28, v11

    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface/range {p0 .. p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_26
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2b

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, LY2/f;

    move-object/from16 v27, v12

    iget-wide v11, v13, LY2/f;->b:J

    invoke-virtual {v0, v11, v12}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v13

    int-to-long v13, v13

    add-long/2addr v11, v13

    const-wide/32 v13, 0x5265c00

    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->floorDiv(JJ)J

    move-result-wide v11

    move v14, v9

    move-object/from16 v26, v10

    const/4 v13, 0x3

    int-to-long v9, v13

    add-long/2addr v11, v9

    move/from16 v29, v14

    const/4 v9, 0x7

    int-to-long v13, v9

    div-long/2addr v11, v13

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-nez v11, :cond_2a

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5, v9, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2a
    check-cast v11, Ljava/util/List;

    move-object/from16 v9, v27

    invoke-interface {v11, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v14, p0

    move-object/from16 v10, v26

    move/from16 v9, v29

    goto :goto_26

    :cond_2b
    move/from16 v29, v9

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_2c

    move-object/from16 v5, v22

    goto :goto_28

    :cond_2c
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    :cond_2d
    :goto_27
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v10

    if-gez v10, :cond_2d

    move-object v5, v9

    goto :goto_27

    :cond_2e
    :goto_28
    if-eqz v5, :cond_2f

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_29
    move v14, v0

    goto :goto_2a

    :cond_2f
    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result v0

    goto :goto_29

    :goto_2a
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    :goto_2b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LY2/f;

    iget-wide v9, v4, LY2/f;->a:J

    const-wide/16 v11, 0x0

    cmp-long v5, v9, v11

    iget-wide v11, v4, LY2/f;->b:J

    if-lez v5, :cond_30

    goto :goto_2c

    :cond_30
    move-wide v9, v11

    :goto_2c
    invoke-virtual {v1, v9, v10}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 v4, 0xb

    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v5

    const/16 v9, 0x8

    if-ge v5, v9, :cond_31

    add-int/lit8 v24, v24, 0x1

    :cond_31
    invoke-virtual {v1, v11, v12}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    const/16 v5, 0x15

    if-lt v4, v5, :cond_32

    add-int/lit8 v25, v25, 0x1

    :cond_32
    const/4 v4, 0x7

    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v5

    const/4 v9, 0x1

    if-eq v5, v9, :cond_33

    if-eq v5, v4, :cond_33

    goto :goto_2b

    :cond_33
    add-int/lit8 v26, v26, 0x1

    goto :goto_2b

    :cond_34
    new-instance v0, LV2/o;

    move-object v4, v0

    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v3}, LV2/q;->c(Ljava/util/List;)I

    move-result v12

    invoke-static {v6}, LV2/q;->c(Ljava/util/List;)I

    move-result v13

    move v6, v15

    move/from16 v9, v29

    move/from16 v10, v19

    move/from16 v11, v28

    move v15, v2

    move/from16 v17, v23

    move/from16 v19, v24

    move/from16 v20, v25

    move/from16 v21, v26

    invoke-direct/range {v4 .. v21}, LV2/o;-><init>(IIIIIIIIIIIIIIIII)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget-object v2, LV2/q;->a:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_35
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_38

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LV2/p;

    iget-object v4, v3, LV2/p;->d:Ljava/util/List;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :goto_2d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_35

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v7, v5, 0x1

    if-ltz v5, :cond_37

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v12

    new-instance v6, LV2/l;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v3, LV2/p;->a:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-object v10, v3, LV2/p;->e:LK4/c;

    invoke-interface {v10, v8}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    move-object v10, v8

    check-cast v10, Ljava/lang/String;

    iget v8, v3, LV2/p;->c:I

    int-to-double v13, v8

    move v15, v7

    const-wide v7, 0x3ff2666666666666L    # 1.15

    move-object/from16 v16, v4

    int-to-double v4, v5

    invoke-static {v7, v8, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    mul-double/2addr v4, v13

    const-wide/high16 v7, 0x4014000000000000L    # 5.0

    div-double/2addr v4, v7

    invoke-static {v4, v5}, LM4/a;->e(D)I

    move-result v4

    mul-int/lit8 v11, v4, 0xf

    iget-object v4, v3, LV2/p;->f:LK4/c;

    invoke-interface {v4, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-le v4, v12, :cond_36

    move v14, v12

    goto :goto_2e

    :cond_36
    move v14, v4

    :goto_2e
    iget-object v13, v3, LV2/p;->b:Ljava/lang/String;

    move-object v8, v6

    invoke-direct/range {v8 .. v14}, LV2/l;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;I)V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v5, v15

    move-object/from16 v4, v16

    goto :goto_2d

    :cond_37
    invoke-static {}, LP3/v5;->j()V

    throw v22

    :cond_38
    new-instance v0, LV2/A;

    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    invoke-direct {v0, v1}, LV2/A;-><init>(Ljava/util/ArrayList;)V

    return-object v0
.end method

.method public static b(I)Ljava/lang/String;
    .locals 9

    sget-object v0, LJ2/e;->a:LJ2/e;

    invoke-static {}, LJ2/e;->d()Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "%.1f"

    const-wide v3, 0x408f400000000000L    # 1000.0

    if-eqz v0, :cond_2

    int-to-double v5, p0

    const-wide v7, 0x4001a3112c782e0fL    # 2.2046226

    mul-double/2addr v5, v7

    cmpl-double p0, v5, v3

    if-ltz p0, :cond_1

    div-double/2addr v5, v3

    double-to-int p0, v5

    int-to-double v3, p0

    cmpg-double v0, v5, v3

    if-nez v0, :cond_0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "k lb"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_3

    :cond_1
    invoke-static {v5, v6}, LM4/a;->e(D)I

    move-result p0

    const-string v0, " lb"

    :goto_1
    invoke-static {p0, v0}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_3

    :cond_2
    const/16 v0, 0x3e8

    if-lt p0, v0, :cond_4

    int-to-double v5, p0

    div-double/2addr v5, v3

    double-to-int p0, v5

    int-to-double v3, p0

    cmpg-double v0, v5, v3

    if-nez v0, :cond_3

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_3
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " t"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_3

    :cond_4
    const-string v0, " kg"

    goto :goto_1

    :goto_3
    return-object p0
.end method

.method public static final c(Ljava/util/List;)I
    .locals 9

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    move v2, v1

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v2, v0, :cond_3

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    add-int/lit8 v7, v2, -0x1

    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    sub-long/2addr v5, v7

    const-wide/16 v7, 0x1

    cmp-long v5, v5, v7

    if-nez v5, :cond_1

    add-int/2addr v4, v1

    goto :goto_1

    :cond_1
    move v4, v1

    :goto_1
    if-le v4, v3, :cond_2

    move v3, v4

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v3
.end method

.method public static d(I)Ljava/lang/String;
    .locals 1

    sget-object v0, LJ2/e;->a:LJ2/e;

    invoke-static {}, LJ2/e;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    int-to-float p0, p0

    const v0, 0x400d1889

    mul-float/2addr p0, v0

    invoke-static {p0}, LM4/a;->f(F)I

    move-result p0

    const-string v0, " lb"

    :goto_0
    invoke-static {p0, v0}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_0
    const-string v0, " kg"

    goto :goto_0

    :goto_1
    return-object p0
.end method
