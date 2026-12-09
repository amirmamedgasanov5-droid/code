.class public final LI3/X;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LI3/X;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 12

    iget v0, p0, LI3/X;->a:I

    packed-switch v0, :pswitch_data_0

    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, v2

    :goto_0
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v0, :cond_3

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x1

    if-eq v5, v6, :cond_2

    const/4 v6, 0x2

    if-eq v5, v6, :cond_1

    const/4 v6, 0x3

    if-eq v5, v6, :cond_0

    invoke-static {p1, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_0

    :cond_0
    invoke-static {p1, v4}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v1

    goto :goto_0

    :cond_1
    invoke-static {p1, v4}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_2
    sget-object v2, Lo3/k;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v4, v2}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lo3/k;

    goto :goto_0

    :cond_3
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, Lo3/h;

    invoke-direct {p1, v2, v3, v1}, Lo3/h;-><init>(Lo3/k;Ljava/lang/String;I)V

    return-object p1

    :pswitch_0
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    :goto_1
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2

    if-ge v2, v0, :cond_5

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v3, v2

    const/4 v4, 0x1

    if-eq v3, v4, :cond_4

    invoke-static {p1, v2}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_1

    :cond_4
    invoke-static {p1, v2}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v1

    goto :goto_1

    :cond_5
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, Lo3/d;

    invoke-direct {p1, v1}, Lo3/d;-><init>(Z)V

    return-object p1

    :pswitch_1
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v2

    move-object v2, v1

    :goto_2
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v0, :cond_9

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x1

    if-eq v5, v6, :cond_8

    const/4 v6, 0x2

    if-eq v5, v6, :cond_7

    const/4 v6, 0x3

    if-eq v5, v6, :cond_6

    invoke-static {p1, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_2

    :cond_6
    invoke-static {p1, v4}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_7
    invoke-static {p1, v4}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v1

    goto :goto_2

    :cond_8
    invoke-static {p1, v4}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v3

    goto :goto_2

    :cond_9
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, Lo3/c;

    invoke-direct {p1, v3, v1, v2}, Lo3/c;-><init>(Z[BLjava/lang/String;)V

    return-object p1

    :pswitch_2
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    if-ge v3, v0, :cond_c

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    int-to-char v4, v3

    const/4 v5, 0x1

    if-eq v4, v5, :cond_b

    const/4 v5, 0x2

    if-eq v4, v5, :cond_a

    invoke-static {p1, v3}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_3

    :cond_a
    invoke-static {p1, v3}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_b
    invoke-static {p1, v3}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v2

    goto :goto_3

    :cond_c
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, Lo3/b;

    invoke-direct {p1, v1, v2}, Lo3/b;-><init>(Ljava/lang/String;Z)V

    return-object p1

    :pswitch_3
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v4, v1

    move v7, v4

    move v10, v7

    move-object v5, v2

    move-object v6, v5

    move-object v8, v6

    move-object v9, v8

    :goto_4
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    if-ge v1, v0, :cond_e

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    int-to-char v3, v1

    packed-switch v3, :pswitch_data_1

    invoke-static {p1, v1}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_4

    :pswitch_4
    invoke-static {p1, v1}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v10

    goto :goto_4

    :pswitch_5
    invoke-static {p1, v1}, LP3/S4;->l(Landroid/os/Parcel;I)I

    move-result v1

    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    if-nez v1, :cond_d

    move-object v9, v2

    goto :goto_4

    :cond_d
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v9

    add-int/2addr v3, v1

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->setDataPosition(I)V

    goto :goto_4

    :pswitch_6
    invoke-static {p1, v1}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v8

    goto :goto_4

    :pswitch_7
    invoke-static {p1, v1}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v7

    goto :goto_4

    :pswitch_8
    invoke-static {p1, v1}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v6

    goto :goto_4

    :pswitch_9
    invoke-static {p1, v1}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v5

    goto :goto_4

    :pswitch_a
    invoke-static {p1, v1}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v4

    goto :goto_4

    :cond_e
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, Lo3/a;

    move-object v3, p1

    invoke-direct/range {v3 .. v10}, Lo3/a;-><init>(ZLjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/util/ArrayList;Z)V

    return-object p1

    :pswitch_b
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v8, v1

    move v9, v8

    move-object v4, v2

    move-object v5, v4

    move-object v6, v5

    move-object v7, v6

    :goto_5
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    if-ge v1, v0, :cond_f

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    int-to-char v2, v1

    packed-switch v2, :pswitch_data_2

    invoke-static {p1, v1}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_5

    :pswitch_c
    invoke-static {p1, v1}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v9

    goto :goto_5

    :pswitch_d
    invoke-static {p1, v1}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v8

    goto :goto_5

    :pswitch_e
    invoke-static {p1, v1}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :pswitch_f
    invoke-static {p1, v1}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v6

    goto :goto_5

    :pswitch_10
    invoke-static {p1, v1}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v5

    goto :goto_5

    :pswitch_11
    invoke-static {p1, v1}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_5

    :cond_f
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, Lo3/g;

    move-object v3, p1

    invoke-direct/range {v3 .. v9}, Lo3/g;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V

    return-object p1

    :pswitch_12
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    :goto_6
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2

    if-ge v2, v0, :cond_11

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v3, v2

    const/4 v4, 0x1

    if-eq v3, v4, :cond_10

    invoke-static {p1, v2}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_6

    :cond_10
    sget-object v1, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v2, v1}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/app/PendingIntent;

    goto :goto_6

    :cond_11
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, Lo3/f;

    invoke-direct {p1, v1}, Lo3/f;-><init>(Landroid/app/PendingIntent;)V

    return-object p1

    :pswitch_13
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v7, v1

    move v8, v7

    move v11, v8

    move-object v4, v2

    move-object v5, v4

    move-object v6, v5

    move-object v9, v6

    move-object v10, v9

    :goto_7
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    if-ge v1, v0, :cond_12

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    int-to-char v2, v1

    packed-switch v2, :pswitch_data_3

    invoke-static {p1, v1}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_7

    :pswitch_14
    invoke-static {p1, v1}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v11

    goto :goto_7

    :pswitch_15
    sget-object v2, Lo3/b;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v1, v2}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lo3/b;

    goto :goto_7

    :pswitch_16
    sget-object v2, Lo3/c;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v1, v2}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lo3/c;

    goto :goto_7

    :pswitch_17
    invoke-static {p1, v1}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v8

    goto :goto_7

    :pswitch_18
    invoke-static {p1, v1}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v7

    goto :goto_7

    :pswitch_19
    invoke-static {p1, v1}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v6

    goto :goto_7

    :pswitch_1a
    sget-object v2, Lo3/a;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v1, v2}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lo3/a;

    goto :goto_7

    :pswitch_1b
    sget-object v2, Lo3/d;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v1, v2}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lo3/d;

    goto :goto_7

    :cond_12
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, Lo3/e;

    move-object v3, p1

    invoke-direct/range {v3 .. v11}, Lo3/e;-><init>(Lo3/d;Lo3/a;Ljava/lang/String;ZILo3/c;Lo3/b;Z)V

    return-object p1

    :pswitch_1c
    new-instance v0, Ln2/E;

    invoke-direct {v0, p1}, Ln2/E;-><init>(Landroid/os/Parcel;)V

    return-object v0

    :pswitch_1d
    new-instance v0, Ln2/A;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    iput-object v1, v0, Ln2/A;->M:Ljava/lang/String;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Ln2/A;->N:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Ln2/A;->O:Ljava/util/ArrayList;

    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, v0, Ln2/A;->I:Ljava/util/ArrayList;

    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, v0, Ln2/A;->J:Ljava/util/ArrayList;

    sget-object v1, Ln2/b;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ln2/b;

    iput-object v1, v0, Ln2/A;->K:[Ln2/b;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Ln2/A;->L:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ln2/A;->M:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, v0, Ln2/A;->N:Ljava/util/ArrayList;

    sget-object v1, Ln2/c;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, v0, Ln2/A;->O:Ljava/util/ArrayList;

    sget-object v1, Ln2/w;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, v0, Ln2/A;->P:Ljava/util/ArrayList;

    return-object v0

    :pswitch_1e
    new-instance v0, Ln2/w;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ln2/w;->I:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, v0, Ln2/w;->J:I

    return-object v0

    :pswitch_1f
    new-instance v0, Ln2/c;

    invoke-direct {v0, p1}, Ln2/c;-><init>(Landroid/os/Parcel;)V

    return-object v0

    :pswitch_20
    new-instance v0, Ln2/b;

    invoke-direct {v0, p1}, Ln2/b;-><init>(Landroid/os/Parcel;)V

    return-object v0

    :pswitch_21
    const-string v0, "inParcel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Le/g;

    const-class v1, Landroid/content/IntentSender;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v1, Landroid/content/IntentSender;

    const-class v2, Landroid/content/Intent;

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-direct {v0, v1, v2, v3, p1}, Le/g;-><init>(Landroid/content/IntentSender;Landroid/content/Intent;II)V

    return-object v0

    :pswitch_22
    const-string v0, "parcel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Le/a;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-nez v2, :cond_13

    const/4 p1, 0x0

    goto :goto_8

    :cond_13
    sget-object v2, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Intent;

    :goto_8
    invoke-direct {v0, p1, v1}, Le/a;-><init>(Landroid/content/Intent;I)V

    return-object v0

    :pswitch_23
    new-instance v0, LZ1/g;

    invoke-direct {v0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, v0, LZ1/g;->I:I

    return-object v0

    :pswitch_24
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v2

    move-object v2, v1

    :goto_9
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v0, :cond_17

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x1

    if-eq v5, v6, :cond_16

    const/4 v6, 0x2

    if-eq v5, v6, :cond_15

    const/4 v6, 0x3

    if-eq v5, v6, :cond_14

    invoke-static {p1, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_9

    :cond_14
    sget-object v2, Lu3/o;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v4, v2}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lu3/o;

    goto :goto_9

    :cond_15
    sget-object v1, Lr3/a;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v4, v1}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lr3/a;

    goto :goto_9

    :cond_16
    invoke-static {p1, v4}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v3

    goto :goto_9

    :cond_17
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, LS3/f;

    invoke-direct {p1, v3, v1, v2}, LS3/f;-><init>(ILr3/a;Lu3/o;)V

    return-object p1

    :pswitch_25
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    move-object v2, v1

    move-object v3, v2

    :goto_a
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v0, :cond_1b

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x1

    if-eq v5, v6, :cond_19

    const/4 v6, 0x2

    if-eq v5, v6, :cond_18

    invoke-static {p1, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_a

    :cond_18
    invoke-static {p1, v4}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_a

    :cond_19
    invoke-static {p1, v4}, LP3/S4;->l(Landroid/os/Parcel;I)I

    move-result v2

    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-nez v2, :cond_1a

    move-object v2, v1

    goto :goto_a

    :cond_1a
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v5

    add-int/2addr v4, v2

    invoke-virtual {p1, v4}, Landroid/os/Parcel;->setDataPosition(I)V

    move-object v2, v5

    goto :goto_a

    :cond_1b
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, LS3/e;

    invoke-direct {p1, v3, v2}, LS3/e;-><init>(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-object p1

    :pswitch_26
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v2

    :goto_b
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v0, :cond_1f

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x1

    if-eq v5, v6, :cond_1e

    const/4 v6, 0x2

    if-eq v5, v6, :cond_1d

    const/4 v6, 0x3

    if-eq v5, v6, :cond_1c

    invoke-static {p1, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_b

    :cond_1c
    sget-object v1, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v4, v1}, LP3/S4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/content/Intent;

    goto :goto_b

    :cond_1d
    invoke-static {p1, v4}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v3

    goto :goto_b

    :cond_1e
    invoke-static {p1, v4}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v2

    goto :goto_b

    :cond_1f
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, LS3/b;

    invoke-direct {p1, v2, v3, v1}, LS3/b;-><init>(IILandroid/content/Intent;)V

    return-object p1

    :pswitch_27
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    :goto_c
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2

    if-ge v2, v0, :cond_21

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v3, v2

    const/4 v4, 0x2

    if-eq v3, v4, :cond_20

    invoke-static {p1, v2}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_c

    :cond_20
    invoke-static {p1, v2}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v1

    goto :goto_c

    :cond_21
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, LI3/s;

    invoke-direct {p1, v1}, LI3/s;-><init>(Ljava/lang/String;)V

    return-object p1

    :pswitch_28
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    :try_start_0
    invoke-static {p1}, LI3/r;->a(I)LI3/r;

    move-result-object p1
    :try_end_0
    .catch LI3/q; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :pswitch_29
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    :goto_d
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    if-ge v1, v0, :cond_23

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    int-to-char v2, v1

    const/4 v3, 0x1

    if-eq v2, v3, :cond_22

    invoke-static {p1, v1}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_d

    :cond_22
    invoke-static {p1, v1}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    goto :goto_d

    :cond_23
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, LI3/a0;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    return-object p1

    :pswitch_2a
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    :goto_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2

    if-ge v2, v0, :cond_25

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v3, v2

    const/4 v4, 0x1

    if-eq v3, v4, :cond_24

    invoke-static {p1, v2}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_e

    :cond_24
    sget-object v1, LI3/Y;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v2, v1}, LP3/S4;->f(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_e

    :cond_25
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, LI3/Z;

    invoke-direct {p1, v1}, LI3/Z;-><init>(Ljava/util/ArrayList;)V

    return-object p1

    :pswitch_2b
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    move-object v7, v1

    move-object v8, v7

    move-object v9, v8

    move-wide v5, v2

    :goto_f
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    if-ge v1, v0, :cond_2a

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    int-to-char v2, v1

    const/4 v3, 0x1

    if-eq v2, v3, :cond_29

    const/4 v3, 0x2

    if-eq v2, v3, :cond_28

    const/4 v3, 0x3

    if-eq v2, v3, :cond_27

    const/4 v3, 0x4

    if-eq v2, v3, :cond_26

    invoke-static {p1, v1}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_f

    :cond_26
    invoke-static {p1, v1}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v1

    move-object v9, v1

    goto :goto_f

    :cond_27
    invoke-static {p1, v1}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v1

    move-object v8, v1

    goto :goto_f

    :cond_28
    invoke-static {p1, v1}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v1

    move-object v7, v1

    goto :goto_f

    :cond_29
    invoke-static {p1, v1}, LP3/S4;->k(Landroid/os/Parcel;I)J

    move-result-wide v1

    move-wide v5, v1

    goto :goto_f

    :cond_2a
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, LI3/Y;

    move-object v4, p1

    invoke-direct/range {v4 .. v9}, LI3/Y;-><init>(J[B[B[B)V

    return-object p1

    :pswitch_2c
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    :try_start_1
    invoke-static {p1}, LI3/o;->a(I)LI3/o;

    move-result-object p1
    :try_end_1
    .catch LI3/n; {:try_start_1 .. :try_end_1} :catch_1

    return-object p1

    :catch_1
    move-exception p1

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :pswitch_2d
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    move-object v2, v1

    move-object v3, v2

    move-object v4, v3

    move-object v5, v4

    :goto_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v6

    if-ge v6, v0, :cond_31

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    int-to-char v7, v6

    const/4 v8, 0x2

    if-eq v7, v8, :cond_30

    const/4 v8, 0x3

    const/4 v9, 0x4

    if-eq v7, v8, :cond_2d

    if-eq v7, v9, :cond_2c

    const/4 v8, 0x5

    if-eq v7, v8, :cond_2b

    invoke-static {p1, v6}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_10

    :cond_2b
    invoke-static {p1, v6}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v5

    goto :goto_10

    :cond_2c
    invoke-static {p1, v6}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_10

    :cond_2d
    invoke-static {p1, v6}, LP3/S4;->l(Landroid/os/Parcel;I)I

    move-result v3

    if-nez v3, :cond_2e

    move-object v3, v1

    goto :goto_10

    :cond_2e
    invoke-static {p1, v3, v9}, LP3/S4;->o(Landroid/os/Parcel;II)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-eqz v3, :cond_2f

    const/4 v3, 0x1

    goto :goto_11

    :cond_2f
    const/4 v3, 0x0

    :goto_11
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    goto :goto_10

    :cond_30
    invoke-static {p1, v6}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v2

    goto :goto_10

    :cond_31
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, LI3/m;

    invoke-direct {p1, v2, v3, v4, v5}, LI3/m;-><init>(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :pswitch_2e
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, v2

    move v2, v1

    :goto_12
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v0, :cond_35

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x2

    if-eq v5, v6, :cond_34

    const/4 v6, 0x3

    if-eq v5, v6, :cond_33

    const/4 v6, 0x4

    if-eq v5, v6, :cond_32

    invoke-static {p1, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_12

    :cond_32
    invoke-static {p1, v4}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v2

    goto :goto_12

    :cond_33
    invoke-static {p1, v4}, LP3/S4;->d(Landroid/os/Parcel;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_12

    :cond_34
    invoke-static {p1, v4}, LP3/S4;->j(Landroid/os/Parcel;I)I

    move-result v1

    goto :goto_12

    :cond_35
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, LI3/k;

    invoke-direct {p1, v1, v2, v3}, LI3/k;-><init>(IILjava/lang/String;)V

    return-object p1

    :pswitch_2f
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    move-object v2, v1

    move-object v3, v2

    move-object v4, v3

    move-object v5, v4

    :goto_13
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v6

    if-ge v6, v0, :cond_3b

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    int-to-char v7, v6

    const/4 v8, 0x2

    if-eq v7, v8, :cond_3a

    const/4 v8, 0x3

    if-eq v7, v8, :cond_39

    const/4 v8, 0x4

    if-eq v7, v8, :cond_38

    const/4 v8, 0x5

    if-eq v7, v8, :cond_36

    invoke-static {p1, v6}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_13

    :cond_36
    invoke-static {p1, v6}, LP3/S4;->l(Landroid/os/Parcel;I)I

    move-result v5

    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v6

    if-nez v5, :cond_37

    move-object v5, v1

    goto :goto_13

    :cond_37
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v7

    add-int/2addr v6, v5

    invoke-virtual {p1, v6}, Landroid/os/Parcel;->setDataPosition(I)V

    move-object v5, v7

    goto :goto_13

    :cond_38
    invoke-static {p1, v6}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v4

    goto :goto_13

    :cond_39
    invoke-static {p1, v6}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v3

    goto :goto_13

    :cond_3a
    invoke-static {p1, v6}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v2

    goto :goto_13

    :cond_3b
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, LI3/j;

    invoke-direct {p1, v2, v3, v4, v5}, LI3/j;-><init>([B[B[B[Ljava/lang/String;)V

    return-object p1

    :pswitch_30
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    move-object v3, v1

    move-object v4, v3

    move-object v5, v4

    move-object v6, v5

    move-object v7, v6

    :goto_14
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    if-ge v1, v0, :cond_41

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    int-to-char v2, v1

    const/4 v8, 0x2

    if-eq v2, v8, :cond_40

    const/4 v8, 0x3

    if-eq v2, v8, :cond_3f

    const/4 v8, 0x4

    if-eq v2, v8, :cond_3e

    const/4 v8, 0x5

    if-eq v2, v8, :cond_3d

    const/4 v8, 0x6

    if-eq v2, v8, :cond_3c

    invoke-static {p1, v1}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_14

    :cond_3c
    invoke-static {p1, v1}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v7

    goto :goto_14

    :cond_3d
    invoke-static {p1, v1}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v6

    goto :goto_14

    :cond_3e
    invoke-static {p1, v1}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v5

    goto :goto_14

    :cond_3f
    invoke-static {p1, v1}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v4

    goto :goto_14

    :cond_40
    invoke-static {p1, v1}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v3

    goto :goto_14

    :cond_41
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, LI3/i;

    move-object v2, p1

    invoke-direct/range {v2 .. v7}, LI3/i;-><init>([B[B[B[B[B)V

    return-object p1

    :pswitch_31
    invoke-static {p1}, LP3/S4;->n(Landroid/os/Parcel;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, v1

    :goto_15
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4

    if-ge v4, v0, :cond_44

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    int-to-char v5, v4

    const/4 v6, 0x1

    if-eq v5, v6, :cond_43

    const/4 v6, 0x2

    if-eq v5, v6, :cond_42

    invoke-static {p1, v4}, LP3/S4;->m(Landroid/os/Parcel;I)V

    goto :goto_15

    :cond_42
    invoke-static {p1, v4}, LP3/S4;->b(Landroid/os/Parcel;I)[B

    move-result-object v3

    goto :goto_15

    :cond_43
    invoke-static {p1, v4}, LP3/S4;->h(Landroid/os/Parcel;I)Z

    move-result v2

    goto :goto_15

    :cond_44
    invoke-static {p1, v0}, LP3/S4;->g(Landroid/os/Parcel;I)V

    new-instance p1, LI3/W;

    if-nez v3, :cond_45

    goto :goto_16

    :cond_45
    array-length v0, v3

    invoke-static {v3, v0}, LM3/Z;->j([BI)LM3/Z;

    move-result-object v1

    :goto_16
    invoke-direct {p1, v2, v1}, LI3/W;-><init>(ZLM3/Z;)V

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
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
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_13
        :pswitch_12
        :pswitch_b
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x1
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
    .end packed-switch
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .locals 1

    iget v0, p0, LI3/X;->a:I

    packed-switch v0, :pswitch_data_0

    new-array p1, p1, [Lo3/h;

    return-object p1

    :pswitch_0
    new-array p1, p1, [Lo3/d;

    return-object p1

    :pswitch_1
    new-array p1, p1, [Lo3/c;

    return-object p1

    :pswitch_2
    new-array p1, p1, [Lo3/b;

    return-object p1

    :pswitch_3
    new-array p1, p1, [Lo3/a;

    return-object p1

    :pswitch_4
    new-array p1, p1, [Lo3/g;

    return-object p1

    :pswitch_5
    new-array p1, p1, [Lo3/f;

    return-object p1

    :pswitch_6
    new-array p1, p1, [Lo3/e;

    return-object p1

    :pswitch_7
    new-array p1, p1, [Ln2/E;

    return-object p1

    :pswitch_8
    new-array p1, p1, [Ln2/A;

    return-object p1

    :pswitch_9
    new-array p1, p1, [Ln2/w;

    return-object p1

    :pswitch_a
    new-array p1, p1, [Ln2/c;

    return-object p1

    :pswitch_b
    new-array p1, p1, [Ln2/b;

    return-object p1

    :pswitch_c
    new-array p1, p1, [Le/g;

    return-object p1

    :pswitch_d
    new-array p1, p1, [Le/a;

    return-object p1

    :pswitch_e
    new-array p1, p1, [LZ1/g;

    return-object p1

    :pswitch_f
    new-array p1, p1, [LS3/f;

    return-object p1

    :pswitch_10
    new-array p1, p1, [LS3/e;

    return-object p1

    :pswitch_11
    new-array p1, p1, [LS3/b;

    return-object p1

    :pswitch_12
    new-array p1, p1, [LI3/s;

    return-object p1

    :pswitch_13
    new-array p1, p1, [LI3/r;

    return-object p1

    :pswitch_14
    new-array p1, p1, [LI3/a0;

    return-object p1

    :pswitch_15
    new-array p1, p1, [LI3/Z;

    return-object p1

    :pswitch_16
    new-array p1, p1, [LI3/Y;

    return-object p1

    :pswitch_17
    new-array p1, p1, [LI3/o;

    return-object p1

    :pswitch_18
    new-array p1, p1, [LI3/m;

    return-object p1

    :pswitch_19
    new-array p1, p1, [LI3/k;

    return-object p1

    :pswitch_1a
    new-array p1, p1, [LI3/j;

    return-object p1

    :pswitch_1b
    new-array p1, p1, [LI3/i;

    return-object p1

    :pswitch_1c
    new-array p1, p1, [LI3/W;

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
