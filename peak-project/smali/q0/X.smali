.class public final Lq0/X;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Lq0/Z;


# direct methods
.method public constructor <init>(Lq0/Z;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lq0/X;->N:Lq0/Z;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 1

    new-instance p2, Lq0/X;

    iget-object v0, p0, Lq0/X;->N:Lq0/Z;

    invoke-direct {p2, v0, p1}, Lq0/X;-><init>(Lq0/Z;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 45

    move-object/from16 v0, p0

    const/4 v1, 0x2

    const/4 v2, 0x1

    sget-object v3, LC4/a;->I:LC4/a;

    iget v4, v0, Lq0/X;->M:I

    sget-object v5, Lx4/n;->a:Lx4/n;

    iget-object v7, v0, Lq0/X;->N:Lq0/Z;

    if-eqz v4, :cond_2

    if-eq v4, v2, :cond_1

    if-ne v4, v1, :cond_0

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v1, p1

    goto/16 :goto_12

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v8, p1

    goto :goto_1

    :cond_2
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v4, v7, Lq0/Z;->g:Lh1/i0;

    if-eqz v4, :cond_27

    iput v2, v0, Lq0/X;->M:I

    check-cast v4, Lh1/g;

    iget-object v4, v4, Lh1/g;->a:Lh1/h;

    iget-object v4, v4, Lh1/h;->a:Landroid/content/ClipboardManager;

    invoke-virtual {v4}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v4

    if-eqz v4, :cond_3

    new-instance v8, Lh1/h0;

    invoke-direct {v8, v4}, Lh1/h0;-><init>(Landroid/content/ClipData;)V

    goto :goto_0

    :cond_3
    const/4 v8, 0x0

    :goto_0
    if-ne v8, v3, :cond_4

    return-object v3

    :cond_4
    :goto_1
    check-cast v8, Lh1/h0;

    if-eqz v8, :cond_27

    iput v1, v0, Lq0/X;->M:I

    iget-object v4, v8, Lh1/h0;->a:Landroid/content/ClipData;

    const/4 v8, 0x0

    invoke-virtual {v4, v8}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v4

    if-eqz v4, :cond_24

    invoke-virtual {v4}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_24

    instance-of v9, v4, Landroid/text/Spanned;

    if-nez v9, :cond_5

    new-instance v1, Lr1/g;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Lr1/g;-><init>(Ljava/lang/String;)V

    goto/16 :goto_11

    :cond_5
    move-object v9, v4

    check-cast v9, Landroid/text/Spanned;

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v10

    const-class v11, Landroid/text/Annotation;

    invoke-interface {v9, v8, v10, v11}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [Landroid/text/Annotation;

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    const-string v12, "<this>"

    invoke-static {v10, v12}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v12, v10

    sub-int/2addr v12, v2

    if-ltz v12, :cond_22

    move v13, v8

    :goto_2
    aget-object v14, v10, v13

    invoke-virtual {v14}, Landroid/text/Annotation;->getKey()Ljava/lang/String;

    move-result-object v15

    const-string v6, "androidx.compose.text.SpanStyle"

    invoke-static {v15, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    move/from16 v17, v8

    move-object/from16 p1, v9

    goto/16 :goto_f

    :cond_6
    invoke-interface {v9, v14}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v6

    invoke-interface {v9, v14}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v15

    new-instance v8, LC/f;

    invoke-virtual {v14}, Landroid/text/Annotation;->getValue()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v8, v14}, LC/f;-><init>(Ljava/lang/String;)V

    sget-wide v16, LO0/u;->g:J

    sget-wide v18, LD1/o;->c:J

    move-wide/from16 v21, v16

    move-wide/from16 v35, v21

    move-wide/from16 v23, v18

    move-wide/from16 v30, v23

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v29, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    :goto_3
    iget-object v14, v8, LC/f;->J:Ljava/lang/Object;

    check-cast v14, Landroid/os/Parcel;

    invoke-virtual {v14}, Landroid/os/Parcel;->dataAvail()I

    move-result v1

    if-le v1, v2, :cond_7

    invoke-virtual {v14}, Landroid/os/Parcel;->readByte()B

    move-result v1

    const/16 v0, 0x8

    if-ne v1, v2, :cond_8

    invoke-virtual {v14}, Landroid/os/Parcel;->dataAvail()I

    move-result v1

    if-lt v1, v0, :cond_7

    invoke-virtual {v8}, LC/f;->m()J

    move-result-wide v21

    move-object/from16 v0, p0

    :goto_4
    const/4 v1, 0x2

    goto :goto_3

    :cond_7
    move-object/from16 p1, v9

    const/16 v17, 0x0

    goto/16 :goto_e

    :cond_8
    const/4 v0, 0x5

    const/4 v2, 0x2

    if-ne v1, v2, :cond_a

    invoke-virtual {v14}, Landroid/os/Parcel;->dataAvail()I

    move-result v1

    if-lt v1, v0, :cond_7

    invoke-virtual {v8}, LC/f;->o()J

    move-result-wide v23

    :cond_9
    :goto_5
    move-object/from16 v0, p0

    :goto_6
    const/4 v1, 0x2

    const/4 v2, 0x1

    goto :goto_3

    :cond_a
    const/4 v2, 0x3

    const/4 v0, 0x4

    if-ne v1, v2, :cond_b

    invoke-virtual {v14}, Landroid/os/Parcel;->dataAvail()I

    move-result v1

    if-lt v1, v0, :cond_7

    new-instance v0, Lv1/y;

    invoke-virtual {v14}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-direct {v0, v1}, Lv1/y;-><init>(I)V

    move-object/from16 v25, v0

    :goto_7
    const/4 v1, 0x2

    const/4 v2, 0x1

    move-object/from16 v0, p0

    goto :goto_3

    :cond_b
    if-ne v1, v0, :cond_e

    invoke-virtual {v14}, Landroid/os/Parcel;->dataAvail()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_7

    invoke-virtual {v14}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-nez v0, :cond_d

    :cond_c
    const/4 v0, 0x0

    goto :goto_8

    :cond_d
    if-ne v0, v1, :cond_c

    move v0, v1

    :goto_8
    new-instance v2, Lv1/u;

    invoke-direct {v2, v0}, Lv1/u;-><init>(I)V

    move-object/from16 v0, p0

    move-object/from16 v26, v2

    move v2, v1

    goto :goto_4

    :cond_e
    const/4 v0, 0x5

    const/4 v2, 0x1

    if-ne v1, v0, :cond_13

    invoke-virtual {v14}, Landroid/os/Parcel;->dataAvail()I

    move-result v0

    if-lt v0, v2, :cond_7

    invoke-virtual {v14}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-nez v0, :cond_10

    :cond_f
    const/4 v0, 0x0

    goto :goto_9

    :cond_10
    if-ne v0, v2, :cond_11

    const v0, 0xffff

    goto :goto_9

    :cond_11
    const/4 v1, 0x3

    if-ne v0, v1, :cond_12

    const/4 v0, 0x2

    goto :goto_9

    :cond_12
    const/4 v1, 0x2

    if-ne v0, v1, :cond_f

    const/4 v0, 0x1

    :goto_9
    new-instance v1, Lv1/v;

    invoke-direct {v1, v0}, Lv1/v;-><init>(I)V

    move-object/from16 v0, p0

    move-object/from16 v27, v1

    goto :goto_6

    :cond_13
    const/4 v0, 0x6

    if-ne v1, v0, :cond_14

    invoke-virtual {v14}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v29

    goto :goto_5

    :cond_14
    const/4 v0, 0x7

    if-ne v1, v0, :cond_15

    invoke-virtual {v14}, Landroid/os/Parcel;->dataAvail()I

    move-result v0

    const/4 v1, 0x5

    if-lt v0, v1, :cond_7

    invoke-virtual {v8}, LC/f;->o()J

    move-result-wide v30

    goto :goto_5

    :cond_15
    const/16 v0, 0x8

    if-ne v1, v0, :cond_16

    invoke-virtual {v14}, Landroid/os/Parcel;->dataAvail()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_7

    invoke-virtual {v14}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    new-instance v1, LC1/a;

    invoke-direct {v1, v0}, LC1/a;-><init>(F)V

    move-object/from16 v0, p0

    move-object/from16 v32, v1

    goto/16 :goto_6

    :cond_16
    const/16 v0, 0x9

    if-ne v1, v0, :cond_17

    invoke-virtual {v14}, Landroid/os/Parcel;->dataAvail()I

    move-result v0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_7

    new-instance v0, LC1/p;

    invoke-virtual {v14}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    invoke-virtual {v14}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    invoke-direct {v0, v1, v2}, LC1/p;-><init>(FF)V

    move-object/from16 v33, v0

    goto/16 :goto_7

    :cond_17
    const/16 v0, 0xa

    if-ne v1, v0, :cond_18

    invoke-virtual {v14}, Landroid/os/Parcel;->dataAvail()I

    move-result v0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_7

    invoke-virtual {v8}, LC/f;->m()J

    move-result-wide v35

    goto/16 :goto_5

    :cond_18
    const/16 v0, 0xb

    if-ne v1, v0, :cond_21

    invoke-virtual {v14}, Landroid/os/Parcel;->dataAvail()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_1f

    invoke-virtual {v14}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/4 v2, 0x2

    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_19

    const/4 v1, 0x1

    :goto_a
    const/4 v14, 0x1

    goto :goto_b

    :cond_19
    const/4 v1, 0x0

    goto :goto_a

    :goto_b
    and-int/2addr v0, v14

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    goto :goto_c

    :cond_1a
    const/4 v0, 0x0

    :goto_c
    sget-object v14, LC1/l;->d:LC1/l;

    sget-object v2, LC1/l;->c:LC1/l;

    if-eqz v1, :cond_1c

    if-eqz v0, :cond_1c

    filled-new-array {v14, v2}, [LC1/l;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const/16 v17, 0x0

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v2

    move/from16 v14, v17

    :goto_d
    if-ge v14, v2, :cond_1b

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 p1, v0

    move-object/from16 v0, v19

    check-cast v0, LC1/l;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget v0, v0, LC1/l;->a:I

    or-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v0, 0x1

    add-int/2addr v14, v0

    move-object/from16 v0, p1

    goto :goto_d

    :cond_1b
    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v0

    new-instance v1, LC1/l;

    invoke-direct {v1, v0}, LC1/l;-><init>(I)V

    move-object/from16 v37, v1

    goto/16 :goto_5

    :cond_1c
    const/16 v17, 0x0

    if-eqz v1, :cond_1d

    move-object/from16 v37, v14

    goto/16 :goto_5

    :cond_1d
    if-eqz v0, :cond_1e

    move-object/from16 v37, v2

    goto/16 :goto_5

    :cond_1e
    sget-object v0, LC1/l;->b:LC1/l;

    move-object/from16 v37, v0

    goto/16 :goto_5

    :cond_1f
    const/16 v17, 0x0

    :cond_20
    move-object/from16 p1, v9

    goto :goto_e

    :cond_21
    const/16 v17, 0x0

    const/16 v0, 0xc

    if-ne v1, v0, :cond_9

    invoke-virtual {v14}, Landroid/os/Parcel;->dataAvail()I

    move-result v0

    const/16 v1, 0x14

    if-lt v0, v1, :cond_20

    new-instance v38, LO0/O;

    invoke-virtual {v8}, LC/f;->m()J

    move-result-wide v40

    invoke-virtual {v14}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    invoke-virtual {v14}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    move-object v2, v8

    move-object/from16 p1, v9

    int-to-long v8, v0

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    const/16 v19, 0x20

    shl-long v8, v8, v19

    const-wide v19, 0xffffffffL

    and-long v0, v0, v19

    or-long v42, v8, v0

    invoke-virtual {v14}, Landroid/os/Parcel;->readFloat()F

    move-result v44

    move-object/from16 v39, v38

    invoke-direct/range {v39 .. v44}, LO0/O;-><init>(JJF)V

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move-object v8, v2

    goto/16 :goto_6

    :goto_e
    new-instance v0, Lr1/E;

    move-object/from16 v20, v0

    const/16 v34, 0x0

    const v39, 0xc000

    const/16 v28, 0x0

    invoke-direct/range {v20 .. v39}, Lr1/E;-><init>(JJLv1/y;Lv1/u;Lv1/v;Lv1/n;Ljava/lang/String;JLC1/a;LC1/p;Ly1/b;JLC1/l;LO0/O;I)V

    new-instance v1, Lr1/e;

    invoke-direct {v1, v6, v15, v0}, Lr1/e;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v11, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_f
    if-eq v13, v12, :cond_22

    const/4 v0, 0x1

    add-int/2addr v13, v0

    move-object/from16 v9, p1

    move v2, v0

    move/from16 v8, v17

    const/4 v1, 0x2

    move-object/from16 v0, p0

    goto/16 :goto_2

    :cond_22
    new-instance v1, Lr1/g;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lr1/h;->a:Lr1/g;

    invoke-virtual {v11}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_23

    const/4 v6, 0x0

    goto :goto_10

    :cond_23
    move-object v6, v11

    :goto_10
    invoke-direct {v1, v6, v0}, Lr1/g;-><init>(Ljava/util/List;Ljava/lang/String;)V

    goto :goto_11

    :cond_24
    const/4 v1, 0x0

    :goto_11
    if-ne v1, v3, :cond_25

    return-object v3

    :cond_25
    :goto_12
    check-cast v1, Lr1/g;

    if-nez v1, :cond_26

    goto :goto_13

    :cond_26
    invoke-virtual {v7}, Lq0/Z;->n()Lw1/u;

    move-result-object v0

    invoke-virtual {v7}, Lq0/Z;->n()Lw1/u;

    move-result-object v2

    iget-object v2, v2, Lw1/u;->a:Lr1/g;

    iget-object v2, v2, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v0, v2}, LP3/b5;->c(Lw1/u;I)Lr1/g;

    move-result-object v0

    new-instance v2, Lr1/d;

    invoke-direct {v2, v0}, Lr1/d;-><init>(Lr1/g;)V

    invoke-virtual {v2, v1}, Lr1/d;->a(Lr1/g;)V

    invoke-virtual {v2}, Lr1/d;->b()Lr1/g;

    move-result-object v0

    invoke-virtual {v7}, Lq0/Z;->n()Lw1/u;

    move-result-object v2

    invoke-virtual {v7}, Lq0/Z;->n()Lw1/u;

    move-result-object v3

    iget-object v3, v3, Lw1/u;->a:Lr1/g;

    iget-object v3, v3, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v2, v3}, LP3/b5;->b(Lw1/u;I)Lr1/g;

    move-result-object v2

    new-instance v3, Lr1/d;

    invoke-direct {v3, v0}, Lr1/d;-><init>(Lr1/g;)V

    invoke-virtual {v3, v2}, Lr1/d;->a(Lr1/g;)V

    invoke-virtual {v3}, Lr1/d;->b()Lr1/g;

    move-result-object v0

    invoke-virtual {v7}, Lq0/Z;->n()Lw1/u;

    move-result-object v2

    iget-wide v2, v2, Lw1/u;->b:J

    invoke-static {v2, v3}, Lr1/M;->f(J)I

    move-result v2

    iget-object v1, v1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, v2

    invoke-static {v1, v1}, Lr1/D;->b(II)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lq0/Z;->e(Lr1/g;J)Lw1/u;

    move-result-object v0

    iget-object v1, v7, Lq0/Z;->c:LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lr1/M;

    iget-wide v2, v0, Lw1/u;->b:J

    invoke-direct {v1, v2, v3}, Lr1/M;-><init>(J)V

    iput-object v1, v7, Lq0/Z;->v:Lr1/M;

    sget-object v0, Lf0/G;->I:Lf0/G;

    invoke-virtual {v7, v0}, Lq0/Z;->q(Lf0/G;)V

    iget-object v0, v7, Lq0/Z;->a:Lf0/w0;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lf0/w0;->f:Z

    :cond_27
    :goto_13
    return-object v5
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lq0/X;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lq0/X;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lq0/X;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
