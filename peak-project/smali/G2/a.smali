.class public final LG2/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LG2/a;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget v2, v1, LG2/a;->a:I

    packed-switch v2, :pswitch_data_0

    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    move-object v4, v3

    move-object v5, v4

    :goto_0
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v6

    if-ge v6, v2, :cond_2

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    int-to-char v7, v6

    const/4 v8, 0x1

    if-eq v7, v8, :cond_1

    const/4 v8, 0x2

    if-eq v7, v8, :cond_0

    invoke-static {v0, v6}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_0

    :cond_0
    invoke-static {v0, v6}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v5

    goto :goto_0

    :cond_1
    invoke-static {v0, v6}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v4

    goto :goto_0

    :cond_2
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/V;

    if-nez v4, :cond_3

    move-object v2, v3

    goto :goto_1

    :cond_3
    array-length v2, v4

    invoke-static {v4, v2}, LM3/Z;->j([BI)LM3/Z;

    move-result-object v2

    :goto_1
    if-nez v5, :cond_4

    goto :goto_2

    :cond_4
    array-length v3, v5

    invoke-static {v5, v3}, LM3/Z;->j([BI)LM3/Z;

    move-result-object v3

    :goto_2
    invoke-direct {v0, v2, v3}, LI3/V;-><init>(LM3/Z;LM3/Z;)V

    return-object v0

    :pswitch_0
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    :goto_3
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v2, :cond_6

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x1

    if-eq v5, v6, :cond_5

    invoke-static {v0, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_3

    :cond_5
    invoke-static {v0, v4}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v3

    goto :goto_3

    :cond_6
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/h;

    invoke-direct {v0, v3}, LI3/h;-><init>(Z)V

    return-object v0

    :pswitch_1
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    move-object v5, v3

    move-object v6, v5

    move-object v7, v6

    move-object v8, v7

    move-object v9, v8

    move-object v10, v9

    move-object v11, v10

    move-object v12, v11

    move-object v13, v12

    move-object v14, v13

    move-object v15, v14

    move-object/from16 v16, v15

    :goto_4
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    if-ge v3, v2, :cond_7

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    int-to-char v4, v3

    packed-switch v4, :pswitch_data_1

    invoke-static {v0, v3}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_4

    :pswitch_2
    sget-object v4, LI3/Q;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object/from16 v16, v3

    check-cast v16, LI3/Q;

    goto :goto_4

    :pswitch_3
    sget-object v4, LI3/T;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v15, v3

    check-cast v15, LI3/T;

    goto :goto_4

    :pswitch_4
    sget-object v4, LI3/S;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v14, v3

    check-cast v14, LI3/S;

    goto :goto_4

    :pswitch_5
    sget-object v4, LI3/t;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v13, v3

    check-cast v13, LI3/t;

    goto :goto_4

    :pswitch_6
    sget-object v4, LI3/P;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v12, v3

    check-cast v12, LI3/P;

    goto :goto_4

    :pswitch_7
    sget-object v4, LI3/a0;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v11, v3

    check-cast v11, LI3/a0;

    goto :goto_4

    :pswitch_8
    sget-object v4, LI3/O;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v10, v3

    check-cast v10, LI3/O;

    goto :goto_4

    :pswitch_9
    sget-object v4, LI3/N;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v9, v3

    check-cast v9, LI3/N;

    goto :goto_4

    :pswitch_a
    sget-object v4, LI3/b0;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v8, v3

    check-cast v8, LI3/b0;

    goto :goto_4

    :pswitch_b
    sget-object v4, LI3/J;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v7, v3

    check-cast v7, LI3/J;

    goto :goto_4

    :pswitch_c
    sget-object v4, LI3/Z;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v6, v3

    check-cast v6, LI3/Z;

    goto/16 :goto_4

    :pswitch_d
    sget-object v4, LI3/s;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v5, v3

    check-cast v5, LI3/s;

    goto/16 :goto_4

    :cond_7
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/f;

    move-object v4, v0

    invoke-direct/range {v4 .. v16}, LI3/f;-><init>(LI3/s;LI3/Z;LI3/J;LI3/b0;LI3/N;LI3/O;LI3/a0;LI3/P;LI3/t;LI3/S;LI3/T;LI3/Q;)V

    return-object v0

    :pswitch_e
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    move-object v5, v3

    move-object v6, v5

    move-object v7, v6

    move-object v8, v7

    move-object v9, v8

    :goto_5
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    if-ge v3, v2, :cond_d

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    int-to-char v4, v3

    const/4 v10, 0x1

    if-eq v4, v10, :cond_c

    const/4 v10, 0x2

    if-eq v4, v10, :cond_b

    const/4 v10, 0x3

    if-eq v4, v10, :cond_a

    const/4 v10, 0x4

    if-eq v4, v10, :cond_9

    const/4 v10, 0x5

    if-eq v4, v10, :cond_8

    invoke-static {v0, v3}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_5

    :cond_8
    invoke-static {v0, v3}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v9

    goto :goto_5

    :cond_9
    sget-object v4, LI3/W;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v8, v3

    check-cast v8, LI3/W;

    goto :goto_5

    :cond_a
    sget-object v4, LI3/h;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v7, v3

    check-cast v7, LI3/h;

    goto :goto_5

    :cond_b
    sget-object v4, LI3/V;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v6, v3

    check-cast v6, LI3/V;

    goto :goto_5

    :cond_c
    sget-object v4, LI3/L;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v5, v3

    check-cast v5, LI3/L;

    goto :goto_5

    :cond_d
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/g;

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, LI3/g;-><init>(LI3/L;LI3/V;LI3/h;LI3/W;Ljava/lang/String;)V

    return-object v0

    :pswitch_f
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_6
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v6

    if-ge v6, v2, :cond_11

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    int-to-char v7, v6

    const/4 v8, 0x1

    if-eq v7, v8, :cond_10

    const/4 v8, 0x2

    const/4 v9, 0x4

    if-eq v7, v8, :cond_f

    const/4 v8, 0x3

    if-eq v7, v8, :cond_e

    invoke-static {v0, v6}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_6

    :cond_e
    invoke-static {v0, v6, v9}, LP3/S4;->p(Landroid/os/Parcel;II)V

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    int-to-short v5, v5

    goto :goto_6

    :cond_f
    invoke-static {v0, v6, v9}, LP3/S4;->p(Landroid/os/Parcel;II)V

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-short v4, v4

    goto :goto_6

    :cond_10
    invoke-static {v0, v6}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v3

    goto :goto_6

    :cond_11
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/M;

    invoke-direct {v0, v3, v4, v5}, LI3/M;-><init>(ISS)V

    return-object v0

    :pswitch_10
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    :goto_7
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v2, :cond_13

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x1

    if-eq v5, v6, :cond_12

    invoke-static {v0, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_7

    :cond_12
    sget-object v3, LI3/M;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v4, v3}, LP3/S4;->f(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v3

    goto :goto_7

    :cond_13
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/L;

    invoke-direct {v0, v3}, LI3/L;-><init>(Ljava/util/ArrayList;)V

    return-object v0

    :pswitch_11
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    :try_start_0
    invoke-static {v0}, LI3/K;->a(Ljava/lang/String;)LI3/K;

    move-result-object v0
    :try_end_0
    .catch LI3/U; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    move-object v2, v0

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :pswitch_12
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    :goto_8
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v2, :cond_15

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x1

    if-eq v5, v6, :cond_14

    invoke-static {v0, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_8

    :cond_14
    invoke-static {v0, v4}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v3

    goto :goto_8

    :cond_15
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/J;

    invoke-direct {v0, v3}, LI3/J;-><init>(Z)V

    return-object v0

    :pswitch_13
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    :try_start_1
    invoke-static {v0}, LI3/e;->a(Ljava/lang/String;)LI3/e;

    move-result-object v0
    :try_end_1
    .catch LI3/d; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    :catch_1
    move-exception v0

    move-object v2, v0

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :pswitch_14
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    move-object v4, v3

    :goto_9
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5

    if-ge v5, v2, :cond_18

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    int-to-char v6, v5

    const/4 v7, 0x2

    if-eq v6, v7, :cond_17

    const/4 v7, 0x3

    if-eq v6, v7, :cond_16

    invoke-static {v0, v5}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_9

    :cond_16
    invoke-static {v0, v5}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_9

    :cond_17
    invoke-static {v0, v5}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_9

    :cond_18
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/I;

    invoke-direct {v0, v3, v4}, LI3/I;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :pswitch_15
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    :try_start_2
    invoke-static {v0}, LI3/G;->a(Ljava/lang/String;)LI3/G;

    move-result-object v0
    :try_end_2
    .catch LI3/H; {:try_start_2 .. :try_end_2} :catch_2

    return-object v0

    :catch_2
    move-exception v0

    move-object v2, v0

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :pswitch_16
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    :goto_a
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v2, :cond_1a

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x1

    if-eq v5, v6, :cond_19

    invoke-static {v0, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_a

    :cond_19
    invoke-static {v0, v4}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_a

    :cond_1a
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/T;

    invoke-direct {v0, v3}, LI3/T;-><init>(Ljava/lang/String;)V

    return-object v0

    :pswitch_17
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1b

    :try_start_3
    const-string v0, ""

    goto :goto_b

    :catch_3
    move-exception v0

    goto :goto_c

    :cond_1b
    :goto_b
    invoke-static {v0}, LI3/F;->a(Ljava/lang/String;)LI3/F;

    move-result-object v0
    :try_end_3
    .catch LI3/E; {:try_start_3 .. :try_end_3} :catch_3

    return-object v0

    :goto_c
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :pswitch_18
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    move-object v4, v3

    move-object v5, v4

    move-object v6, v5

    :goto_d
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v7

    if-ge v7, v2, :cond_20

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v7

    int-to-char v8, v7

    const/4 v9, 0x2

    if-eq v8, v9, :cond_1f

    const/4 v9, 0x3

    if-eq v8, v9, :cond_1e

    const/4 v9, 0x4

    if-eq v8, v9, :cond_1d

    const/4 v9, 0x5

    if-eq v8, v9, :cond_1c

    invoke-static {v0, v7}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_d

    :cond_1c
    invoke-static {v0, v7}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v6

    goto :goto_d

    :cond_1d
    invoke-static {v0, v7}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v5

    goto :goto_d

    :cond_1e
    invoke-static {v0, v7}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_d

    :cond_1f
    invoke-static {v0, v7}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v3

    goto :goto_d

    :cond_20
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/C;

    invoke-direct {v0, v3, v4, v5, v6}, LI3/C;-><init>([BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :pswitch_19
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    :try_start_4
    invoke-static {v0}, LI3/B;->a(Ljava/lang/String;)LI3/B;

    move-result-object v0
    :try_end_4
    .catch LI3/A; {:try_start_4 .. :try_end_4} :catch_4

    return-object v0

    :catch_4
    move-exception v0

    move-object v2, v0

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :pswitch_1a
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    move-object v4, v3

    move-object v5, v4

    :goto_e
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v6

    if-ge v6, v2, :cond_24

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    int-to-char v7, v6

    const/4 v8, 0x2

    if-eq v7, v8, :cond_23

    const/4 v8, 0x3

    if-eq v7, v8, :cond_22

    const/4 v8, 0x4

    if-eq v7, v8, :cond_21

    invoke-static {v0, v6}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_e

    :cond_21
    invoke-static {v0, v6}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v5

    goto :goto_e

    :cond_22
    invoke-static {v0, v6}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_e

    :cond_23
    invoke-static {v0, v6}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_e

    :cond_24
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/z;

    invoke-direct {v0, v3, v4, v5}, LI3/z;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :pswitch_1b
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    move-object v4, v3

    move-object v5, v4

    :goto_f
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v6

    if-ge v6, v2, :cond_28

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    int-to-char v7, v6

    const/4 v8, 0x2

    if-eq v7, v8, :cond_27

    const/4 v8, 0x3

    if-eq v7, v8, :cond_25

    invoke-static {v0, v6}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_f

    :cond_25
    invoke-static {v0, v6}, LP3/S4;->l(Landroid/os/Parcel;I)I

    move-result v5

    if-nez v5, :cond_26

    move-object v5, v3

    goto :goto_f

    :cond_26
    const/4 v6, 0x4

    invoke-static {v0, v5, v6}, LP3/S4;->o(Landroid/os/Parcel;II)V

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    goto :goto_f

    :cond_27
    invoke-static {v0, v6}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_f

    :cond_28
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/y;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {v0, v2, v4}, LI3/y;-><init>(ILjava/lang/String;)V

    return-object v0

    :pswitch_1c
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    move-object v4, v3

    move-object v5, v4

    :goto_10
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v6

    if-ge v6, v2, :cond_2c

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    int-to-char v7, v6

    const/4 v8, 0x2

    if-eq v7, v8, :cond_2b

    const/4 v8, 0x3

    if-eq v7, v8, :cond_2a

    const/4 v8, 0x4

    if-eq v7, v8, :cond_29

    invoke-static {v0, v6}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_10

    :cond_29
    sget-object v5, Lcom/google/android/gms/fido/common/Transport;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v6, v5}, LP3/S4;->f(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v5

    goto :goto_10

    :cond_2a
    invoke-static {v0, v6}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v4

    goto :goto_10

    :cond_2b
    invoke-static {v0, v6}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_10

    :cond_2c
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/x;

    invoke-direct {v0, v3, v4, v5}, LI3/x;-><init>(Ljava/lang/String;[BLjava/util/ArrayList;)V

    return-object v0

    :pswitch_1d
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    move-object v5, v3

    move-object v6, v5

    move-object v7, v6

    move-object v8, v7

    move-object v9, v8

    move-object v10, v9

    move-object v11, v10

    move-object v12, v11

    :goto_11
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    if-ge v3, v2, :cond_2d

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    int-to-char v4, v3

    packed-switch v4, :pswitch_data_2

    invoke-static {v0, v3}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_11

    :pswitch_1e
    invoke-static {v0, v3}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    goto :goto_11

    :pswitch_1f
    invoke-static {v0, v3}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v12

    goto :goto_11

    :pswitch_20
    sget-object v4, LI3/g;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v11, v3

    check-cast v11, LI3/g;

    goto :goto_11

    :pswitch_21
    sget-object v4, LI3/k;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v10, v3

    check-cast v10, LI3/k;

    goto :goto_11

    :pswitch_22
    sget-object v4, LI3/i;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v9, v3

    check-cast v9, LI3/i;

    goto :goto_11

    :pswitch_23
    sget-object v4, LI3/j;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v8, v3

    check-cast v8, LI3/j;

    goto :goto_11

    :pswitch_24
    invoke-static {v0, v3}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v7

    goto :goto_11

    :pswitch_25
    invoke-static {v0, v3}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v6

    goto :goto_11

    :pswitch_26
    invoke-static {v0, v3}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v5

    goto :goto_11

    :cond_2d
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/u;

    move-object v4, v0

    invoke-direct/range {v4 .. v12}, LI3/u;-><init>(Ljava/lang/String;Ljava/lang/String;[BLI3/j;LI3/i;LI3/k;LI3/g;Ljava/lang/String;)V

    return-object v0

    :pswitch_27
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    :goto_12
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v2, :cond_30

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v3, v4

    packed-switch v3, :pswitch_data_3

    invoke-static {v0, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_12

    :pswitch_28
    sget-object v3, Landroid/os/ResultReceiver;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v4, v3}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, Landroid/os/ResultReceiver;

    goto :goto_12

    :pswitch_29
    invoke-static {v0, v4}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v16

    goto :goto_12

    :pswitch_2a
    sget-object v3, LI3/f;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v4, v3}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v15, v3

    check-cast v15, LI3/f;

    goto :goto_12

    :pswitch_2b
    invoke-static {v0, v4}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v14

    goto :goto_12

    :pswitch_2c
    sget-object v3, LI3/I;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v4, v3}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v13, v3

    check-cast v13, LI3/I;

    goto :goto_12

    :pswitch_2d
    invoke-static {v0, v4}, LP3/S4;->l(Landroid/os/Parcel;I)I

    move-result v3

    if-nez v3, :cond_2e

    const/4 v12, 0x0

    goto :goto_12

    :cond_2e
    const/4 v4, 0x4

    invoke-static {v0, v3, v4}, LP3/S4;->o(Landroid/os/Parcel;II)V

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object v12, v3

    goto :goto_12

    :pswitch_2e
    sget-object v3, LI3/m;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v4, v3}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v11, v3

    check-cast v11, LI3/m;

    goto :goto_12

    :pswitch_2f
    sget-object v3, LI3/x;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v4, v3}, LP3/S4;->f(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v10

    goto :goto_12

    :pswitch_30
    invoke-static {v0, v4}, LP3/S4;->l(Landroid/os/Parcel;I)I

    move-result v3

    if-nez v3, :cond_2f

    const/4 v9, 0x0

    goto :goto_12

    :cond_2f
    const/16 v4, 0x8

    invoke-static {v0, v3, v4}, LP3/S4;->o(Landroid/os/Parcel;II)V

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    move-object v9, v3

    goto :goto_12

    :pswitch_31
    sget-object v3, LI3/y;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v4, v3}, LP3/S4;->f(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v8

    goto :goto_12

    :pswitch_32
    invoke-static {v0, v4}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v7

    goto/16 :goto_12

    :pswitch_33
    sget-object v3, LI3/C;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v4, v3}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v6, v3

    check-cast v6, LI3/C;

    goto/16 :goto_12

    :pswitch_34
    sget-object v3, LI3/z;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v4, v3}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v5, v3

    check-cast v5, LI3/z;

    goto/16 :goto_12

    :cond_30
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/w;

    move-object v4, v0

    invoke-direct/range {v4 .. v17}, LI3/w;-><init>(LI3/z;LI3/C;[BLjava/util/ArrayList;Ljava/lang/Double;Ljava/util/ArrayList;LI3/m;Ljava/lang/Integer;LI3/I;Ljava/lang/String;LI3/f;Ljava/lang/String;Landroid/os/ResultReceiver;)V

    return-object v0

    :pswitch_35
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    :goto_13
    move-object v4, v3

    :goto_14
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5

    if-ge v5, v2, :cond_34

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    int-to-char v6, v5

    const/4 v7, 0x1

    if-eq v6, v7, :cond_31

    invoke-static {v0, v5}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_14

    :cond_31
    invoke-static {v0, v5}, LP3/S4;->l(Landroid/os/Parcel;I)I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5

    if-nez v4, :cond_32

    goto :goto_13

    :cond_32
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    new-array v7, v6, [[B

    const/4 v8, 0x0

    :goto_15
    if-ge v8, v6, :cond_33

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v9

    aput-object v9, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_15

    :cond_33
    add-int/2addr v5, v4

    invoke-virtual {v0, v5}, Landroid/os/Parcel;->setDataPosition(I)V

    move-object v4, v7

    goto :goto_14

    :cond_34
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/S;

    invoke-direct {v0, v4}, LI3/S;-><init>([[B)V

    return-object v0

    :pswitch_36
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, v4

    move-object v6, v5

    move-object v7, v6

    :goto_16
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v8

    if-ge v8, v2, :cond_39

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v8

    int-to-char v9, v8

    const/4 v10, 0x1

    if-eq v9, v10, :cond_38

    const/4 v10, 0x2

    if-eq v9, v10, :cond_37

    const/4 v10, 0x3

    if-eq v9, v10, :cond_36

    const/4 v10, 0x4

    if-eq v9, v10, :cond_35

    invoke-static {v0, v8}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_16

    :cond_35
    invoke-static {v0, v8}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v3

    goto :goto_16

    :cond_36
    invoke-static {v0, v8}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v7

    goto :goto_16

    :cond_37
    invoke-static {v0, v8}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v6

    goto :goto_16

    :cond_38
    invoke-static {v0, v8}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v5

    goto :goto_16

    :cond_39
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/Q;

    if-nez v5, :cond_3a

    move-object v2, v4

    goto :goto_17

    :cond_3a
    array-length v2, v5

    invoke-static {v5, v2}, LM3/Z;->j([BI)LM3/Z;

    move-result-object v2

    :goto_17
    if-nez v6, :cond_3b

    move-object v5, v4

    goto :goto_18

    :cond_3b
    array-length v5, v6

    invoke-static {v6, v5}, LM3/Z;->j([BI)LM3/Z;

    move-result-object v5

    :goto_18
    if-nez v7, :cond_3c

    goto :goto_19

    :cond_3c
    array-length v4, v7

    invoke-static {v7, v4}, LM3/Z;->j([BI)LM3/Z;

    move-result-object v4

    :goto_19
    invoke-direct {v0, v2, v5, v4, v3}, LI3/Q;-><init>(LM3/Z;LM3/Z;LM3/Z;I)V

    return-object v0

    :pswitch_37
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    :goto_1a
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v2, :cond_3e

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x1

    if-eq v5, v6, :cond_3d

    invoke-static {v0, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_1a

    :cond_3d
    invoke-static {v0, v4}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1a

    :cond_3e
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/P;

    invoke-direct {v0, v3}, LI3/P;-><init>(Ljava/lang/String;)V

    return-object v0

    :pswitch_38
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    :goto_1b
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v2, :cond_40

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x1

    if-eq v5, v6, :cond_3f

    invoke-static {v0, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_1b

    :cond_3f
    invoke-static {v0, v4}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v3

    goto :goto_1b

    :cond_40
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/t;

    invoke-direct {v0, v3}, LI3/t;-><init>(Z)V

    return-object v0

    :pswitch_39
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    :goto_1c
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v2, :cond_42

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x1

    if-eq v5, v6, :cond_41

    invoke-static {v0, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_1c

    :cond_41
    invoke-static {v0, v4}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v3

    goto :goto_1c

    :cond_42
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/O;

    invoke-direct {v0, v3}, LI3/O;-><init>(Z)V

    return-object v0

    :pswitch_3a
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const-wide/16 v3, 0x0

    :goto_1d
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5

    if-ge v5, v2, :cond_44

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    int-to-char v6, v5

    const/4 v7, 0x1

    if-eq v6, v7, :cond_43

    invoke-static {v0, v5}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_1d

    :cond_43
    invoke-static {v0, v5}, LP3/S4;->k(Landroid/os/Parcel;I)J

    move-result-wide v3

    goto :goto_1d

    :cond_44
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/N;

    invoke-direct {v0, v3, v4}, LI3/N;-><init>(J)V

    return-object v0

    :pswitch_3b
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    :goto_1e
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v2, :cond_46

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x1

    if-eq v5, v6, :cond_45

    invoke-static {v0, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_1e

    :cond_45
    invoke-static {v0, v4}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v3

    goto :goto_1e

    :cond_46
    invoke-static {v0, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v0, LI3/b0;

    invoke-direct {v0, v3}, LI3/b0;-><init>(Z)V

    return-object v0

    :pswitch_3c
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    :try_start_5
    invoke-static {v0}, LI3/c;->a(Ljava/lang/String;)LI3/c;

    move-result-object v0
    :try_end_5
    .catch LI3/b; {:try_start_5 .. :try_end_5} :catch_5

    return-object v0

    :catch_5
    move-exception v0

    move-object v2, v0

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :pswitch_3d
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    :try_start_6
    invoke-static {v0}, Lcom/google/android/gms/fido/common/Transport;->a(Ljava/lang/String;)Lcom/google/android/gms/fido/common/Transport;

    move-result-object v0
    :try_end_6
    .catch LG3/a; {:try_start_6 .. :try_end_6} :catch_6

    return-object v0

    :catch_6
    move-exception v0

    move-object v2, v0

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :pswitch_3e
    new-instance v2, Landroidx/versionedparcelable/ParcelImpl;

    invoke-direct {v2, v0}, Landroidx/versionedparcelable/ParcelImpl;-><init>(Landroid/os/Parcel;)V

    return-object v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_27
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x2
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x2
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
    .end packed-switch
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .locals 1

    iget v0, p0, LG2/a;->a:I

    packed-switch v0, :pswitch_data_0

    new-array p1, p1, [LI3/V;

    return-object p1

    :pswitch_0
    new-array p1, p1, [LI3/h;

    return-object p1

    :pswitch_1
    new-array p1, p1, [LI3/f;

    return-object p1

    :pswitch_2
    new-array p1, p1, [LI3/g;

    return-object p1

    :pswitch_3
    new-array p1, p1, [LI3/M;

    return-object p1

    :pswitch_4
    new-array p1, p1, [LI3/L;

    return-object p1

    :pswitch_5
    new-array p1, p1, [LI3/K;

    return-object p1

    :pswitch_6
    new-array p1, p1, [LI3/J;

    return-object p1

    :pswitch_7
    new-array p1, p1, [LI3/e;

    return-object p1

    :pswitch_8
    new-array p1, p1, [LI3/I;

    return-object p1

    :pswitch_9
    new-array p1, p1, [LI3/G;

    return-object p1

    :pswitch_a
    new-array p1, p1, [LI3/T;

    return-object p1

    :pswitch_b
    new-array p1, p1, [LI3/F;

    return-object p1

    :pswitch_c
    new-array p1, p1, [LI3/C;

    return-object p1

    :pswitch_d
    new-array p1, p1, [LI3/B;

    return-object p1

    :pswitch_e
    new-array p1, p1, [LI3/z;

    return-object p1

    :pswitch_f
    new-array p1, p1, [LI3/y;

    return-object p1

    :pswitch_10
    new-array p1, p1, [LI3/x;

    return-object p1

    :pswitch_11
    new-array p1, p1, [LI3/u;

    return-object p1

    :pswitch_12
    new-array p1, p1, [LI3/w;

    return-object p1

    :pswitch_13
    new-array p1, p1, [LI3/S;

    return-object p1

    :pswitch_14
    new-array p1, p1, [LI3/Q;

    return-object p1

    :pswitch_15
    new-array p1, p1, [LI3/P;

    return-object p1

    :pswitch_16
    new-array p1, p1, [LI3/t;

    return-object p1

    :pswitch_17
    new-array p1, p1, [LI3/O;

    return-object p1

    :pswitch_18
    new-array p1, p1, [LI3/N;

    return-object p1

    :pswitch_19
    new-array p1, p1, [LI3/b0;

    return-object p1

    :pswitch_1a
    new-array p1, p1, [LI3/c;

    return-object p1

    :pswitch_1b
    new-array p1, p1, [Lcom/google/android/gms/fido/common/Transport;

    return-object p1

    :pswitch_1c
    new-array p1, p1, [Landroidx/versionedparcelable/ParcelImpl;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
