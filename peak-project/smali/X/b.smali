.class public abstract LX/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:[Ljava/lang/StackTraceElement;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/StackTraceElement;

    sput-object v0, LX/b;->a:[Ljava/lang/StackTraceElement;

    return-void
.end method

.method public static final a(Lr1/g;)Lh1/h0;
    .locals 17

    move-object/from16 v0, p0

    new-instance v1, Lh1/h0;

    sget-object v2, Ly4/s;->I:Ly4/s;

    iget-object v3, v0, Lr1/g;->K:Ljava/util/ArrayList;

    if-nez v3, :cond_0

    move-object v4, v2

    goto :goto_0

    :cond_0
    move-object v4, v3

    :goto_0
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    if-eqz v4, :cond_1

    goto/16 :goto_5

    :cond_1
    new-instance v4, Landroid/text/SpannableString;

    invoke-direct {v4, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    new-instance v0, Lh4/c;

    const/16 v5, 0xf

    const/4 v6, 0x0

    invoke-direct {v0, v5, v6}, Lh4/c;-><init>(IZ)V

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v5

    iput-object v5, v0, Lh4/c;->J:Ljava/lang/Object;

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    move-object v2, v3

    :goto_1
    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v3

    const/4 v5, 0x0

    move v6, v5

    :goto_2
    if-ge v6, v3, :cond_15

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lr1/e;

    iget-object v8, v7, Lr1/e;->a:Ljava/lang/Object;

    check-cast v8, Lr1/E;

    iget-object v9, v0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v9, Landroid/os/Parcel;

    invoke-virtual {v9}, Landroid/os/Parcel;->recycle()V

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v9

    iput-object v9, v0, Lh4/c;->J:Ljava/lang/Object;

    iget-object v9, v8, Lr1/E;->a:LC1/o;

    invoke-interface {v9}, LC1/o;->a()J

    move-result-wide v9

    sget-wide v11, LO0/u;->g:J

    invoke-static {v9, v10, v11, v12}, LO0/u;->c(JJ)Z

    move-result v9

    const/4 v10, 0x1

    if-nez v9, :cond_3

    invoke-virtual {v0, v10}, Lh4/c;->f(B)V

    iget-object v9, v8, Lr1/E;->a:LC1/o;

    invoke-interface {v9}, LC1/o;->a()J

    move-result-wide v13

    iget-object v9, v0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v9, Landroid/os/Parcel;

    invoke-virtual {v9, v13, v14}, Landroid/os/Parcel;->writeLong(J)V

    :cond_3
    sget-wide v13, LD1/o;->c:J

    move-wide v15, v11

    iget-wide v10, v8, Lr1/E;->b:J

    invoke-static {v10, v11, v13, v14}, LD1/o;->a(JJ)Z

    move-result v9

    const/4 v12, 0x2

    if-nez v9, :cond_4

    invoke-virtual {v0, v12}, Lh4/c;->f(B)V

    invoke-virtual {v0, v10, v11}, Lh4/c;->l(J)V

    :cond_4
    const/4 v9, 0x3

    iget-object v10, v8, Lr1/E;->c:Lv1/y;

    if-eqz v10, :cond_5

    invoke-virtual {v0, v9}, Lh4/c;->f(B)V

    iget-object v11, v0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v11, Landroid/os/Parcel;

    iget v10, v10, Lv1/y;->I:I

    invoke-virtual {v11, v10}, Landroid/os/Parcel;->writeInt(I)V

    :cond_5
    iget-object v10, v8, Lr1/E;->d:Lv1/u;

    if-eqz v10, :cond_8

    const/4 v11, 0x4

    invoke-virtual {v0, v11}, Lh4/c;->f(B)V

    iget v10, v10, Lv1/u;->a:I

    invoke-static {v10, v5}, Lv1/u;->a(II)Z

    move-result v11

    if-eqz v11, :cond_7

    :cond_6
    move v11, v5

    goto :goto_3

    :cond_7
    const/4 v11, 0x1

    invoke-static {v10, v11}, Lv1/u;->a(II)Z

    move-result v10

    if-eqz v10, :cond_6

    const/4 v11, 0x1

    :goto_3
    invoke-virtual {v0, v11}, Lh4/c;->f(B)V

    :cond_8
    iget-object v10, v8, Lr1/E;->e:Lv1/v;

    if-eqz v10, :cond_d

    const/4 v11, 0x5

    invoke-virtual {v0, v11}, Lh4/c;->f(B)V

    iget v10, v10, Lv1/v;->a:I

    invoke-static {v10, v5}, Lv1/v;->a(II)Z

    move-result v11

    if-eqz v11, :cond_a

    :cond_9
    move v10, v5

    goto :goto_4

    :cond_a
    const v11, 0xffff

    invoke-static {v10, v11}, Lv1/v;->a(II)Z

    move-result v11

    if-eqz v11, :cond_b

    const/4 v10, 0x1

    goto :goto_4

    :cond_b
    const/4 v11, 0x1

    invoke-static {v10, v11}, Lv1/v;->a(II)Z

    move-result v11

    if-eqz v11, :cond_c

    move v10, v12

    goto :goto_4

    :cond_c
    invoke-static {v10, v12}, Lv1/v;->a(II)Z

    move-result v10

    if-eqz v10, :cond_9

    move v10, v9

    :goto_4
    invoke-virtual {v0, v10}, Lh4/c;->f(B)V

    :cond_d
    iget-object v9, v8, Lr1/E;->g:Ljava/lang/String;

    if-eqz v9, :cond_e

    const/4 v10, 0x6

    invoke-virtual {v0, v10}, Lh4/c;->f(B)V

    iget-object v10, v0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v10, Landroid/os/Parcel;

    invoke-virtual {v10, v9}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    :cond_e
    iget-wide v9, v8, Lr1/E;->h:J

    invoke-static {v9, v10, v13, v14}, LD1/o;->a(JJ)Z

    move-result v11

    if-nez v11, :cond_f

    const/4 v11, 0x7

    invoke-virtual {v0, v11}, Lh4/c;->f(B)V

    invoke-virtual {v0, v9, v10}, Lh4/c;->l(J)V

    :cond_f
    iget-object v9, v8, Lr1/E;->i:LC1/a;

    if-eqz v9, :cond_10

    const/16 v10, 0x8

    invoke-virtual {v0, v10}, Lh4/c;->f(B)V

    iget v9, v9, LC1/a;->a:F

    invoke-virtual {v0, v9}, Lh4/c;->j(F)V

    :cond_10
    iget-object v9, v8, Lr1/E;->j:LC1/p;

    if-eqz v9, :cond_11

    const/16 v10, 0x9

    invoke-virtual {v0, v10}, Lh4/c;->f(B)V

    iget v10, v9, LC1/p;->a:F

    invoke-virtual {v0, v10}, Lh4/c;->j(F)V

    iget v9, v9, LC1/p;->b:F

    invoke-virtual {v0, v9}, Lh4/c;->j(F)V

    :cond_11
    iget-wide v9, v8, Lr1/E;->l:J

    move-wide v11, v15

    invoke-static {v9, v10, v11, v12}, LO0/u;->c(JJ)Z

    move-result v11

    if-nez v11, :cond_12

    const/16 v11, 0xa

    invoke-virtual {v0, v11}, Lh4/c;->f(B)V

    iget-object v11, v0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v11, Landroid/os/Parcel;

    invoke-virtual {v11, v9, v10}, Landroid/os/Parcel;->writeLong(J)V

    :cond_12
    iget-object v9, v8, Lr1/E;->m:LC1/l;

    if-eqz v9, :cond_13

    const/16 v10, 0xb

    invoke-virtual {v0, v10}, Lh4/c;->f(B)V

    iget-object v10, v0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v10, Landroid/os/Parcel;

    iget v9, v9, LC1/l;->a:I

    invoke-virtual {v10, v9}, Landroid/os/Parcel;->writeInt(I)V

    :cond_13
    iget-object v8, v8, Lr1/E;->n:LO0/O;

    if-eqz v8, :cond_14

    const/16 v9, 0xc

    invoke-virtual {v0, v9}, Lh4/c;->f(B)V

    iget-object v9, v0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v9, Landroid/os/Parcel;

    iget-wide v10, v8, LO0/O;->a:J

    invoke-virtual {v9, v10, v11}, Landroid/os/Parcel;->writeLong(J)V

    iget-wide v9, v8, LO0/O;->b:J

    const/16 v11, 0x20

    shr-long v11, v9, v11

    long-to-int v11, v11

    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    invoke-virtual {v0, v11}, Lh4/c;->j(F)V

    const-wide v11, 0xffffffffL

    and-long/2addr v9, v11

    long-to-int v9, v9

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    invoke-virtual {v0, v9}, Lh4/c;->j(F)V

    iget v8, v8, LO0/O;->c:F

    invoke-virtual {v0, v8}, Lh4/c;->j(F)V

    :cond_14
    new-instance v8, Landroid/text/Annotation;

    iget-object v9, v0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v9, Landroid/os/Parcel;

    invoke-virtual {v9}, Landroid/os/Parcel;->marshall()[B

    move-result-object v9

    invoke-static {v9, v5}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v9

    const-string v10, "androidx.compose.text.SpanStyle"

    invoke-direct {v8, v10, v9}, Landroid/text/Annotation;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v9, 0x21

    iget v10, v7, Lr1/e;->b:I

    iget v7, v7, Lr1/e;->c:I

    invoke-virtual {v4, v8, v10, v7, v9}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_2

    :cond_15
    move-object v0, v4

    :goto_5
    const-string v2, "plain text"

    invoke-static {v2, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-direct {v1, v0}, Lh1/h0;-><init>(Landroid/content/ClipData;)V

    return-object v1
.end method
