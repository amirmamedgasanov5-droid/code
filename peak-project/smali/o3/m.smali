.class public final Lo3/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lo3/m;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lu3/d;Landroid/os/Parcel;I)V
    .locals 4

    const/16 v0, 0x4f45

    invoke-static {p1, v0}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result v0

    iget v1, p0, Lu3/d;->I:I

    const/4 v2, 0x1

    const/4 v3, 0x4

    invoke-static {p1, v2, v3}, LP3/T4;->i(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v1, 0x2

    invoke-static {p1, v1, v3}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget v1, p0, Lu3/d;->J:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v1, 0x3

    invoke-static {p1, v1, v3}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget v1, p0, Lu3/d;->K:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v1, p0, Lu3/d;->L:Ljava/lang/String;

    invoke-static {p1, v3, v1}, LP3/T4;->d(Landroid/os/Parcel;ILjava/lang/String;)V

    iget-object v1, p0, Lu3/d;->M:Landroid/os/IBinder;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x5

    invoke-static {p1, v2}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result v2

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    invoke-static {p1, v2}, LP3/T4;->h(Landroid/os/Parcel;I)V

    :goto_0
    const/4 v1, 0x6

    iget-object v2, p0, Lu3/d;->N:[Lcom/google/android/gms/common/api/Scope;

    invoke-static {p1, v1, v2, p2}, LP3/T4;->e(Landroid/os/Parcel;I[Landroid/os/Parcelable;I)V

    const/4 v1, 0x7

    iget-object v2, p0, Lu3/d;->O:Landroid/os/Bundle;

    invoke-static {p1, v1, v2}, LP3/T4;->a(Landroid/os/Parcel;ILandroid/os/Bundle;)V

    const/16 v1, 0x8

    iget-object v2, p0, Lu3/d;->P:Landroid/accounts/Account;

    invoke-static {p1, v1, v2, p2}, LP3/T4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    const/16 v1, 0xa

    iget-object v2, p0, Lu3/d;->Q:[Lr3/c;

    invoke-static {p1, v1, v2, p2}, LP3/T4;->e(Landroid/os/Parcel;I[Landroid/os/Parcelable;I)V

    const/16 v1, 0xb

    iget-object v2, p0, Lu3/d;->R:[Lr3/c;

    invoke-static {p1, v1, v2, p2}, LP3/T4;->e(Landroid/os/Parcel;I[Landroid/os/Parcelable;I)V

    const/16 p2, 0xc

    invoke-static {p1, p2, v3}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget-boolean p2, p0, Lu3/d;->S:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    const/16 p2, 0xd

    invoke-static {p1, p2, v3}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget p2, p0, Lu3/d;->T:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-boolean p2, p0, Lu3/d;->U:Z

    const/16 v1, 0xe

    invoke-static {p1, v1, v3}, LP3/T4;->i(Landroid/os/Parcel;II)V

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    const/16 p2, 0xf

    iget-object p0, p0, Lu3/d;->V:Ljava/lang/String;

    invoke-static {p1, p2, p0}, LP3/T4;->d(Landroid/os/Parcel;ILjava/lang/String;)V

    invoke-static {p1, v0}, LP3/T4;->h(Landroid/os/Parcel;I)V

    return-void
.end method


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lo3/m;->a:I

    packed-switch v2, :pswitch_data_0

    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5

    if-ge v5, v2, :cond_2

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    int-to-char v6, v5

    const/4 v7, 0x1

    if-eq v6, v7, :cond_1

    const/4 v7, 0x2

    if-eq v6, v7, :cond_0

    invoke-static {v1, v5}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_0

    :cond_0
    invoke-static {v1, v5}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v4

    goto :goto_0

    :cond_1
    invoke-static {v1, v5}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v3

    goto :goto_0

    :cond_2
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Ly3/c;

    invoke-direct {v1, v3, v4}, Ly3/c;-><init>(IZ)V

    return-object v1

    :pswitch_0
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    :goto_1
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v2, :cond_4

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x1

    if-eq v5, v6, :cond_3

    invoke-static {v1, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_1

    :cond_3
    sget-object v3, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v4, v3}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Landroid/app/PendingIntent;

    goto :goto_1

    :cond_4
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Ly3/b;

    invoke-direct {v1, v3}, Ly3/b;-><init>(Landroid/app/PendingIntent;)V

    return-object v1

    :pswitch_1
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_2
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5

    if-ge v5, v2, :cond_7

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    int-to-char v6, v5

    const/4 v7, 0x1

    if-eq v6, v7, :cond_6

    const/4 v7, 0x2

    if-eq v6, v7, :cond_5

    invoke-static {v1, v5}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_2

    :cond_5
    invoke-static {v1, v5}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v4

    goto :goto_2

    :cond_6
    invoke-static {v1, v5}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v3

    goto :goto_2

    :cond_7
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Ly3/a;

    invoke-direct {v1, v4, v3}, Ly3/a;-><init>(IZ)V

    return-object v1

    :pswitch_2
    const-string v2, "inParcel"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lx2/l;

    invoke-direct {v2, v1}, Lx2/l;-><init>(Landroid/os/Parcel;)V

    return-object v2

    :pswitch_3
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    sget-object v3, Lu3/d;->W:[Lcom/google/android/gms/common/api/Scope;

    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    sget-object v5, Lu3/d;->X:[Lr3/c;

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v14, v3

    move-object v15, v4

    move-object/from16 v17, v5

    move-object/from16 v18, v17

    move-object v12, v6

    move-object v13, v12

    move-object/from16 v16, v13

    move-object/from16 v22, v16

    move v9, v7

    move v10, v9

    move v11, v10

    move/from16 v19, v11

    move/from16 v20, v19

    move/from16 v21, v20

    :goto_3
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    if-ge v3, v2, :cond_9

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    int-to-char v4, v3

    packed-switch v4, :pswitch_data_1

    :pswitch_4
    invoke-static {v1, v3}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_3

    :pswitch_5
    invoke-static {v1, v3}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v22

    goto :goto_3

    :pswitch_6
    invoke-static {v1, v3}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v21

    goto :goto_3

    :pswitch_7
    invoke-static {v1, v3}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v20

    goto :goto_3

    :pswitch_8
    invoke-static {v1, v3}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v19

    goto :goto_3

    :pswitch_9
    sget-object v4, Lr3/c;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v3, v4}, LP3/S4;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v18, v3

    check-cast v18, [Lr3/c;

    goto :goto_3

    :pswitch_a
    sget-object v4, Lr3/c;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v3, v4}, LP3/S4;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, [Lr3/c;

    goto :goto_3

    :pswitch_b
    sget-object v4, Landroid/accounts/Account;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object/from16 v16, v3

    check-cast v16, Landroid/accounts/Account;

    goto :goto_3

    :pswitch_c
    invoke-static {v1, v3}, LP3/S4;->a(Landroid/os/Parcel;I)Landroid/os/Bundle;

    move-result-object v15

    goto :goto_3

    :pswitch_d
    sget-object v4, Lcom/google/android/gms/common/api/Scope;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v3, v4}, LP3/S4;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v3

    move-object v14, v3

    check-cast v14, [Lcom/google/android/gms/common/api/Scope;

    goto :goto_3

    :pswitch_e
    invoke-static {v1, v3}, LP3/S4;->l(Landroid/os/Parcel;I)I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-nez v3, :cond_8

    move-object v13, v6

    goto :goto_3

    :cond_8
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v5

    add-int/2addr v4, v3

    invoke-virtual {v1, v4}, Landroid/os/Parcel;->setDataPosition(I)V

    move-object v13, v5

    goto :goto_3

    :pswitch_f
    invoke-static {v1, v3}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v12

    goto :goto_3

    :pswitch_10
    invoke-static {v1, v3}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v11

    goto :goto_3

    :pswitch_11
    invoke-static {v1, v3}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v10

    goto :goto_3

    :pswitch_12
    invoke-static {v1, v3}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v9

    goto :goto_3

    :cond_9
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Lu3/d;

    move-object v8, v1

    invoke-direct/range {v8 .. v22}, Lu3/d;-><init>(IIILjava/lang/String;Landroid/os/IBinder;[Lcom/google/android/gms/common/api/Scope;Landroid/os/Bundle;Landroid/accounts/Account;[Lr3/c;[Lr3/c;ZIZLjava/lang/String;)V

    return-object v1

    :pswitch_13
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v6, v3

    move-object v9, v6

    move-object v11, v9

    move v7, v4

    move v8, v7

    move v10, v8

    :goto_4
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v2, :cond_c

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    packed-switch v5, :pswitch_data_2

    invoke-static {v1, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_4

    :pswitch_14
    invoke-static {v1, v4}, LP3/S4;->l(Landroid/os/Parcel;I)I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5

    if-nez v4, :cond_a

    move-object v11, v3

    goto :goto_4

    :cond_a
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v11

    add-int/2addr v5, v4

    invoke-virtual {v1, v5}, Landroid/os/Parcel;->setDataPosition(I)V

    goto :goto_4

    :pswitch_15
    invoke-static {v1, v4}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v10

    goto :goto_4

    :pswitch_16
    invoke-static {v1, v4}, LP3/S4;->l(Landroid/os/Parcel;I)I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5

    if-nez v4, :cond_b

    move-object v9, v3

    goto :goto_4

    :cond_b
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v9

    add-int/2addr v5, v4

    invoke-virtual {v1, v5}, Landroid/os/Parcel;->setDataPosition(I)V

    goto :goto_4

    :pswitch_17
    invoke-static {v1, v4}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v8

    goto :goto_4

    :pswitch_18
    invoke-static {v1, v4}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v7

    goto :goto_4

    :pswitch_19
    sget-object v5, Lu3/i;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v4, v5}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Lu3/i;

    goto :goto_4

    :cond_c
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Lu3/c;

    move-object v5, v1

    invoke-direct/range {v5 .. v11}, Lu3/c;-><init>(Lu3/i;ZZ[II[I)V

    return-object v1

    :pswitch_1a
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, v3

    move v6, v4

    move-object v4, v5

    :goto_5
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v7

    if-ge v7, v2, :cond_11

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v7

    int-to-char v8, v7

    const/4 v9, 0x1

    if-eq v8, v9, :cond_10

    const/4 v9, 0x2

    if-eq v8, v9, :cond_f

    const/4 v9, 0x3

    if-eq v8, v9, :cond_e

    const/4 v9, 0x4

    if-eq v8, v9, :cond_d

    invoke-static {v1, v7}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_5

    :cond_d
    sget-object v5, Lu3/c;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v7, v5}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v5

    check-cast v5, Lu3/c;

    goto :goto_5

    :cond_e
    invoke-static {v1, v7}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v6

    goto :goto_5

    :cond_f
    sget-object v4, Lr3/c;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v7, v4}, LP3/S4;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Lr3/c;

    goto :goto_5

    :cond_10
    invoke-static {v1, v7}, LP3/S4;->a(Landroid/os/Parcel;I)Landroid/os/Bundle;

    move-result-object v3

    goto :goto_5

    :cond_11
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Lu3/y;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v3, v1, Lu3/y;->I:Landroid/os/Bundle;

    iput-object v4, v1, Lu3/y;->J:[Lr3/c;

    iput v6, v1, Lu3/y;->K:I

    iput-object v5, v1, Lu3/y;->L:Lu3/c;

    return-object v1

    :pswitch_1b
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    move v5, v3

    move v6, v5

    move v7, v6

    move v8, v7

    move v9, v8

    :goto_6
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    if-ge v3, v2, :cond_17

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    int-to-char v4, v3

    const/4 v10, 0x1

    if-eq v4, v10, :cond_16

    const/4 v10, 0x2

    if-eq v4, v10, :cond_15

    const/4 v10, 0x3

    if-eq v4, v10, :cond_14

    const/4 v10, 0x4

    if-eq v4, v10, :cond_13

    const/4 v10, 0x5

    if-eq v4, v10, :cond_12

    invoke-static {v1, v3}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_6

    :cond_12
    invoke-static {v1, v3}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v9

    goto :goto_6

    :cond_13
    invoke-static {v1, v3}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v8

    goto :goto_6

    :cond_14
    invoke-static {v1, v3}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v7

    goto :goto_6

    :cond_15
    invoke-static {v1, v3}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v6

    goto :goto_6

    :cond_16
    invoke-static {v1, v3}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v5

    goto :goto_6

    :cond_17
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Lu3/i;

    move-object v4, v1

    invoke-direct/range {v4 .. v9}, Lu3/i;-><init>(IZZII)V

    return-object v1

    :pswitch_1c
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v6, v3

    move v9, v6

    move v10, v9

    move-object v7, v4

    move-object v8, v7

    :goto_7
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    if-ge v3, v2, :cond_1e

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    int-to-char v5, v3

    const/4 v11, 0x1

    if-eq v5, v11, :cond_1d

    const/4 v11, 0x2

    if-eq v5, v11, :cond_1b

    const/4 v11, 0x3

    if-eq v5, v11, :cond_1a

    const/4 v11, 0x4

    if-eq v5, v11, :cond_19

    const/4 v11, 0x5

    if-eq v5, v11, :cond_18

    invoke-static {v1, v3}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_7

    :cond_18
    invoke-static {v1, v3}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v10

    goto :goto_7

    :cond_19
    invoke-static {v1, v3}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v9

    goto :goto_7

    :cond_1a
    sget-object v5, Lr3/a;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v3, v5}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lr3/a;

    goto :goto_7

    :cond_1b
    invoke-static {v1, v3}, LP3/S4;->l(Landroid/os/Parcel;I)I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5

    if-nez v3, :cond_1c

    move-object v7, v4

    goto :goto_7

    :cond_1c
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v7

    add-int/2addr v5, v3

    invoke-virtual {v1, v5}, Landroid/os/Parcel;->setDataPosition(I)V

    goto :goto_7

    :cond_1d
    invoke-static {v1, v3}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v6

    goto :goto_7

    :cond_1e
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Lu3/o;

    move-object v5, v1

    invoke-direct/range {v5 .. v10}, Lu3/o;-><init>(ILandroid/os/IBinder;Lr3/a;ZZ)V

    return-object v1

    :pswitch_1d
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    move-object v4, v3

    :goto_8
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v7

    if-ge v7, v2, :cond_23

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v7

    int-to-char v8, v7

    const/4 v9, 0x1

    if-eq v8, v9, :cond_22

    const/4 v9, 0x2

    if-eq v8, v9, :cond_21

    const/4 v9, 0x3

    if-eq v8, v9, :cond_20

    const/4 v9, 0x4

    if-eq v8, v9, :cond_1f

    invoke-static {v1, v7}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_8

    :cond_1f
    sget-object v4, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v7, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    goto :goto_8

    :cond_20
    invoke-static {v1, v7}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v6

    goto :goto_8

    :cond_21
    sget-object v3, Landroid/accounts/Account;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v7, v3}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Landroid/accounts/Account;

    goto :goto_8

    :cond_22
    invoke-static {v1, v7}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v5

    goto :goto_8

    :cond_23
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Lu3/n;

    invoke-direct {v1, v5, v3, v6, v4}, Lu3/n;-><init>(ILandroid/accounts/Account;ILcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V

    return-object v1

    :pswitch_1e
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    move/from16 v19, v3

    move v9, v4

    move v10, v9

    move v11, v10

    move/from16 v18, v11

    move-object/from16 v16, v5

    move-object/from16 v17, v16

    move-wide v12, v6

    move-wide v14, v12

    :goto_9
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    if-ge v3, v2, :cond_24

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    int-to-char v4, v3

    packed-switch v4, :pswitch_data_3

    invoke-static {v1, v3}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_9

    :pswitch_1f
    invoke-static {v1, v3}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v3

    move/from16 v19, v3

    goto :goto_9

    :pswitch_20
    invoke-static {v1, v3}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v3

    move/from16 v18, v3

    goto :goto_9

    :pswitch_21
    invoke-static {v1, v3}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v17, v3

    goto :goto_9

    :pswitch_22
    invoke-static {v1, v3}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v16, v3

    goto :goto_9

    :pswitch_23
    invoke-static {v1, v3}, LP3/S4;->k(Landroid/os/Parcel;I)J

    move-result-wide v3

    move-wide v14, v3

    goto :goto_9

    :pswitch_24
    invoke-static {v1, v3}, LP3/S4;->k(Landroid/os/Parcel;I)J

    move-result-wide v3

    move-wide v12, v3

    goto :goto_9

    :pswitch_25
    invoke-static {v1, v3}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v3

    move v11, v3

    goto :goto_9

    :pswitch_26
    invoke-static {v1, v3}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v3

    move v10, v3

    goto :goto_9

    :pswitch_27
    invoke-static {v1, v3}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v3

    move v9, v3

    goto :goto_9

    :cond_24
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Lu3/g;

    move-object v8, v1

    invoke-direct/range {v8 .. v19}, Lu3/g;-><init>(IIIJJLjava/lang/String;Ljava/lang/String;II)V

    return-object v1

    :pswitch_28
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_a
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5

    if-ge v5, v2, :cond_27

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    int-to-char v6, v5

    const/4 v7, 0x1

    if-eq v6, v7, :cond_26

    const/4 v7, 0x2

    if-eq v6, v7, :cond_25

    invoke-static {v1, v5}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_a

    :cond_25
    sget-object v3, Lu3/g;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v5, v3}, LP3/S4;->f(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v3

    goto :goto_a

    :cond_26
    invoke-static {v1, v5}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v4

    goto :goto_a

    :cond_27
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Lu3/j;

    invoke-direct {v1, v4, v3}, Lu3/j;-><init>(ILjava/util/List;)V

    return-object v1

    :pswitch_29
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, v3

    move v6, v4

    move-object v4, v5

    :goto_b
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v7

    if-ge v7, v2, :cond_2c

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v7

    int-to-char v8, v7

    const/4 v9, 0x1

    if-eq v8, v9, :cond_2b

    const/4 v9, 0x2

    if-eq v8, v9, :cond_2a

    const/4 v9, 0x3

    if-eq v8, v9, :cond_29

    const/4 v9, 0x4

    if-eq v8, v9, :cond_28

    invoke-static {v1, v7}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_b

    :cond_28
    sget-object v5, Lr3/a;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v7, v5}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v5

    check-cast v5, Lr3/a;

    goto :goto_b

    :cond_29
    sget-object v4, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v7, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v4

    check-cast v4, Landroid/app/PendingIntent;

    goto :goto_b

    :cond_2a
    invoke-static {v1, v7}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_b

    :cond_2b
    invoke-static {v1, v7}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v6

    goto :goto_b

    :cond_2c
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Lcom/google/android/gms/common/api/Status;

    invoke-direct {v1, v6, v3, v4, v5}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lr3/a;)V

    return-object v1

    :pswitch_2a
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_c
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5

    if-ge v5, v2, :cond_2f

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    int-to-char v6, v5

    const/4 v7, 0x1

    if-eq v6, v7, :cond_2e

    const/4 v7, 0x2

    if-eq v6, v7, :cond_2d

    invoke-static {v1, v5}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_c

    :cond_2d
    invoke-static {v1, v5}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_c

    :cond_2e
    invoke-static {v1, v5}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v4

    goto :goto_c

    :cond_2f
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Lcom/google/android/gms/common/api/Scope;

    invoke-direct {v1, v4, v3}, Lcom/google/android/gms/common/api/Scope;-><init>(ILjava/lang/String;)V

    return-object v1

    :pswitch_2b
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const-wide/16 v3, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_d
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v7

    if-ge v7, v2, :cond_33

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v7

    int-to-char v8, v7

    const/4 v9, 0x1

    if-eq v8, v9, :cond_32

    const/4 v9, 0x2

    if-eq v8, v9, :cond_31

    const/4 v9, 0x3

    if-eq v8, v9, :cond_30

    invoke-static {v1, v7}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_d

    :cond_30
    invoke-static {v1, v7}, LP3/S4;->k(Landroid/os/Parcel;I)J

    move-result-wide v3

    goto :goto_d

    :cond_31
    invoke-static {v1, v7}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v5

    goto :goto_d

    :cond_32
    invoke-static {v1, v7}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v6

    goto :goto_d

    :cond_33
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Lr3/c;

    invoke-direct {v1, v5, v3, v4, v6}, Lr3/c;-><init>(IJLjava/lang/String;)V

    return-object v1

    :pswitch_2c
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    move-object v4, v3

    :goto_e
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v7

    if-ge v7, v2, :cond_38

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v7

    int-to-char v8, v7

    const/4 v9, 0x1

    if-eq v8, v9, :cond_37

    const/4 v9, 0x2

    if-eq v8, v9, :cond_36

    const/4 v9, 0x3

    if-eq v8, v9, :cond_35

    const/4 v9, 0x4

    if-eq v8, v9, :cond_34

    invoke-static {v1, v7}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_e

    :cond_34
    invoke-static {v1, v7}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_e

    :cond_35
    sget-object v3, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v7, v3}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Landroid/app/PendingIntent;

    goto :goto_e

    :cond_36
    invoke-static {v1, v7}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v6

    goto :goto_e

    :cond_37
    invoke-static {v1, v7}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v5

    goto :goto_e

    :cond_38
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Lr3/a;

    invoke-direct {v1, v5, v6, v3, v4}, Lr3/a;-><init>(IILandroid/app/PendingIntent;Ljava/lang/String;)V

    return-object v1

    :pswitch_2d
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    move-object v4, v3

    :goto_f
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5

    if-ge v5, v2, :cond_3b

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    int-to-char v6, v5

    const/4 v7, 0x2

    if-eq v6, v7, :cond_3a

    const/4 v7, 0x5

    if-eq v6, v7, :cond_39

    invoke-static {v1, v5}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_f

    :cond_39
    sget-object v4, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v5, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    goto :goto_f

    :cond_3a
    invoke-static {v1, v5}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_f

    :cond_3b
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Lcom/google/android/gms/auth/api/signin/internal/SignInConfiguration;

    invoke-direct {v1, v3, v4}, Lcom/google/android/gms/auth/api/signin/internal/SignInConfiguration;-><init>(Ljava/lang/String;Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;)V

    return-object v1

    :pswitch_2e
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v5, v4

    :goto_10
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v6

    if-ge v6, v2, :cond_3f

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    int-to-char v7, v6

    const/4 v8, 0x1

    if-eq v7, v8, :cond_3e

    const/4 v8, 0x2

    if-eq v7, v8, :cond_3d

    const/4 v8, 0x3

    if-eq v7, v8, :cond_3c

    invoke-static {v1, v6}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_10

    :cond_3c
    invoke-static {v1, v6}, LP3/S4;->a(Landroid/os/Parcel;I)Landroid/os/Bundle;

    move-result-object v3

    goto :goto_10

    :cond_3d
    invoke-static {v1, v6}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v5

    goto :goto_10

    :cond_3e
    invoke-static {v1, v6}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v4

    goto :goto_10

    :cond_3f
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Lq3/a;

    invoke-direct {v1, v4, v5, v3}, Lq3/a;-><init>(IILandroid/os/Bundle;)V

    return-object v1

    :pswitch_2f
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    move-object v4, v3

    :goto_11
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5

    if-ge v5, v2, :cond_42

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    int-to-char v6, v5

    const/4 v7, 0x1

    if-eq v6, v7, :cond_41

    const/4 v7, 0x2

    if-eq v6, v7, :cond_40

    invoke-static {v1, v5}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_11

    :cond_40
    invoke-static {v1, v5}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_11

    :cond_41
    invoke-static {v1, v5}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_11

    :cond_42
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Lo3/k;

    invoke-direct {v1, v3, v4}, Lo3/k;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :pswitch_30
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

    :goto_12
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    if-ge v3, v2, :cond_43

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    int-to-char v4, v3

    packed-switch v4, :pswitch_data_4

    invoke-static {v1, v3}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_12

    :pswitch_31
    sget-object v4, LI3/u;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v13, v3

    check-cast v13, LI3/u;

    goto :goto_12

    :pswitch_32
    invoke-static {v1, v3}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v12

    goto :goto_12

    :pswitch_33
    invoke-static {v1, v3}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v11

    goto :goto_12

    :pswitch_34
    invoke-static {v1, v3}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v10

    goto :goto_12

    :pswitch_35
    sget-object v4, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v3, v4}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Landroid/net/Uri;

    goto :goto_12

    :pswitch_36
    invoke-static {v1, v3}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v8

    goto :goto_12

    :pswitch_37
    invoke-static {v1, v3}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v7

    goto :goto_12

    :pswitch_38
    invoke-static {v1, v3}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v6

    goto :goto_12

    :pswitch_39
    invoke-static {v1, v3}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v5

    goto :goto_12

    :cond_43
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Lo3/j;

    move-object v4, v1

    invoke-direct/range {v4 .. v13}, Lo3/j;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LI3/u;)V

    return-object v1

    :pswitch_3a
    invoke-static/range {p1 .. p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v2

    const/4 v3, 0x0

    :goto_13
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v2, :cond_45

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x1

    if-eq v5, v6, :cond_44

    invoke-static {v1, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_13

    :cond_44
    sget-object v3, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v4, v3}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Landroid/app/PendingIntent;

    goto :goto_13

    :cond_45
    invoke-static {v1, v2}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance v1, Lo3/i;

    invoke-direct {v1, v3}, Lo3/i;-><init>(Landroid/app/PendingIntent;)V

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3a
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_13
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_4
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x1
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x1
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
    .end packed-switch
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lo3/m;->a:I

    packed-switch v0, :pswitch_data_0

    new-array p1, p1, [Ly3/c;

    return-object p1

    :pswitch_0
    new-array p1, p1, [Ly3/b;

    return-object p1

    :pswitch_1
    new-array p1, p1, [Ly3/a;

    return-object p1

    :pswitch_2
    new-array p1, p1, [Lx2/l;

    return-object p1

    :pswitch_3
    new-array p1, p1, [Lu3/d;

    return-object p1

    :pswitch_4
    new-array p1, p1, [Lu3/c;

    return-object p1

    :pswitch_5
    new-array p1, p1, [Lu3/y;

    return-object p1

    :pswitch_6
    new-array p1, p1, [Lu3/i;

    return-object p1

    :pswitch_7
    new-array p1, p1, [Lu3/o;

    return-object p1

    :pswitch_8
    new-array p1, p1, [Lu3/n;

    return-object p1

    :pswitch_9
    new-array p1, p1, [Lu3/g;

    return-object p1

    :pswitch_a
    new-array p1, p1, [Lu3/j;

    return-object p1

    :pswitch_b
    new-array p1, p1, [Lcom/google/android/gms/common/api/Status;

    return-object p1

    :pswitch_c
    new-array p1, p1, [Lcom/google/android/gms/common/api/Scope;

    return-object p1

    :pswitch_d
    new-array p1, p1, [Lr3/c;

    return-object p1

    :pswitch_e
    new-array p1, p1, [Lr3/a;

    return-object p1

    :pswitch_f
    new-array p1, p1, [Lcom/google/android/gms/auth/api/signin/internal/SignInConfiguration;

    return-object p1

    :pswitch_10
    new-array p1, p1, [Lq3/a;

    return-object p1

    :pswitch_11
    new-array p1, p1, [Lo3/k;

    return-object p1

    :pswitch_12
    new-array p1, p1, [Lo3/j;

    return-object p1

    :pswitch_13
    new-array p1, p1, [Lo3/i;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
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
