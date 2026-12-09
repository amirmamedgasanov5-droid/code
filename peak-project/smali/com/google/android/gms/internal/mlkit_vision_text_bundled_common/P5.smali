.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;


# static fields
.field public static final l:[I

.field public static final m:Lsun/misc/Unsafe;


# instance fields
.field public final a:[I

.field public final b:[Ljava/lang/Object;

.field public final c:I

.field public final d:I

.field public final e:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;

.field public final f:Z

.field public final g:[I

.field public final h:I

.field public final i:I

.field public final j:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

.field public final k:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l:[I

    invoke-static {}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->j()Lsun/misc/Unsafe;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    return-void
.end method

.method public constructor <init>([I[Ljava/lang/Object;IILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;[IIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->a:[I

    iput-object p2, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->b:[Ljava/lang/Object;

    iput p3, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->c:I

    iput p4, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->d:I

    const/4 p1, 0x0

    if-eqz p10, :cond_0

    instance-of p2, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    :cond_0
    iput-boolean p1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->f:Z

    iput-object p6, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->g:[I

    iput p7, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->h:I

    iput p8, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->i:I

    iput-object p9, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->j:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    iput-object p10, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->k:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    iput-object p5, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->e:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;

    return-void
.end method

.method public static B(JLjava/lang/Object;)J
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0
.end method

.method public static G(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 5

    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Field "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " for "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " not found. Known fields are "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static r(Ljava/lang/Object;)Z
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    instance-of v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    if-eqz v0, :cond_1

    check-cast p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->g()Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static final t([BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;->K:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;

    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    move-result p3

    packed-switch p3, :pswitch_data_0

    :pswitch_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "unsupported field type."

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_1
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->A([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result p0

    iget-wide p1, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->b:J

    invoke-static {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->l(J)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->c:Ljava/lang/Object;

    goto/16 :goto_2

    :pswitch_2
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result p0

    iget p1, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    invoke-static {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->g(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->c:Ljava/lang/Object;

    goto/16 :goto_2

    :pswitch_3
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->b([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result p0

    goto/16 :goto_2

    :pswitch_4
    sget-object p3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S5;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S5;

    invoke-virtual {p3, p4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S5;->b(Ljava/lang/Class;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object p3

    invoke-static {p3, p0, p1, p2, p5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;[BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result p0

    goto/16 :goto_2

    :pswitch_5
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->v([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result p0

    goto/16 :goto_2

    :pswitch_6
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->A([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result p0

    iget-wide p1, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->b:J

    const-wide/16 p3, 0x0

    cmp-long p1, p1, p3

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->c:Ljava/lang/Object;

    goto :goto_2

    :pswitch_7
    add-int/lit8 p2, p1, 0x4

    invoke-static {p0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->k([BI)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iput-object p0, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->c:Ljava/lang/Object;

    :goto_1
    move p0, p2

    goto :goto_2

    :pswitch_8
    add-int/lit8 p2, p1, 0x8

    invoke-static {p0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->E([BI)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    iput-object p0, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->c:Ljava/lang/Object;

    goto :goto_1

    :pswitch_9
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result p0

    iget p1, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->c:Ljava/lang/Object;

    goto :goto_2

    :pswitch_a
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->A([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result p0

    iget-wide p1, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->b:J

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->c:Ljava/lang/Object;

    goto :goto_2

    :pswitch_b
    add-int/lit8 p2, p1, 0x4

    invoke-static {p0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->k([BI)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    iput-object p0, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->c:Ljava/lang/Object;

    goto :goto_1

    :pswitch_c
    add-int/lit8 p2, p1, 0x8

    invoke-static {p0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->E([BI)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    iput-object p0, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->c:Ljava/lang/Object;

    goto :goto_1

    :goto_2
    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_9
        :pswitch_9
        :pswitch_7
        :pswitch_8
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public static v(Ljava/lang/Object;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;
    .locals 2

    check-cast p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->zbc:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->f:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->b()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->zbc:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    :cond_0
    return-object v0
.end method

.method public static w(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;
    .locals 33

    move-object/from16 v0, p0

    instance-of v1, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    if-eqz v1, :cond_37

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const v6, 0xd800

    if-lt v4, v6, :cond_0

    const/4 v4, 0x1

    :goto_0
    add-int/lit8 v7, v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v6, :cond_1

    move v4, v7

    goto :goto_0

    :cond_0
    const/4 v7, 0x1

    :cond_1
    add-int/lit8 v4, v7, 0x1

    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v6, :cond_3

    and-int/lit16 v7, v7, 0x1fff

    const/16 v9, 0xd

    :goto_1
    add-int/lit8 v10, v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v6, :cond_2

    and-int/lit16 v4, v4, 0x1fff

    shl-int/2addr v4, v9

    or-int/2addr v7, v4

    add-int/lit8 v9, v9, 0xd

    move v4, v10

    goto :goto_1

    :cond_2
    shl-int/2addr v4, v9

    or-int/2addr v7, v4

    move v4, v10

    :cond_3
    if-nez v7, :cond_4

    sget-object v7, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l:[I

    move v9, v3

    move v11, v9

    move v12, v11

    move v13, v12

    move v14, v13

    move/from16 v16, v14

    move-object v15, v7

    move/from16 v7, v16

    goto/16 :goto_a

    :cond_4
    add-int/lit8 v7, v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v6, :cond_6

    and-int/lit16 v4, v4, 0x1fff

    const/16 v9, 0xd

    :goto_2
    add-int/lit8 v10, v7, 0x1

    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v6, :cond_5

    and-int/lit16 v7, v7, 0x1fff

    shl-int/2addr v7, v9

    or-int/2addr v4, v7

    add-int/lit8 v9, v9, 0xd

    move v7, v10

    goto :goto_2

    :cond_5
    shl-int/2addr v7, v9

    or-int/2addr v4, v7

    move v7, v10

    :cond_6
    add-int/lit8 v9, v7, 0x1

    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v6, :cond_8

    and-int/lit16 v7, v7, 0x1fff

    const/16 v10, 0xd

    :goto_3
    add-int/lit8 v11, v9, 0x1

    invoke-virtual {v1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-lt v9, v6, :cond_7

    and-int/lit16 v9, v9, 0x1fff

    shl-int/2addr v9, v10

    or-int/2addr v7, v9

    add-int/lit8 v10, v10, 0xd

    move v9, v11

    goto :goto_3

    :cond_7
    shl-int/2addr v9, v10

    or-int/2addr v7, v9

    move v9, v11

    :cond_8
    add-int/lit8 v10, v9, 0x1

    invoke-virtual {v1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-lt v9, v6, :cond_a

    and-int/lit16 v9, v9, 0x1fff

    const/16 v11, 0xd

    :goto_4
    add-int/lit8 v12, v10, 0x1

    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v6, :cond_9

    and-int/lit16 v10, v10, 0x1fff

    shl-int/2addr v10, v11

    or-int/2addr v9, v10

    add-int/lit8 v11, v11, 0xd

    move v10, v12

    goto :goto_4

    :cond_9
    shl-int/2addr v10, v11

    or-int/2addr v9, v10

    move v10, v12

    :cond_a
    add-int/lit8 v11, v10, 0x1

    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v6, :cond_c

    and-int/lit16 v10, v10, 0x1fff

    const/16 v12, 0xd

    :goto_5
    add-int/lit8 v13, v11, 0x1

    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v6, :cond_b

    and-int/lit16 v11, v11, 0x1fff

    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    add-int/lit8 v12, v12, 0xd

    move v11, v13

    goto :goto_5

    :cond_b
    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    move v11, v13

    :cond_c
    add-int/lit8 v12, v11, 0x1

    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v6, :cond_e

    and-int/lit16 v11, v11, 0x1fff

    const/16 v13, 0xd

    :goto_6
    add-int/lit8 v14, v12, 0x1

    invoke-virtual {v1, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v6, :cond_d

    and-int/lit16 v12, v12, 0x1fff

    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    add-int/lit8 v13, v13, 0xd

    move v12, v14

    goto :goto_6

    :cond_d
    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    move v12, v14

    :cond_e
    add-int/lit8 v13, v12, 0x1

    invoke-virtual {v1, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v6, :cond_10

    and-int/lit16 v12, v12, 0x1fff

    const/16 v14, 0xd

    :goto_7
    add-int/lit8 v15, v13, 0x1

    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v6, :cond_f

    and-int/lit16 v13, v13, 0x1fff

    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    add-int/lit8 v14, v14, 0xd

    move v13, v15

    goto :goto_7

    :cond_f
    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    move v13, v15

    :cond_10
    add-int/lit8 v14, v13, 0x1

    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v6, :cond_12

    and-int/lit16 v13, v13, 0x1fff

    const/16 v15, 0xd

    :goto_8
    add-int/lit8 v16, v14, 0x1

    invoke-virtual {v1, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v6, :cond_11

    and-int/lit16 v14, v14, 0x1fff

    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    add-int/lit8 v15, v15, 0xd

    move/from16 v14, v16

    goto :goto_8

    :cond_11
    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    move/from16 v14, v16

    :cond_12
    add-int/lit8 v15, v14, 0x1

    invoke-virtual {v1, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v6, :cond_14

    and-int/lit16 v14, v14, 0x1fff

    const/16 v16, 0xd

    :goto_9
    add-int/lit8 v17, v15, 0x1

    invoke-virtual {v1, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    if-lt v15, v6, :cond_13

    and-int/lit16 v15, v15, 0x1fff

    shl-int v15, v15, v16

    or-int/2addr v14, v15

    add-int/lit8 v16, v16, 0xd

    move/from16 v15, v17

    goto :goto_9

    :cond_13
    shl-int v15, v15, v16

    or-int/2addr v14, v15

    move/from16 v15, v17

    :cond_14
    add-int v16, v14, v12

    add-int v13, v16, v13

    add-int v16, v4, v4

    add-int v16, v16, v7

    new-array v7, v13, [I

    move v13, v9

    move/from16 v9, v16

    move/from16 v16, v14

    move v14, v10

    move-object/from16 v32, v7

    move v7, v4

    move v4, v15

    move-object/from16 v15, v32

    :goto_a
    sget-object v10, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;->d()[Ljava/lang/Object;

    move-result-object v17

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;->a()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    add-int v18, v16, v12

    add-int v12, v11, v11

    mul-int/lit8 v11, v11, 0x3

    new-array v11, v11, [I

    new-array v12, v12, [Ljava/lang/Object;

    move/from16 v22, v16

    move/from16 v23, v18

    const/16 v20, 0x0

    const/16 v21, 0x0

    :goto_b
    if-ge v4, v2, :cond_36

    add-int/lit8 v24, v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v6, :cond_16

    and-int/lit16 v4, v4, 0x1fff

    move/from16 v8, v24

    const/16 v24, 0xd

    :goto_c
    add-int/lit8 v25, v8, 0x1

    invoke-virtual {v1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v6, :cond_15

    and-int/lit16 v8, v8, 0x1fff

    shl-int v8, v8, v24

    or-int/2addr v4, v8

    add-int/lit8 v24, v24, 0xd

    move/from16 v8, v25

    goto :goto_c

    :cond_15
    shl-int v8, v8, v24

    or-int/2addr v4, v8

    move/from16 v8, v25

    goto :goto_d

    :cond_16
    move/from16 v8, v24

    :goto_d
    add-int/lit8 v24, v8, 0x1

    invoke-virtual {v1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v6, :cond_18

    and-int/lit16 v8, v8, 0x1fff

    move/from16 v5, v24

    const/16 v24, 0xd

    :goto_e
    add-int/lit8 v26, v5, 0x1

    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v6, :cond_17

    and-int/lit16 v5, v5, 0x1fff

    shl-int v5, v5, v24

    or-int/2addr v8, v5

    add-int/lit8 v24, v24, 0xd

    move/from16 v5, v26

    goto :goto_e

    :cond_17
    shl-int v5, v5, v24

    or-int/2addr v8, v5

    move/from16 v5, v26

    goto :goto_f

    :cond_18
    move/from16 v5, v24

    :goto_f
    and-int/lit16 v6, v8, 0x400

    if-eqz v6, :cond_19

    add-int/lit8 v6, v20, 0x1

    aput v21, v15, v20

    move/from16 v20, v6

    :cond_19
    and-int/lit16 v6, v8, 0xff

    and-int/lit16 v0, v8, 0x800

    move/from16 v26, v2

    const/16 v2, 0x33

    if-lt v6, v2, :cond_23

    add-int/lit8 v2, v5, 0x1

    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    move/from16 v27, v2

    const v2, 0xd800

    if-lt v5, v2, :cond_1b

    and-int/lit16 v5, v5, 0x1fff

    const/16 v30, 0xd

    move/from16 v32, v27

    move/from16 v27, v5

    move/from16 v5, v32

    :goto_10
    add-int/lit8 v31, v5, 0x1

    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v2, :cond_1a

    and-int/lit16 v2, v5, 0x1fff

    shl-int v2, v2, v30

    or-int v27, v27, v2

    add-int/lit8 v30, v30, 0xd

    move/from16 v5, v31

    const v2, 0xd800

    goto :goto_10

    :cond_1a
    shl-int v2, v5, v30

    or-int v5, v27, v2

    move/from16 v2, v31

    goto :goto_11

    :cond_1b
    move/from16 v2, v27

    :goto_11
    move/from16 v27, v2

    add-int/lit8 v2, v6, -0x33

    move/from16 v30, v14

    const/16 v14, 0x9

    if-eq v2, v14, :cond_1c

    const/16 v14, 0x11

    if-ne v2, v14, :cond_1d

    :cond_1c
    const/4 v14, 0x1

    goto :goto_14

    :cond_1d
    const/16 v14, 0xc

    if-ne v2, v14, :cond_20

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;->b()I

    move-result v2

    const/4 v14, 0x1

    if-eq v2, v14, :cond_1f

    if-eqz v0, :cond_1e

    goto :goto_12

    :cond_1e
    const/4 v0, 0x0

    goto :goto_15

    :cond_1f
    :goto_12
    add-int/lit8 v2, v9, 0x1

    div-int/lit8 v25, v21, 0x3

    add-int v25, v25, v25

    add-int/lit8 v25, v25, 0x1

    aget-object v9, v17, v9

    aput-object v9, v12, v25

    :goto_13
    move v9, v2

    goto :goto_15

    :goto_14
    add-int/lit8 v2, v9, 0x1

    div-int/lit8 v25, v21, 0x3

    add-int v25, v25, v25

    add-int/lit8 v28, v25, 0x1

    aget-object v9, v17, v9

    aput-object v9, v12, v28

    goto :goto_13

    :cond_20
    :goto_15
    add-int/2addr v5, v5

    aget-object v2, v17, v5

    instance-of v14, v2, Ljava/lang/reflect/Field;

    if-eqz v14, :cond_21

    check-cast v2, Ljava/lang/reflect/Field;

    :goto_16
    move/from16 v31, v13

    goto :goto_17

    :cond_21
    check-cast v2, Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->G(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    aput-object v2, v17, v5

    goto :goto_16

    :goto_17
    invoke-virtual {v10, v2}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v13

    long-to-int v2, v13

    add-int/lit8 v5, v5, 0x1

    aget-object v13, v17, v5

    instance-of v14, v13, Ljava/lang/reflect/Field;

    if-eqz v14, :cond_22

    check-cast v13, Ljava/lang/reflect/Field;

    goto :goto_18

    :cond_22
    check-cast v13, Ljava/lang/String;

    invoke-static {v3, v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->G(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v13

    aput-object v13, v17, v5

    :goto_18
    invoke-virtual {v10, v13}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v13

    long-to-int v5, v13

    move/from16 v29, v0

    move-object/from16 v25, v1

    move/from16 v28, v4

    move v14, v5

    move/from16 v4, v27

    const v0, 0xd800

    const/4 v5, 0x0

    goto/16 :goto_24

    :cond_23
    move/from16 v31, v13

    move/from16 v30, v14

    add-int/lit8 v2, v9, 0x1

    aget-object v13, v17, v9

    check-cast v13, Ljava/lang/String;

    invoke-static {v3, v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->G(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v13

    const/16 v14, 0x9

    if-eq v6, v14, :cond_24

    const/16 v14, 0x11

    if-ne v6, v14, :cond_25

    :cond_24
    move/from16 v28, v4

    const/4 v4, 0x1

    goto/16 :goto_1e

    :cond_25
    const/16 v14, 0x1b

    if-eq v6, v14, :cond_2d

    const/16 v14, 0x31

    if-ne v6, v14, :cond_26

    add-int/lit8 v9, v9, 0x2

    move/from16 v28, v4

    const/4 v4, 0x1

    goto :goto_1d

    :cond_26
    const/16 v14, 0xc

    if-eq v6, v14, :cond_2a

    const/16 v14, 0x1e

    if-eq v6, v14, :cond_2a

    const/16 v14, 0x2c

    if-ne v6, v14, :cond_27

    goto :goto_1a

    :cond_27
    const/16 v14, 0x32

    if-ne v6, v14, :cond_28

    add-int/lit8 v14, v9, 0x2

    add-int/lit8 v28, v22, 0x1

    aput v21, v15, v22

    div-int/lit8 v22, v21, 0x3

    aget-object v2, v17, v2

    add-int v22, v22, v22

    aput-object v2, v12, v22

    if-eqz v0, :cond_29

    add-int/lit8 v22, v22, 0x1

    add-int/lit8 v2, v9, 0x3

    aget-object v9, v17, v14

    aput-object v9, v12, v22

    move/from16 v22, v28

    :cond_28
    :goto_19
    move/from16 v28, v4

    const/4 v4, 0x1

    goto :goto_1f

    :cond_29
    move v2, v14

    move/from16 v22, v28

    const/4 v0, 0x0

    goto :goto_19

    :cond_2a
    :goto_1a
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;->b()I

    move-result v14

    move/from16 v28, v4

    const/4 v4, 0x1

    if-eq v14, v4, :cond_2c

    if-eqz v0, :cond_2b

    goto :goto_1b

    :cond_2b
    const/4 v0, 0x0

    goto :goto_1f

    :cond_2c
    :goto_1b
    add-int/lit8 v9, v9, 0x2

    div-int/lit8 v14, v21, 0x3

    add-int/2addr v14, v14

    add-int/2addr v14, v4

    aget-object v2, v17, v2

    aput-object v2, v12, v14

    :goto_1c
    move v2, v9

    goto :goto_1f

    :cond_2d
    move/from16 v28, v4

    const/4 v4, 0x1

    add-int/lit8 v9, v9, 0x2

    :goto_1d
    div-int/lit8 v14, v21, 0x3

    add-int/2addr v14, v14

    add-int/2addr v14, v4

    aget-object v2, v17, v2

    aput-object v2, v12, v14

    goto :goto_1c

    :goto_1e
    div-int/lit8 v9, v21, 0x3

    add-int/2addr v9, v9

    add-int/2addr v9, v4

    invoke-virtual {v13}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v14

    aput-object v14, v12, v9

    :goto_1f
    invoke-virtual {v10, v13}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v13

    long-to-int v9, v13

    and-int/lit16 v13, v8, 0x1000

    const v14, 0xfffff

    if-eqz v13, :cond_31

    const/16 v13, 0x11

    if-gt v6, v13, :cond_31

    add-int/lit8 v13, v5, 0x1

    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const v14, 0xd800

    if-lt v5, v14, :cond_2f

    and-int/lit16 v5, v5, 0x1fff

    const/16 v24, 0xd

    :goto_20
    add-int/lit8 v25, v13, 0x1

    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v14, :cond_2e

    and-int/lit16 v13, v13, 0x1fff

    shl-int v13, v13, v24

    or-int/2addr v5, v13

    add-int/lit8 v24, v24, 0xd

    move/from16 v13, v25

    goto :goto_20

    :cond_2e
    shl-int v13, v13, v24

    or-int/2addr v5, v13

    move/from16 v13, v25

    :cond_2f
    add-int v24, v7, v7

    div-int/lit8 v25, v5, 0x20

    add-int v25, v25, v24

    aget-object v4, v17, v25

    instance-of v14, v4, Ljava/lang/reflect/Field;

    if-eqz v14, :cond_30

    check-cast v4, Ljava/lang/reflect/Field;

    :goto_21
    move/from16 v29, v0

    move-object/from16 v25, v1

    goto :goto_22

    :cond_30
    check-cast v4, Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->G(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    aput-object v4, v17, v25

    goto :goto_21

    :goto_22
    invoke-virtual {v10, v4}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v0

    long-to-int v0, v0

    rem-int/lit8 v5, v5, 0x20

    move v14, v0

    const v0, 0xd800

    goto :goto_23

    :cond_31
    move/from16 v29, v0

    move-object/from16 v25, v1

    const v0, 0xd800

    move v13, v5

    const/4 v5, 0x0

    :goto_23
    const/16 v1, 0x12

    if-lt v6, v1, :cond_32

    const/16 v1, 0x31

    if-gt v6, v1, :cond_32

    add-int/lit8 v1, v23, 0x1

    aput v9, v15, v23

    move/from16 v23, v1

    :cond_32
    move v4, v13

    move/from16 v32, v9

    move v9, v2

    move/from16 v2, v32

    :goto_24
    add-int/lit8 v1, v21, 0x1

    aput v28, v11, v21

    add-int/lit8 v13, v21, 0x2

    and-int/lit16 v0, v8, 0x200

    if-eqz v0, :cond_33

    const/high16 v0, 0x20000000

    goto :goto_25

    :cond_33
    const/4 v0, 0x0

    :goto_25
    and-int/lit16 v8, v8, 0x100

    if-eqz v8, :cond_34

    const/high16 v8, 0x10000000

    goto :goto_26

    :cond_34
    const/4 v8, 0x0

    :goto_26
    if-eqz v29, :cond_35

    const/high16 v27, -0x80000000

    goto :goto_27

    :cond_35
    const/16 v27, 0x0

    :goto_27
    shl-int/lit8 v6, v6, 0x14

    or-int/2addr v0, v8

    or-int v0, v0, v27

    or-int/2addr v0, v6

    or-int/2addr v0, v2

    aput v0, v11, v1

    add-int/lit8 v21, v21, 0x3

    shl-int/lit8 v0, v5, 0x14

    or-int/2addr v0, v14

    aput v0, v11, v13

    move-object/from16 v0, p0

    move-object/from16 v1, v25

    move/from16 v2, v26

    move/from16 v14, v30

    move/from16 v13, v31

    const v6, 0xd800

    goto/16 :goto_b

    :cond_36
    move/from16 v31, v13

    move/from16 v30, v14

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;->a()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;

    move-result-object v14

    move-object v9, v0

    move-object v10, v11

    move-object v11, v12

    move/from16 v12, v31

    move/from16 v13, v30

    move/from16 v17, v18

    move-object/from16 v18, p1

    move-object/from16 v19, p2

    invoke-direct/range {v9 .. v19}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;-><init>([I[Ljava/lang/Object;IILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;[IIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;)V

    return-object v0

    :cond_37
    invoke-static/range {p0 .. p0}, LA/f;->x(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;)V

    const/4 v0, 0x0

    throw v0
.end method

.method public static x(JLjava/lang/Object;)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public static z(I)I
    .locals 0

    ushr-int/lit8 p0, p0, 0x14

    and-int/lit16 p0, p0, 0xff

    return p0
.end method


# virtual methods
.method public final A(I)I
    .locals 1

    add-int/lit8 p1, p1, 0x1

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->a:[I

    aget p1, v0, p1

    return p1
.end method

.method public final C(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/y5;
    .locals 1

    div-int/lit8 p1, p1, 0x3

    add-int/2addr p1, p1

    add-int/lit8 p1, p1, 0x1

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->b:[Ljava/lang/Object;

    aget-object p1, v0, p1

    check-cast p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/y5;

    return-object p1
.end method

.method public final D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;
    .locals 3

    div-int/lit8 p1, p1, 0x3

    add-int/2addr p1, p1

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->b:[Ljava/lang/Object;

    aget-object v1, v0, p1

    check-cast v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v1, p1, 0x1

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S5;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S5;

    aget-object v1, v0, v1

    check-cast v1, Ljava/lang/Class;

    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S5;->b(Ljava/lang/Class;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v1

    aput-object v1, v0, p1

    return-object v1
.end method

.method public final E(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v0

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->A(I)I

    move-result v1

    const v2, 0xfffff

    and-int/2addr v1, v2

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-interface {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->i()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    int-to-long v1, v1

    sget-object p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    invoke-virtual {p1, p2, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->r(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    return-object p1

    :cond_1
    invoke-interface {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->i()Ljava/lang/Object;

    move-result-object p2

    if-eqz p1, :cond_2

    invoke-interface {v0, p2, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->b(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2
    return-object p2
.end method

.method public final F(IILjava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-interface {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->i()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    sget-object p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->A(I)I

    move-result p2

    const v1, 0xfffff

    and-int/2addr p2, v1

    int-to-long v1, p2

    invoke-virtual {p1, p3, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->r(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    return-object p1

    :cond_1
    invoke-interface {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->i()Ljava/lang/Object;

    move-result-object p2

    if-eqz p1, :cond_2

    invoke-interface {v0, p2, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->b(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2
    return-object p2
.end method

.method public final a(Ljava/lang/Object;[BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)V
    .locals 7

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->u(Ljava/lang/Object;[BIIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    return-void
.end method

.method public final b(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 8

    invoke-static {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->r(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->a:[I

    array-length v2, v1

    if-ge v0, v2, :cond_4

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->A(I)I

    move-result v2

    const v3, 0xfffff

    and-int v4, v2, v3

    invoke-static {v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->z(I)I

    move-result v2

    aget v5, v1, v0

    int-to-long v6, v4

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    invoke-virtual {p0, p1, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->k(Ljava/lang/Object;ILjava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_1
    invoke-virtual {p0, v5, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v6, v7, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->p(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v2, v0, 0x2

    aget v1, v1, v2

    and-int/2addr v1, v3

    int-to-long v1, v1

    invoke-static {p1, v1, v2, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->n(Ljava/lang/Object;JI)V

    goto/16 :goto_2

    :pswitch_2
    invoke-virtual {p0, p1, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->k(Ljava/lang/Object;ILjava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_3
    invoke-virtual {p0, v5, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v6, v7, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->p(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v2, v0, 0x2

    aget v1, v1, v2

    and-int/2addr v1, v3

    int-to-long v1, v1

    invoke-static {p1, v1, v2, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->n(Ljava/lang/Object;JI)V

    goto/16 :goto_2

    :pswitch_4
    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-static {v6, v7, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;->c(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;

    move-result-object v1

    invoke-static {p1, v6, v7, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->p(Ljava/lang/Object;JLjava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_5
    invoke-static {v6, v7, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    invoke-static {v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-lez v3, :cond_1

    if-lez v4, :cond_1

    move-object v5, v1

    check-cast v5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a5;

    iget-boolean v5, v5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a5;->I:Z

    if-nez v5, :cond_0

    add-int/2addr v4, v3

    invoke-interface {v1, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;->f(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    move-result-object v1

    :cond_0
    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_1
    if-gtz v3, :cond_2

    goto :goto_1

    :cond_2
    move-object v2, v1

    :goto_1
    invoke-static {p1, v6, v7, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->p(Ljava/lang/Object;JLjava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_6
    invoke-virtual {p0, p1, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->j(Ljava/lang/Object;ILjava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_7
    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v1

    invoke-static {p1, v6, v7, v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->o(Ljava/lang/Object;JJ)V

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_8
    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v1

    invoke-static {p1, v6, v7, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->n(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_9
    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v1

    invoke-static {p1, v6, v7, v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->o(Ljava/lang/Object;JJ)V

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_a
    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v1

    invoke-static {p1, v6, v7, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->n(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_b
    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v1

    invoke-static {p1, v6, v7, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->n(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_c
    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v1

    invoke-static {p1, v6, v7, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->n(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_d
    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v6, v7, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->p(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_e
    invoke-virtual {p0, p1, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->j(Ljava/lang/Object;ILjava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_f
    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v6, v7, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->p(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_10
    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;

    invoke-virtual {v1, v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;->g(JLjava/lang/Object;)Z

    move-result v1

    invoke-static {p1, v6, v7, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->k(Ljava/lang/Object;JZ)V

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_11
    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v1

    invoke-static {p1, v6, v7, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->n(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    goto :goto_2

    :pswitch_12
    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v1

    invoke-static {p1, v6, v7, v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->o(Ljava/lang/Object;JJ)V

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    goto :goto_2

    :pswitch_13
    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v1

    invoke-static {p1, v6, v7, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->n(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    goto :goto_2

    :pswitch_14
    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v1

    invoke-static {p1, v6, v7, v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->o(Ljava/lang/Object;JJ)V

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    goto :goto_2

    :pswitch_15
    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v1

    invoke-static {p1, v6, v7, v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->o(Ljava/lang/Object;JJ)V

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    goto :goto_2

    :pswitch_16
    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;

    invoke-virtual {v1, v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;->b(JLjava/lang/Object;)F

    move-result v1

    invoke-static {p1, v6, v7, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->m(Ljava/lang/Object;JF)V

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    goto :goto_2

    :pswitch_17
    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;

    invoke-virtual {v1, v6, v7, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;->a(JLjava/lang/Object;)D

    move-result-wide v1

    invoke-static {p1, v6, v7, v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->l(Ljava/lang/Object;JD)V

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    :cond_3
    :goto_2
    add-int/lit8 v0, v0, 0x3

    goto/16 :goto_0

    :cond_4
    invoke-static {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->t(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->f:Z

    if-eqz v0, :cond_5

    invoke-static {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->s(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_5
    return-void

    :cond_6
    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "Mutating immutable message: "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :pswitch_data_0
    .packed-switch 0x0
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
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final c(Ljava/lang/Object;)V
    .locals 6

    invoke-static {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->r(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    instance-of v0, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    move-object v0, p1

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->e()V

    iput v1, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;->zba:I

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->c()V

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->a:[I

    array-length v2, v0

    if-ge v1, v2, :cond_5

    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->A(I)I

    move-result v2

    const v3, 0xfffff

    and-int/2addr v3, v2

    invoke-static {v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->z(I)I

    move-result v2

    int-to-long v3, v3

    const/16 v5, 0x9

    if-eq v2, v5, :cond_3

    const/16 v5, 0x3c

    if-eq v2, v5, :cond_2

    const/16 v5, 0x44

    if-eq v2, v5, :cond_2

    packed-switch v2, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    invoke-virtual {v0, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_4

    move-object v5, v2

    check-cast v5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;

    invoke-virtual {v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;->c()V

    invoke-virtual {v0, p1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_1

    :pswitch_1
    invoke-static {v3, v4, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a5;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a5;->c()V

    goto :goto_1

    :cond_2
    aget v0, v0, v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v0

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    invoke-virtual {v2, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->c(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    :pswitch_2
    invoke-virtual {p0, v1, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v0

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    invoke-virtual {v2, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->c(Ljava/lang/Object;)V

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x3

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->j:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;->g(Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->f:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->k:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;->e(Ljava/lang/Object;)V

    :cond_6
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x11
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final d(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)I
    .locals 19

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    const/4 v8, 0x1

    sget-object v9, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    const v11, 0xfffff

    move v0, v11

    const/4 v1, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_0
    iget-object v2, v6, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->a:[I

    array-length v3, v2

    if-ge v12, v3, :cond_18

    invoke-virtual {v6, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->A(I)I

    move-result v3

    invoke-static {v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->z(I)I

    move-result v4

    add-int/lit8 v5, v12, 0x2

    aget v14, v2, v12

    aget v2, v2, v5

    and-int v5, v2, v11

    const/16 v15, 0x11

    if-gt v4, v15, :cond_2

    if-eq v5, v0, :cond_1

    if-ne v5, v11, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    :cond_0
    int-to-long v0, v5

    invoke-virtual {v9, v7, v0, v1}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    move v1, v0

    :goto_1
    move v0, v5

    :cond_1
    ushr-int/lit8 v2, v2, 0x14

    shl-int v2, v8, v2

    move v15, v0

    move/from16 v16, v1

    move v5, v2

    goto :goto_2

    :cond_2
    move v15, v0

    move/from16 v16, v1

    const/4 v5, 0x0

    :goto_2
    and-int v0, v3, v11

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o5;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o5;->a()I

    move-result v1

    if-lt v4, v1, :cond_3

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o5;->K:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o5;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_3
    int-to-long v2, v0

    const/16 v17, 0x3f

    const/4 v1, 0x4

    const/16 v0, 0x8

    packed-switch v4, :pswitch_data_0

    goto/16 :goto_13

    :pswitch_0
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;

    invoke-virtual {v6, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v1

    invoke-static {v14, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->Y(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;)I

    move-result v0

    :goto_3
    add-int/2addr v13, v0

    goto/16 :goto_13

    :pswitch_1
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v2, v3, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->B(JLjava/lang/Object;)J

    move-result-wide v1

    add-long v3, v1, v1

    shr-long v1, v1, v17

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    xor-long/2addr v1, v3

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->I(J)I

    move-result v1

    :goto_4
    add-int/2addr v1, v0

    add-int/2addr v13, v1

    goto/16 :goto_13

    :pswitch_2
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v2, v3, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->x(JLjava/lang/Object;)I

    move-result v1

    add-int v2, v1, v1

    shr-int/lit8 v1, v1, 0x1f

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    xor-int/2addr v1, v2

    invoke-static {v1, v0, v13}, LA/f;->A(III)I

    move-result v13

    goto/16 :goto_13

    :pswitch_3
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1, v0, v13}, LA/f;->A(III)I

    move-result v13

    goto/16 :goto_13

    :pswitch_4
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v0, v1, v13}, LA/f;->A(III)I

    move-result v13

    goto/16 :goto_13

    :pswitch_5
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v2, v3, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->x(JLjava/lang/Object;)I

    move-result v1

    int-to-long v1, v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->I(J)I

    move-result v1

    goto :goto_4

    :pswitch_6
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v2, v3, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->x(JLjava/lang/Object;)I

    move-result v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    invoke-static {v1, v0, v13}, LA/f;->A(III)I

    move-result v13

    goto/16 :goto_13

    :pswitch_7
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    invoke-virtual {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->d()I

    move-result v1

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    :goto_5
    add-int/2addr v2, v1

    add-int/2addr v2, v0

    add-int/2addr v13, v2

    goto/16 :goto_13

    :pswitch_8
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v6, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v1

    invoke-static {v14, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->m(ILjava/lang/Object;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;)I

    move-result v0

    goto/16 :goto_3

    :pswitch_9
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    if-eqz v2, :cond_4

    check-cast v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    invoke-virtual {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->d()I

    move-result v1

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto :goto_5

    :cond_4
    check-cast v1, Ljava/lang/String;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->G(Ljava/lang/String;)I

    move-result v1

    goto/16 :goto_4

    :pswitch_a
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v0, v8, v13}, LA/f;->A(III)I

    move-result v13

    goto/16 :goto_13

    :pswitch_b
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v0, v1, v13}, LA/f;->A(III)I

    move-result v13

    goto/16 :goto_13

    :pswitch_c
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1, v0, v13}, LA/f;->A(III)I

    move-result v13

    goto/16 :goto_13

    :pswitch_d
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v2, v3, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->x(JLjava/lang/Object;)I

    move-result v1

    int-to-long v1, v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->I(J)I

    move-result v1

    goto/16 :goto_4

    :pswitch_e
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v2, v3, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->B(JLjava/lang/Object;)J

    move-result-wide v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->I(J)I

    move-result v1

    goto/16 :goto_4

    :pswitch_f
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v2, v3, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->B(JLjava/lang/Object;)J

    move-result-wide v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->I(J)I

    move-result v1

    goto/16 :goto_4

    :pswitch_10
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v0, v1, v13}, LA/f;->A(III)I

    move-result v13

    goto/16 :goto_13

    :pswitch_11
    invoke-virtual {v6, v14, v12, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1, v0, v13}, LA/f;->A(III)I

    move-result v13

    goto/16 :goto_13

    :pswitch_12
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    div-int/lit8 v1, v12, 0x3

    iget-object v2, v6, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->b:[Ljava/lang/Object;

    add-int/2addr v1, v1

    aget-object v1, v2, v1

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;

    check-cast v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;

    invoke-virtual {v0}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    :goto_6
    const/4 v2, 0x0

    goto :goto_8

    :cond_5
    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v4, v14, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;->a(Ljava/lang/Object;ILjava/lang/Object;)I

    move-result v3

    add-int/2addr v2, v3

    goto :goto_7

    :cond_6
    :goto_8
    add-int/2addr v13, v2

    goto/16 :goto_13

    :pswitch_13
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-virtual {v6, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v1

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_7

    const/4 v4, 0x0

    goto :goto_a

    :cond_7
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_9
    if-ge v3, v2, :cond_8

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;

    invoke-static {v14, v5, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->Y(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;)I

    move-result v5

    add-int/2addr v4, v5

    add-int/2addr v3, v8

    goto :goto_9

    :cond_8
    :goto_a
    add-int/2addr v13, v4

    goto/16 :goto_13

    :pswitch_14
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->o(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_17

    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_5

    :pswitch_15
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->n(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_17

    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_5

    :pswitch_16
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->j(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_17

    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_5

    :pswitch_17
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->h(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_17

    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_5

    :pswitch_18
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->f(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_17

    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_5

    :pswitch_19
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->p(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_17

    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_5

    :pswitch_1a
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_17

    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_5

    :pswitch_1b
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->h(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_17

    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_5

    :pswitch_1c
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->j(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_17

    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_5

    :pswitch_1d
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->k(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_17

    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_5

    :pswitch_1e
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->q(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_17

    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_5

    :pswitch_1f
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->l(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_17

    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_5

    :pswitch_20
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->h(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_17

    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_5

    :pswitch_21
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->j(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_17

    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_5

    :pswitch_22
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_9

    goto/16 :goto_6

    :cond_9
    shl-int/lit8 v2, v14, 0x3

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->o(Ljava/util/List;)I

    move-result v0

    invoke-static {v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    :goto_b
    mul-int/2addr v2, v1

    add-int/2addr v2, v0

    goto/16 :goto_8

    :pswitch_23
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_a

    goto/16 :goto_6

    :cond_a
    shl-int/lit8 v2, v14, 0x3

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->n(Ljava/util/List;)I

    move-result v0

    invoke-static {v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto :goto_b

    :pswitch_24
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v14, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->i(ILjava/util/List;)I

    move-result v0

    goto/16 :goto_3

    :pswitch_25
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v14, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->g(ILjava/util/List;)I

    move-result v0

    goto/16 :goto_3

    :pswitch_26
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_b

    goto/16 :goto_6

    :cond_b
    shl-int/lit8 v2, v14, 0x3

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->f(Ljava/util/List;)I

    move-result v0

    invoke-static {v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto :goto_b

    :pswitch_27
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_c

    goto/16 :goto_6

    :cond_c
    shl-int/lit8 v2, v14, 0x3

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->p(Ljava/util/List;)I

    move-result v0

    invoke-static {v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto :goto_b

    :pswitch_28
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_d

    goto/16 :goto_6

    :cond_d
    shl-int/lit8 v2, v14, 0x3

    invoke-static {v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    mul-int/2addr v2, v1

    const/4 v1, 0x0

    :goto_c
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_6

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->d()I

    move-result v3

    invoke-static {v3, v3, v2}, LA/f;->A(III)I

    move-result v2

    add-int/2addr v1, v8

    goto :goto_c

    :pswitch_29
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-virtual {v6, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v1

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_e

    const/4 v3, 0x0

    goto :goto_e

    :cond_e
    shl-int/lit8 v3, v14, 0x3

    invoke-static {v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v3

    mul-int/2addr v3, v2

    const/4 v4, 0x0

    :goto_d
    if-ge v4, v2, :cond_f

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;

    invoke-static {v5, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->F(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;)I

    move-result v5

    add-int/2addr v3, v5

    add-int/2addr v4, v8

    goto :goto_d

    :cond_f
    :goto_e
    add-int/2addr v13, v3

    goto/16 :goto_13

    :pswitch_2a
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_10

    goto/16 :goto_6

    :cond_10
    shl-int/lit8 v2, v14, 0x3

    invoke-static {v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    mul-int/2addr v2, v1

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v1, :cond_6

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    if-eqz v5, :cond_11

    check-cast v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    invoke-virtual {v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->d()I

    move-result v4

    invoke-static {v4, v4, v2}, LA/f;->A(III)I

    move-result v2

    goto :goto_10

    :cond_11
    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->G(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v4, v2

    move v2, v4

    :goto_10
    add-int/2addr v3, v8

    goto :goto_f

    :pswitch_2b
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_12

    :goto_11
    const/4 v1, 0x0

    goto :goto_12

    :cond_12
    shl-int/lit8 v1, v14, 0x3

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v1

    add-int/2addr v1, v8

    mul-int/2addr v1, v0

    :goto_12
    add-int/2addr v13, v1

    goto/16 :goto_13

    :pswitch_2c
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v14, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->g(ILjava/util/List;)I

    move-result v0

    goto/16 :goto_3

    :pswitch_2d
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v14, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->i(ILjava/util/List;)I

    move-result v0

    goto/16 :goto_3

    :pswitch_2e
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_13

    goto/16 :goto_6

    :cond_13
    shl-int/lit8 v2, v14, 0x3

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->k(Ljava/util/List;)I

    move-result v0

    invoke-static {v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_b

    :pswitch_2f
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_14

    goto/16 :goto_6

    :cond_14
    shl-int/lit8 v2, v14, 0x3

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->q(Ljava/util/List;)I

    move-result v0

    invoke-static {v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_b

    :pswitch_30
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_15

    goto :goto_11

    :cond_15
    shl-int/lit8 v1, v14, 0x3

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->l(Ljava/util/List;)I

    move-result v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v1

    mul-int/2addr v1, v0

    add-int/2addr v1, v2

    goto :goto_12

    :pswitch_31
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v14, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->g(ILjava/util/List;)I

    move-result v0

    goto/16 :goto_3

    :pswitch_32
    invoke-virtual {v9, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v14, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->i(ILjava/util/List;)I

    move-result v0

    goto/16 :goto_3

    :pswitch_33
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide v3, v2

    move v2, v12

    move-wide v10, v3

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {v9, v7, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;

    invoke-virtual {v6, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v1

    invoke-static {v14, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->Y(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;)I

    move-result v0

    goto/16 :goto_3

    :pswitch_34
    move-wide v10, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-virtual {v9, v7, v10, v11}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v1

    add-long v3, v1, v1

    shr-long v1, v1, v17

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    xor-long/2addr v1, v3

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->I(J)I

    move-result v1

    goto/16 :goto_4

    :pswitch_35
    move-wide v10, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-virtual {v9, v7, v10, v11}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v1

    add-int v2, v1, v1

    shr-int/lit8 v1, v1, 0x1f

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    xor-int/2addr v1, v2

    invoke-static {v1, v0, v13}, LA/f;->A(III)I

    move-result v13

    goto/16 :goto_13

    :pswitch_36
    move v10, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v0, v10, v13}, LA/f;->A(III)I

    move-result v13

    goto/16 :goto_13

    :pswitch_37
    move-object/from16 v0, p0

    move v10, v1

    move-object/from16 v1, p1

    move v2, v12

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v0, v10, v13}, LA/f;->A(III)I

    move-result v13

    goto/16 :goto_13

    :pswitch_38
    move-wide v10, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-virtual {v9, v7, v10, v11}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v1

    int-to-long v1, v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->I(J)I

    move-result v1

    goto/16 :goto_4

    :pswitch_39
    move-wide v10, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-virtual {v9, v7, v10, v11}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    invoke-static {v1, v0, v13}, LA/f;->A(III)I

    move-result v13

    goto/16 :goto_13

    :pswitch_3a
    move-wide v10, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-virtual {v9, v7, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    invoke-virtual {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->d()I

    move-result v1

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_5

    :pswitch_3b
    move-wide v10, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {v9, v7, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v6, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v1

    invoke-static {v14, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->m(ILjava/lang/Object;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;)I

    move-result v0

    goto/16 :goto_3

    :pswitch_3c
    move-wide v10, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-virtual {v9, v7, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    if-eqz v2, :cond_16

    check-cast v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    invoke-virtual {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->d()I

    move-result v1

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v2

    goto/16 :goto_5

    :cond_16
    check-cast v1, Ljava/lang/String;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    invoke-static {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->G(Ljava/lang/String;)I

    move-result v1

    goto/16 :goto_4

    :pswitch_3d
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v0, v8, v13}, LA/f;->A(III)I

    move-result v13

    goto/16 :goto_13

    :pswitch_3e
    move v10, v1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v0, v10, v13}, LA/f;->A(III)I

    move-result v13

    goto/16 :goto_13

    :pswitch_3f
    move v10, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v0, v10, v13}, LA/f;->A(III)I

    move-result v13

    goto/16 :goto_13

    :pswitch_40
    move-wide v10, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-virtual {v9, v7, v10, v11}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v1

    int-to-long v1, v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->I(J)I

    move-result v1

    goto/16 :goto_4

    :pswitch_41
    move-wide v10, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-virtual {v9, v7, v10, v11}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->I(J)I

    move-result v1

    goto/16 :goto_4

    :pswitch_42
    move-wide v10, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-virtual {v9, v7, v10, v11}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v1

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v0

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->I(J)I

    move-result v1

    goto/16 :goto_4

    :pswitch_43
    move v10, v1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v0, v10, v13}, LA/f;->A(III)I

    move-result v13

    goto :goto_13

    :pswitch_44
    move v10, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v15

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_17

    shl-int/lit8 v0, v14, 0x3

    invoke-static {v0, v10, v13}, LA/f;->A(III)I

    move-result v13

    :cond_17
    :goto_13
    add-int/lit8 v12, v12, 0x3

    move v0, v15

    move/from16 v1, v16

    const v11, 0xfffff

    goto/16 :goto_0

    :cond_18
    iget-object v0, v7, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->zbc:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->a()I

    move-result v0

    add-int/2addr v0, v13

    iget-boolean v1, v6, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->f:Z

    if-eqz v1, :cond_1b

    move-object v1, v7

    check-cast v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    iget-object v1, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    iget-object v2, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Y5;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Y5;->a()I

    move-result v2

    const/4 v10, 0x0

    const/16 v18, 0x0

    :goto_14
    iget-object v3, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Y5;

    if-ge v10, v2, :cond_19

    invoke-virtual {v3, v10}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Y5;->e(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z5;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z5;->a()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/u5;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z5;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->b(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/u5;Ljava/lang/Object;)I

    move-result v3

    add-int v18, v3, v18

    add-int/2addr v10, v8

    goto :goto_14

    :cond_19
    invoke-virtual {v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Y5;->b()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/u5;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->b(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/u5;Ljava/lang/Object;)I

    move-result v2

    add-int v18, v2, v18

    goto :goto_15

    :cond_1a
    add-int v0, v0, v18

    :cond_1b
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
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

.method public final e(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->a:[I

    array-length v3, v2

    if-ge v1, v3, :cond_2

    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->A(I)I

    move-result v3

    const v4, 0xfffff

    and-int v5, v3, v4

    invoke-static {v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->z(I)I

    move-result v3

    int-to-long v5, v5

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    add-int/lit8 v3, v1, 0x2

    aget v2, v2, v3

    and-int/2addr v2, v4

    int-to-long v2, v2

    invoke-static {v2, v3, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v4

    invoke-static {v2, v3, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v2

    if-ne v4, v2, :cond_1

    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->e(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_3

    :pswitch_1
    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->e(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    goto :goto_1

    :pswitch_2
    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->e(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    :goto_1
    if-nez v2, :cond_0

    goto/16 :goto_3

    :pswitch_3
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->e(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_2

    :pswitch_4
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    goto/16 :goto_2

    :pswitch_5
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v3

    if-ne v2, v3, :cond_1

    goto/16 :goto_2

    :pswitch_6
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    goto/16 :goto_2

    :pswitch_7
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v3

    if-ne v2, v3, :cond_1

    goto/16 :goto_2

    :pswitch_8
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v3

    if-ne v2, v3, :cond_1

    goto/16 :goto_2

    :pswitch_9
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v3

    if-ne v2, v3, :cond_1

    goto/16 :goto_2

    :pswitch_a
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->e(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_2

    :pswitch_b
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->e(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_2

    :pswitch_c
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->e(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_2

    :pswitch_d
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;

    invoke-virtual {v2, v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;->g(JLjava/lang/Object;)Z

    move-result v3

    invoke-virtual {v2, v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;->g(JLjava/lang/Object;)Z

    move-result v2

    if-ne v3, v2, :cond_1

    goto/16 :goto_2

    :pswitch_e
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v3

    if-ne v2, v3, :cond_1

    goto/16 :goto_2

    :pswitch_f
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    goto/16 :goto_2

    :pswitch_10
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v3

    if-ne v2, v3, :cond_1

    goto :goto_2

    :pswitch_11
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    goto :goto_2

    :pswitch_12
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v2

    invoke-static {v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    goto :goto_2

    :pswitch_13
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;

    invoke-virtual {v2, v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;->b(JLjava/lang/Object;)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v3

    invoke-virtual {v2, v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;->b(JLjava/lang/Object;)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    if-ne v3, v2, :cond_1

    goto :goto_2

    :pswitch_14
    invoke-virtual {p0, p1, p2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;

    invoke-virtual {v2, v5, v6, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;->a(JLjava/lang/Object;)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v3

    invoke-virtual {v2, v5, v6, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;->a(JLjava/lang/Object;)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v5

    cmp-long v2, v3, v5

    if-nez v2, :cond_1

    :cond_0
    :goto_2
    add-int/lit8 v1, v1, 0x3

    goto/16 :goto_0

    :cond_1
    :goto_3
    return v0

    :cond_2
    iget-object v1, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->zbc:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    move-object v2, p2

    check-cast v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    iget-object v2, v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->zbc:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v0

    :cond_3
    iget-boolean v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->f:Z

    if-eqz v0, :cond_4

    check-cast p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    iget-object p1, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    check-cast p2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    iget-object p2, p2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_4
    const/4 p1, 0x1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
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
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final f(Ljava/lang/Object;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;)V
    .locals 20

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    iget-boolean v0, v6, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->f:Z

    if-eqz v0, :cond_0

    move-object v0, v7

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    iget-object v0, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    iget-object v1, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Y5;

    invoke-virtual {v1}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->d()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    move-object v11, v0

    goto :goto_0

    :cond_0
    const/4 v11, 0x0

    :goto_0
    sget-object v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    const v13, 0xfffff

    move v0, v13

    const/4 v1, 0x0

    const/4 v15, 0x0

    :goto_1
    iget-object v2, v6, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->a:[I

    array-length v3, v2

    iget-object v4, v6, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->k:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    if-ge v15, v3, :cond_d

    invoke-virtual {v6, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->A(I)I

    move-result v3

    invoke-static {v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->z(I)I

    move-result v5

    aget v14, v2, v15

    const/16 v10, 0x11

    if-gt v5, v10, :cond_3

    add-int/lit8 v10, v15, 0x2

    aget v10, v2, v10

    and-int v9, v10, v13

    if-eq v9, v0, :cond_2

    if-ne v9, v13, :cond_1

    const/4 v1, 0x0

    goto :goto_2

    :cond_1
    int-to-long v0, v9

    invoke-virtual {v12, v7, v0, v1}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    move v1, v0

    :goto_2
    move v0, v9

    :cond_2
    ushr-int/lit8 v9, v10, 0x14

    const/4 v10, 0x1

    shl-int v9, v10, v9

    move v10, v1

    move/from16 v17, v9

    move v9, v0

    goto :goto_3

    :cond_3
    move v9, v0

    move v10, v1

    const/16 v17, 0x0

    :goto_3
    if-eqz v11, :cond_5

    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/u5;

    const v0, 0x1ea8e13

    if-ge v14, v0, :cond_4

    goto :goto_4

    :cond_4
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v8, v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;->f(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Ljava/util/Map$Entry;)V

    const/4 v0, 0x0

    throw v0

    :cond_5
    :goto_4
    and-int v0, v3, v13

    int-to-long v3, v0

    packed-switch v5, :pswitch_data_0

    :cond_6
    :goto_5
    move-object/from16 v18, v11

    const/16 v16, 0x1

    :goto_6
    const/16 v19, 0x0

    goto/16 :goto_e

    :pswitch_0
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v6, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v1

    invoke-virtual {v8, v14, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->q(ILjava/lang/Object;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;)V

    goto :goto_5

    :pswitch_1
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {v3, v4, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->B(JLjava/lang/Object;)J

    move-result-wide v0

    invoke-virtual {v8, v14, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->e(IJ)V

    goto :goto_5

    :pswitch_2
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {v3, v4, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->x(JLjava/lang/Object;)I

    move-result v0

    invoke-virtual {v8, v14, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->d(II)V

    goto :goto_5

    :pswitch_3
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {v3, v4, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->B(JLjava/lang/Object;)J

    move-result-wide v0

    invoke-virtual {v8, v14, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->c(IJ)V

    goto :goto_5

    :pswitch_4
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {v3, v4, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->x(JLjava/lang/Object;)I

    move-result v0

    invoke-virtual {v8, v14, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->v(II)V

    goto :goto_5

    :pswitch_5
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {v3, v4, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->x(JLjava/lang/Object;)I

    move-result v0

    invoke-virtual {v8, v14, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->m(II)V

    goto :goto_5

    :pswitch_6
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {v3, v4, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->x(JLjava/lang/Object;)I

    move-result v0

    invoke-virtual {v8, v14, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->g(II)V

    goto :goto_5

    :pswitch_7
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    invoke-virtual {v8, v14, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->j(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;)V

    goto :goto_5

    :pswitch_8
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v6, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v1

    invoke-virtual {v8, v14, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->u(ILjava/lang/Object;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;)V

    goto/16 :goto_5

    :pswitch_9
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_7

    check-cast v0, Ljava/lang/String;

    shl-int/lit8 v1, v14, 0x3

    or-int/lit8 v1, v1, 0x2

    iget-object v2, v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->a:Ljava/lang/Object;

    check-cast v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;

    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->V(I)V

    invoke-virtual {v2, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->S(Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_7
    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    invoke-virtual {v8, v14, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->j(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;)V

    goto/16 :goto_5

    :pswitch_a
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {v3, v4, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {v8, v14, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->i(IZ)V

    goto/16 :goto_5

    :pswitch_b
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {v3, v4, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->x(JLjava/lang/Object;)I

    move-result v0

    invoke-virtual {v8, v14, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->n(II)V

    goto/16 :goto_5

    :pswitch_c
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {v3, v4, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->B(JLjava/lang/Object;)J

    move-result-wide v0

    invoke-virtual {v8, v14, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->o(IJ)V

    goto/16 :goto_5

    :pswitch_d
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {v3, v4, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->x(JLjava/lang/Object;)I

    move-result v0

    invoke-virtual {v8, v14, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->r(II)V

    goto/16 :goto_5

    :pswitch_e
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {v3, v4, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->B(JLjava/lang/Object;)J

    move-result-wide v0

    invoke-virtual {v8, v14, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->h(IJ)V

    goto/16 :goto_5

    :pswitch_f
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {v3, v4, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->B(JLjava/lang/Object;)J

    move-result-wide v0

    invoke-virtual {v8, v14, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->s(IJ)V

    goto/16 :goto_5

    :pswitch_10
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {v3, v4, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {v8, v14, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->p(IF)V

    goto/16 :goto_5

    :pswitch_11
    invoke-virtual {v6, v14, v15, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {v3, v4, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {v8, v0, v1, v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->l(DI)V

    goto/16 :goto_5

    :pswitch_12
    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_6

    div-int/lit8 v1, v15, 0x3

    iget-object v2, v6, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->b:[Ljava/lang/Object;

    add-int/2addr v1, v1

    aget-object v1, v2, v1

    check-cast v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;->c()LI0/a;

    move-result-object v1

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;

    invoke-virtual {v8, v14, v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->t(ILI0/a;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;)V

    goto/16 :goto_5

    :pswitch_13
    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-virtual {v6, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v2

    sget-object v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    if-eqz v1, :cond_6

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    const/4 v3, 0x0

    :goto_7
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_6

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v8, v0, v4, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->q(ILjava/lang/Object;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;)V

    const/4 v5, 0x1

    add-int/2addr v3, v5

    goto :goto_7

    :pswitch_14
    const/4 v5, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->b(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    :goto_8
    move/from16 v16, v5

    :cond_8
    :goto_9
    move-object/from16 v18, v11

    goto/16 :goto_6

    :pswitch_15
    const/4 v5, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_8

    :pswitch_16
    const/4 v5, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->D(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_8

    :pswitch_17
    const/4 v5, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->C(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_8

    :pswitch_18
    const/4 v5, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->w(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_8

    :pswitch_19
    const/4 v5, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->c(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_8

    :pswitch_1a
    const/4 v5, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->u(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_8

    :pswitch_1b
    const/4 v5, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->x(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_8

    :pswitch_1c
    const/4 v5, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->y(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_8

    :pswitch_1d
    const/4 v5, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->A(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_8

    :pswitch_1e
    const/4 v5, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->d(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto/16 :goto_8

    :pswitch_1f
    const/4 v5, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->B(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto/16 :goto_8

    :pswitch_20
    const/4 v5, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->z(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto/16 :goto_8

    :pswitch_21
    const/4 v5, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->v(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto/16 :goto_8

    :pswitch_22
    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v5, 0x0

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->b(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    :goto_a
    move/from16 v19, v5

    move-object/from16 v18, v11

    const/16 v16, 0x1

    goto/16 :goto_e

    :pswitch_23
    const/4 v5, 0x0

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_a

    :pswitch_24
    const/4 v5, 0x0

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->D(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_a

    :pswitch_25
    const/4 v5, 0x0

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->C(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_a

    :pswitch_26
    const/4 v5, 0x0

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->w(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_a

    :pswitch_27
    const/4 v5, 0x0

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->c(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_a

    :pswitch_28
    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    if-eqz v1, :cond_6

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    invoke-virtual {v8, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->k(ILjava/util/List;)V

    goto/16 :goto_5

    :pswitch_29
    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-virtual {v6, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v2

    sget-object v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    if-eqz v1, :cond_9

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_9

    const/4 v5, 0x0

    :goto_b
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v5, v3, :cond_9

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v8, v0, v3, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->u(ILjava/lang/Object;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;)V

    const/16 v16, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_b

    :cond_9
    const/16 v16, 0x1

    goto/16 :goto_9

    :pswitch_2a
    const/16 v16, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    if-eqz v1, :cond_8

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    invoke-virtual {v8, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->f(ILjava/util/List;)V

    goto/16 :goto_9

    :pswitch_2b
    const/16 v16, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v5, 0x0

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->u(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    :goto_c
    move/from16 v19, v5

    :cond_a
    :goto_d
    move-object/from16 v18, v11

    goto/16 :goto_e

    :pswitch_2c
    const/4 v5, 0x0

    const/16 v16, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->x(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_c

    :pswitch_2d
    const/4 v5, 0x0

    const/16 v16, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->y(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_c

    :pswitch_2e
    const/4 v5, 0x0

    const/16 v16, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->A(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_c

    :pswitch_2f
    const/4 v5, 0x0

    const/16 v16, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->d(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_c

    :pswitch_30
    const/4 v5, 0x0

    const/16 v16, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->B(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_c

    :pswitch_31
    const/4 v5, 0x0

    const/16 v16, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->z(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_c

    :pswitch_32
    const/4 v5, 0x0

    const/16 v16, 0x1

    aget v0, v2, v15

    invoke-virtual {v12, v7, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->v(ILjava/util/List;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Z)V

    goto :goto_c

    :pswitch_33
    const/4 v5, 0x0

    const/16 v16, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move/from16 v18, v14

    move-wide v13, v3

    move v3, v9

    move v4, v10

    move/from16 v19, v5

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v6, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v1

    move/from16 v5, v18

    invoke-virtual {v8, v5, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->q(ILjava/lang/Object;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;)V

    goto/16 :goto_d

    :pswitch_34
    move v5, v14

    const/16 v16, 0x1

    const/16 v19, 0x0

    move-wide v13, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move v4, v10

    move-object/from16 v18, v11

    move v11, v5

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-virtual {v8, v11, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->e(IJ)V

    goto/16 :goto_e

    :pswitch_35
    move-object/from16 v18, v11

    move v11, v14

    const/16 v16, 0x1

    const/16 v19, 0x0

    move-wide v13, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move v4, v10

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->d(II)V

    goto/16 :goto_e

    :pswitch_36
    move-object/from16 v18, v11

    move v11, v14

    const/16 v16, 0x1

    const/16 v19, 0x0

    move-wide v13, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move v4, v10

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-virtual {v8, v11, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->c(IJ)V

    goto/16 :goto_e

    :pswitch_37
    move-object/from16 v18, v11

    move v11, v14

    const/16 v16, 0x1

    const/16 v19, 0x0

    move-wide v13, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move v4, v10

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->v(II)V

    goto/16 :goto_e

    :pswitch_38
    move-object/from16 v18, v11

    move v11, v14

    const/16 v16, 0x1

    const/16 v19, 0x0

    move-wide v13, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move v4, v10

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->m(II)V

    goto/16 :goto_e

    :pswitch_39
    move-object/from16 v18, v11

    move v11, v14

    const/16 v16, 0x1

    const/16 v19, 0x0

    move-wide v13, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move v4, v10

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->g(II)V

    goto/16 :goto_e

    :pswitch_3a
    move-object/from16 v18, v11

    move v11, v14

    const/16 v16, 0x1

    const/16 v19, 0x0

    move-wide v13, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move v4, v10

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->j(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;)V

    goto/16 :goto_e

    :pswitch_3b
    move-object/from16 v18, v11

    move v11, v14

    const/16 v16, 0x1

    const/16 v19, 0x0

    move-wide v13, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move v4, v10

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v6, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v1

    invoke-virtual {v8, v11, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->u(ILjava/lang/Object;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;)V

    goto/16 :goto_e

    :pswitch_3c
    move-object/from16 v18, v11

    move v11, v14

    const/16 v16, 0x1

    const/16 v19, 0x0

    move-wide v13, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move v4, v10

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_b

    check-cast v0, Ljava/lang/String;

    shl-int/lit8 v1, v11, 0x3

    or-int/lit8 v1, v1, 0x2

    iget-object v2, v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->a:Ljava/lang/Object;

    check-cast v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;

    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->V(I)V

    invoke-virtual {v2, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->S(Ljava/lang/String;)V

    goto/16 :goto_e

    :cond_b
    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->j(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;)V

    goto/16 :goto_e

    :pswitch_3d
    move-object/from16 v18, v11

    move v11, v14

    const/16 v16, 0x1

    const/16 v19, 0x0

    move-wide v13, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move v4, v10

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {v13, v14, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->t(JLjava/lang/Object;)Z

    move-result v0

    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->i(IZ)V

    goto/16 :goto_e

    :pswitch_3e
    move-object/from16 v18, v11

    move v11, v14

    const/16 v16, 0x1

    const/16 v19, 0x0

    move-wide v13, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move v4, v10

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->n(II)V

    goto/16 :goto_e

    :pswitch_3f
    move-object/from16 v18, v11

    move v11, v14

    const/16 v16, 0x1

    const/16 v19, 0x0

    move-wide v13, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move v4, v10

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-virtual {v8, v11, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->o(IJ)V

    goto/16 :goto_e

    :pswitch_40
    move-object/from16 v18, v11

    move v11, v14

    const/16 v16, 0x1

    const/16 v19, 0x0

    move-wide v13, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move v4, v10

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->r(II)V

    goto/16 :goto_e

    :pswitch_41
    move-object/from16 v18, v11

    move v11, v14

    const/16 v16, 0x1

    const/16 v19, 0x0

    move-wide v13, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move v4, v10

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-virtual {v8, v11, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->h(IJ)V

    goto/16 :goto_e

    :pswitch_42
    move-object/from16 v18, v11

    move v11, v14

    const/16 v16, 0x1

    const/16 v19, 0x0

    move-wide v13, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move v4, v10

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-virtual {v8, v11, v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->s(IJ)V

    goto :goto_e

    :pswitch_43
    move-object/from16 v18, v11

    move v11, v14

    const/16 v16, 0x1

    const/16 v19, 0x0

    move-wide v13, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move v4, v10

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {v13, v14, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->e(JLjava/lang/Object;)F

    move-result v0

    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->p(IF)V

    goto :goto_e

    :pswitch_44
    move-object/from16 v18, v11

    move v11, v14

    const/16 v16, 0x1

    const/16 v19, 0x0

    move-wide v13, v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move v4, v10

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {v13, v14, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->d(JLjava/lang/Object;)D

    move-result-wide v0

    invoke-virtual {v8, v0, v1, v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->l(DI)V

    :cond_c
    :goto_e
    add-int/lit8 v15, v15, 0x3

    move v0, v9

    move v1, v10

    move-object/from16 v11, v18

    const v13, 0xfffff

    goto/16 :goto_1

    :cond_d
    move-object/from16 v18, v11

    if-nez v18, :cond_e

    move-object v0, v7

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    iget-object v0, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->zbc:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->d(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;)V

    return-void

    :cond_e
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v10, v18

    invoke-static {v8, v10}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;->f(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;Ljava/util/Map$Entry;)V

    const/4 v0, 0x0

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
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

.method public final g(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)I
    .locals 10

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->a:[I

    array-length v3, v2

    if-ge v0, v3, :cond_3

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->A(I)I

    move-result v3

    const v4, 0xfffff

    and-int/2addr v4, v3

    invoke-static {v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->z(I)I

    move-result v3

    aget v2, v2, v0

    int-to-long v4, v4

    const/16 v6, 0x4d5

    const/16 v7, 0x4cf

    const/16 v8, 0x25

    const/16 v9, 0x20

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v2, v1

    move v1, v2

    goto/16 :goto_5

    :pswitch_1
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->B(JLjava/lang/Object;)J

    move-result-wide v2

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    :goto_2
    ushr-long v4, v2, v9

    xor-long/2addr v2, v4

    long-to-int v2, v2

    add-int/2addr v1, v2

    goto/16 :goto_5

    :pswitch_2
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->x(JLjava/lang/Object;)I

    move-result v2

    goto :goto_1

    :pswitch_3
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->B(JLjava/lang/Object;)J

    move-result-wide v2

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    goto :goto_2

    :pswitch_4
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->x(JLjava/lang/Object;)I

    move-result v2

    goto :goto_1

    :pswitch_5
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->x(JLjava/lang/Object;)I

    move-result v2

    goto :goto_1

    :pswitch_6
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->x(JLjava/lang/Object;)I

    move-result v2

    goto :goto_1

    :pswitch_7
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_1

    :pswitch_8
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_1

    :pswitch_9
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    goto/16 :goto_1

    :pswitch_a
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    sget-object v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    if-eqz v2, :cond_0

    :goto_3
    move v6, v7

    :cond_0
    add-int/2addr v6, v1

    move v1, v6

    goto/16 :goto_5

    :pswitch_b
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->x(JLjava/lang/Object;)I

    move-result v2

    goto/16 :goto_1

    :pswitch_c
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->B(JLjava/lang/Object;)J

    move-result-wide v2

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    goto/16 :goto_2

    :pswitch_d
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->x(JLjava/lang/Object;)I

    move-result v2

    goto/16 :goto_1

    :pswitch_e
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->B(JLjava/lang/Object;)J

    move-result-wide v2

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    goto/16 :goto_2

    :pswitch_f
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->B(JLjava/lang/Object;)J

    move-result-wide v2

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    goto/16 :goto_2

    :pswitch_10
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    goto/16 :goto_1

    :pswitch_11
    invoke-virtual {p0, v2, v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    goto/16 :goto_2

    :pswitch_12
    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto/16 :goto_1

    :pswitch_13
    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto/16 :goto_1

    :pswitch_14
    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v8

    :cond_1
    :goto_4
    add-int/2addr v1, v8

    goto/16 :goto_5

    :pswitch_15
    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v2

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    goto/16 :goto_2

    :pswitch_16
    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v2

    goto/16 :goto_1

    :pswitch_17
    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v2

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    goto/16 :goto_2

    :pswitch_18
    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v2

    goto/16 :goto_1

    :pswitch_19
    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v2

    goto/16 :goto_1

    :pswitch_1a
    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v2

    goto/16 :goto_1

    :pswitch_1b
    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto/16 :goto_1

    :pswitch_1c
    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v8

    goto :goto_4

    :pswitch_1d
    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    goto/16 :goto_1

    :pswitch_1e
    mul-int/lit8 v1, v1, 0x35

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;

    invoke-virtual {v2, v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;->g(JLjava/lang/Object;)Z

    move-result v2

    sget-object v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    if-eqz v2, :cond_0

    goto/16 :goto_3

    :pswitch_1f
    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v2

    goto/16 :goto_1

    :pswitch_20
    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v2

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    goto/16 :goto_2

    :pswitch_21
    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v2

    goto/16 :goto_1

    :pswitch_22
    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v2

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    goto/16 :goto_2

    :pswitch_23
    mul-int/lit8 v1, v1, 0x35

    invoke-static {v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide v2

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    goto/16 :goto_2

    :pswitch_24
    mul-int/lit8 v1, v1, 0x35

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;

    invoke-virtual {v2, v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;->b(JLjava/lang/Object;)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    goto/16 :goto_1

    :pswitch_25
    mul-int/lit8 v1, v1, 0x35

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;

    invoke-virtual {v2, v4, v5, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;->a(JLjava/lang/Object;)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    goto/16 :goto_2

    :cond_2
    :goto_5
    add-int/lit8 v0, v0, 0x3

    goto/16 :goto_0

    :cond_3
    mul-int/lit8 v1, v1, 0x35

    iget-object v0, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->zbc:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    iget-boolean v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->f:Z

    if-eqz v1, :cond_4

    mul-int/lit8 v0, v0, 0x35

    check-cast p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    iget-object p1, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    iget-object p1, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Y5;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Y5;->hashCode()I

    move-result p1

    add-int/2addr p1, v0

    return p1

    :cond_4
    return v0

    :pswitch_data_0
    .packed-switch 0x0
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
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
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

.method public final h(Ljava/lang/Object;)Z
    .locals 17

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    const/4 v8, 0x0

    const v9, 0xfffff

    move v1, v8

    move v10, v1

    move v0, v9

    :goto_0
    iget v2, v6, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->h:I

    const/4 v3, 0x1

    if-ge v10, v2, :cond_c

    iget-object v2, v6, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->g:[I

    aget v11, v2, v10

    iget-object v2, v6, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->a:[I

    aget v12, v2, v11

    invoke-virtual {v6, v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->A(I)I

    move-result v13

    add-int/lit8 v4, v11, 0x2

    aget v2, v2, v4

    and-int v4, v2, v9

    ushr-int/lit8 v2, v2, 0x14

    shl-int v14, v3, v2

    if-eq v4, v0, :cond_1

    if-eq v4, v9, :cond_0

    int-to-long v0, v4

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    invoke-virtual {v2, v7, v0, v1}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v1

    :cond_0
    move/from16 v16, v1

    move v15, v4

    goto :goto_1

    :cond_1
    move v15, v0

    move/from16 v16, v1

    :goto_1
    const/high16 v0, 0x10000000

    and-int/2addr v0, v13

    if-eqz v0, :cond_3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v15

    move/from16 v4, v16

    move v5, v14

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    return v8

    :cond_3
    :goto_2
    invoke-static {v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->z(I)I

    move-result v0

    const/16 v1, 0x9

    if-eq v0, v1, :cond_a

    const/16 v1, 0x11

    if-eq v0, v1, :cond_a

    const/16 v1, 0x1b

    if-eq v0, v1, :cond_8

    const/16 v1, 0x3c

    if-eq v0, v1, :cond_7

    const/16 v1, 0x44

    if-eq v0, v1, :cond_7

    const/16 v1, 0x31

    if-eq v0, v1, :cond_8

    const/16 v1, 0x32

    if-eq v0, v1, :cond_4

    goto/16 :goto_4

    :cond_4
    and-int v0, v13, v9

    int-to-long v0, v0

    invoke-static {v0, v1, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b

    div-int/lit8 v11, v11, 0x3

    iget-object v1, v6, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->b:[Ljava/lang/Object;

    add-int/2addr v11, v11

    aget-object v1, v1, v11

    check-cast v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;->c()LI0/a;

    move-result-object v1

    iget-object v1, v1, LI0/a;->K:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;->b()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l6;

    move-result-object v1

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l6;->Q:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l6;

    if-ne v1, v2, :cond_b

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_6

    invoke-static {}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S5;->a()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S5;

    move-result-object v1

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S5;->b(Ljava/lang/Class;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v1

    :cond_6
    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->h(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    return v8

    :cond_7
    invoke-virtual {v6, v12, v11, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {v6, v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v0

    and-int v1, v13, v9

    int-to-long v1, v1

    invoke-static {v1, v2, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->h(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    return v8

    :cond_8
    and-int v0, v13, v9

    int-to-long v0, v0

    invoke-static {v0, v1, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b

    invoke-virtual {v6, v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v1

    move v2, v8

    :goto_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_b

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->h(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    return v8

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_a
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v15

    move/from16 v4, v16

    move v5, v14

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->q(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {v6, v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v0

    and-int v1, v13, v9

    int-to-long v1, v1

    invoke-static {v1, v2, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->h(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    return v8

    :cond_b
    :goto_4
    add-int/lit8 v10, v10, 0x1

    move v0, v15

    move/from16 v1, v16

    goto/16 :goto_0

    :cond_c
    iget-boolean v0, v6, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->f:Z

    if-eqz v0, :cond_d

    move-object v0, v7

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    iget-object v0, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->h()Z

    move-result v0

    if-nez v0, :cond_d

    return v8

    :cond_d
    return v3
.end method

.method public final i()Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->e:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    return-object v0
.end method

.method public final j(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 5

    invoke-virtual {p0, p2, p3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->A(I)I

    move-result v0

    const v1, 0xfffff

    and-int/2addr v0, v1

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    int-to-long v2, v0

    invoke-virtual {v1, p3, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object p3

    invoke-virtual {p0, p2, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->r(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v1, p1, v2, v3, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-interface {p3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->i()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {p3, v4, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->b(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, p1, v2, v3, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :goto_0
    invoke-virtual {p0, p2, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    return-void

    :cond_2
    invoke-virtual {v1, p1, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->r(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-interface {p3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->i()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {p3, v4, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->b(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, p1, v2, v3, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object p2, v4

    :cond_3
    invoke-interface {p3, p2, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->b(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->a:[I

    aget p2, v0, p2

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Source subfield "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " is present but null: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final k(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 8

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->a:[I

    aget v1, v0, p2

    invoke-virtual {p0, v1, p2, p3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->A(I)I

    move-result v2

    const v3, 0xfffff

    and-int/2addr v2, v3

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    int-to-long v5, v2

    invoke-virtual {v4, p3, v5, v6}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object p3

    invoke-virtual {p0, v1, p2, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->s(IILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    invoke-static {v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->r(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v4, p1, v5, v6, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-interface {p3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->i()Ljava/lang/Object;

    move-result-object v7

    invoke-interface {p3, v7, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->b(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, p1, v5, v6, v7}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :goto_0
    add-int/lit8 p2, p2, 0x2

    aget p2, v0, p2

    and-int/2addr p2, v3

    int-to-long p2, p2

    invoke-static {p1, p2, p3, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->n(Ljava/lang/Object;JI)V

    return-void

    :cond_2
    invoke-virtual {v4, p1, v5, v6}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->r(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-interface {p3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->i()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p3, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->b(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, p1, v5, v6, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object p2, v0

    :cond_3
    invoke-interface {p3, p2, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;->b(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    aget p2, v0, p2

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Source subfield "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " is present but null: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final l(ILjava/lang/Object;)V
    .locals 4

    add-int/lit8 p1, p1, 0x2

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->a:[I

    aget p1, v0, p1

    const v0, 0xfffff

    and-int/2addr v0, p1

    int-to-long v0, v0

    const-wide/32 v2, 0xfffff

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    ushr-int/lit8 p1, p1, 0x14

    invoke-static {v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result v2

    const/4 v3, 0x1

    shl-int p1, v3, p1

    or-int/2addr p1, v2

    invoke-static {p2, v0, v1, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->n(Ljava/lang/Object;JI)V

    return-void
.end method

.method public final m(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 3

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->A(I)I

    move-result v1

    const v2, 0xfffff

    and-int/2addr v1, v2

    int-to-long v1, v1

    invoke-virtual {v0, p1, v1, v2, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {p0, p2, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->l(ILjava/lang/Object;)V

    return-void
.end method

.method public final n(Ljava/lang/Object;ILjava/lang/Object;I)V
    .locals 5

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    invoke-virtual {p0, p4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->A(I)I

    move-result v1

    const v2, 0xfffff

    and-int/2addr v1, v2

    int-to-long v3, v1

    invoke-virtual {v0, p1, v3, v4, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 p4, p4, 0x2

    iget-object p3, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->a:[I

    aget p3, p3, p4

    and-int/2addr p3, v2

    int-to-long p3, p3

    invoke-static {p1, p3, p4, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->n(Ljava/lang/Object;JI)V

    return-void
.end method

.method public final o(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;I)Z
    .locals 0

    invoke-virtual {p0, p3, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p3, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result p2

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final p(ILjava/lang/Object;)Z
    .locals 7

    add-int/lit8 v0, p1, 0x2

    iget-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->a:[I

    aget v0, v1, v0

    const v1, 0xfffff

    and-int v2, v0, v1

    int-to-long v2, v2

    const-wide/32 v4, 0xfffff

    cmp-long v4, v2, v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v4, :cond_14

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->A(I)I

    move-result p1

    and-int v0, p1, v1

    invoke-static {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->z(I)I

    move-result p1

    int-to-long v0, v0

    const-wide/16 v2, 0x0

    packed-switch p1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :pswitch_0
    invoke-static {v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    return v6

    :cond_0
    return v5

    :pswitch_1
    invoke-static {v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_1

    return v6

    :cond_1
    return v5

    :pswitch_2
    invoke-static {v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result p1

    if-eqz p1, :cond_2

    return v6

    :cond_2
    return v5

    :pswitch_3
    invoke-static {v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_3

    return v6

    :cond_3
    return v5

    :pswitch_4
    invoke-static {v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result p1

    if-eqz p1, :cond_4

    return v6

    :cond_4
    return v5

    :pswitch_5
    invoke-static {v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result p1

    if-eqz p1, :cond_5

    return v6

    :cond_5
    return v5

    :pswitch_6
    invoke-static {v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result p1

    if-eqz p1, :cond_6

    return v6

    :cond_6
    return v5

    :pswitch_7
    sget-object p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g5;

    invoke-static {v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g5;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    return v6

    :cond_7
    return v5

    :pswitch_8
    invoke-static {v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_8

    return v6

    :cond_8
    return v5

    :pswitch_9
    invoke-static {v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Ljava/lang/String;

    if-eqz p2, :cond_a

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_9

    return v6

    :cond_9
    return v5

    :cond_a
    instance-of p2, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    if-eqz p2, :cond_c

    sget-object p2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g5;

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g5;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    return v6

    :cond_b
    return v5

    :cond_c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :pswitch_a
    sget-object p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;

    invoke-virtual {p1, v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;->g(JLjava/lang/Object;)Z

    move-result p1

    return p1

    :pswitch_b
    invoke-static {v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result p1

    if-eqz p1, :cond_d

    return v6

    :cond_d
    return v5

    :pswitch_c
    invoke-static {v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_e

    return v6

    :cond_e
    return v5

    :pswitch_d
    invoke-static {v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result p1

    if-eqz p1, :cond_f

    return v6

    :cond_f
    return v5

    :pswitch_e
    invoke-static {v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_10

    return v6

    :cond_10
    return v5

    :pswitch_f
    invoke-static {v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->g(JLjava/lang/Object;)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_11

    return v6

    :cond_11
    return v5

    :pswitch_10
    sget-object p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;

    invoke-virtual {p1, v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;->b(JLjava/lang/Object;)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    if-eqz p1, :cond_12

    return v6

    :cond_12
    return v5

    :pswitch_11
    sget-object p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;

    invoke-virtual {p1, v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g6;->a(JLjava/lang/Object;)D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_13

    return v6

    :cond_13
    return v5

    :cond_14
    ushr-int/lit8 p1, v0, 0x14

    shl-int p1, v6, p1

    invoke-static {v2, v3, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result p2

    and-int/2addr p1, p2

    if-eqz p1, :cond_15

    return v6

    :cond_15
    return v5

    nop

    :pswitch_data_0
    .packed-switch 0x0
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

.method public final q(Ljava/lang/Object;IIII)Z
    .locals 1

    const v0, 0xfffff

    if-ne p3, v0, :cond_0

    invoke-virtual {p0, p2, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->p(ILjava/lang/Object;)Z

    move-result p1

    return p1

    :cond_0
    and-int p1, p4, p5

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public final s(IILjava/lang/Object;)Z
    .locals 2

    add-int/lit8 p2, p2, 0x2

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->a:[I

    aget p2, v0, p2

    const v0, 0xfffff

    and-int/2addr p2, v0

    int-to-long v0, p2

    invoke-static {v0, v1, p3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->f(JLjava/lang/Object;)I

    move-result p2

    if-ne p2, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final u(Ljava/lang/Object;[BIIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I
    .locals 37

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v9, p2

    move/from16 v10, p4

    move/from16 v11, p5

    move-object/from16 v12, p6

    const/4 v15, 0x1

    invoke-static/range {p1 .. p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->r(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_79

    sget-object v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    move/from16 v2, p3

    const/4 v3, -0x1

    const/4 v4, 0x0

    const v16, 0xfffff

    const/16 v17, 0x0

    const/16 v18, 0x0

    :goto_0
    iget-object v13, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->a:[I

    iget-object v5, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->b:[Ljava/lang/Object;

    iget-object v6, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->j:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    const/16 v21, 0x0

    const-string v7, "Failed to parse the message."

    if-ge v2, v10, :cond_6f

    add-int/lit8 v14, v2, 0x1

    aget-byte v2, v9, v2

    if-gez v2, :cond_0

    invoke-static {v2, v9, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->y(I[BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v14, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    const/16 v18, 0x3

    move/from16 v35, v14

    move v14, v2

    move/from16 v2, v35

    goto :goto_1

    :cond_0
    const/16 v18, 0x3

    :goto_1
    ushr-int/lit8 v15, v2, 0x3

    move-object/from16 p3, v5

    iget v5, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->d:I

    move-object/from16 v24, v6

    iget v6, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->c:I

    if-le v15, v3, :cond_2

    div-int/lit8 v4, v4, 0x3

    if-lt v15, v6, :cond_1

    if-gt v15, v5, :cond_1

    invoke-virtual {v1, v15, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->y(II)I

    move-result v3

    goto :goto_2

    :cond_1
    const/4 v3, -0x1

    :goto_2
    move v5, v3

    const/4 v4, -0x1

    const/4 v6, 0x0

    goto :goto_3

    :cond_2
    if-lt v15, v6, :cond_3

    if-gt v15, v5, :cond_3

    const/4 v6, 0x0

    invoke-virtual {v1, v15, v6}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->y(II)I

    move-result v3

    move v5, v3

    const/4 v4, -0x1

    goto :goto_3

    :cond_3
    const/4 v6, 0x0

    const/4 v4, -0x1

    const/4 v5, -0x1

    :goto_3
    if-ne v5, v4, :cond_4

    move/from16 v20, v4

    move/from16 v22, v6

    move-object/from16 v34, v7

    move-object/from16 v31, v8

    move-object v10, v9

    move-object/from16 v19, v13

    move v4, v14

    move/from16 v30, v16

    move/from16 v29, v17

    move-object/from16 v16, p3

    move/from16 v17, v22

    move-object v6, v0

    move v0, v11

    move v11, v2

    goto/16 :goto_42

    :cond_4
    and-int/lit8 v3, v2, 0x7

    const/16 v18, 0x1

    add-int/lit8 v20, v5, 0x1

    aget v4, v13, v20

    invoke-static {v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->z(I)I

    move-result v6

    move/from16 v20, v2

    const v19, 0xfffff

    and-int v2, v4, v19

    int-to-long v10, v2

    const/16 v2, 0x11

    const/high16 v25, 0x20000000

    const-wide/16 v26, 0x0

    move-object/from16 v28, v7

    if-gt v6, v2, :cond_e

    const/4 v2, 0x2

    add-int/lit8 v29, v5, 0x2

    aget v2, v13, v29

    ushr-int/lit8 v29, v2, 0x14

    const/16 v23, 0x1

    shl-int v29, v23, v29

    const v7, 0xfffff

    and-int/2addr v2, v7

    move-object/from16 v19, v13

    move/from16 v13, v16

    move-wide/from16 v30, v10

    if-eq v2, v13, :cond_7

    if-eq v13, v7, :cond_5

    int-to-long v10, v13

    move/from16 v13, v17

    invoke-virtual {v8, v0, v10, v11, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_5
    if-ne v2, v7, :cond_6

    const/4 v10, 0x0

    goto :goto_4

    :cond_6
    int-to-long v10, v2

    invoke-virtual {v8, v0, v10, v11}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v10

    :goto_4
    move/from16 v16, v2

    move/from16 v17, v10

    goto :goto_5

    :cond_7
    move/from16 v10, v17

    move/from16 v16, v13

    :goto_5
    packed-switch v6, :pswitch_data_0

    const/4 v2, 0x3

    if-ne v3, v2, :cond_8

    or-int v17, v17, v29

    invoke-virtual {v1, v5, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->E(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    shl-int/lit8 v3, v15, 0x3

    or-int/lit8 v11, v3, 0x4

    invoke-virtual {v1, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v3

    move/from16 v13, v20

    move-object v2, v10

    const/4 v6, -0x1

    move-object/from16 v4, p2

    move/from16 v18, v15

    move v15, v5

    move v5, v14

    move/from16 v20, v6

    const/4 v14, 0x0

    move/from16 v6, p4

    move/from16 v22, v14

    move v14, v7

    move v7, v11

    move-object v11, v8

    move-object/from16 v8, p6

    invoke-static/range {v2 .. v8}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->B(Ljava/lang/Object;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;[BIIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    invoke-virtual {v1, v0, v15, v10}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m(Ljava/lang/Object;ILjava/lang/Object;)V

    :goto_6
    move/from16 v10, p4

    :goto_7
    move-object v8, v11

    move v4, v15

    move/from16 v3, v18

    const/4 v15, 0x1

    :goto_8
    move/from16 v11, p5

    move/from16 v18, v13

    goto/16 :goto_0

    :cond_8
    move-object v11, v8

    move/from16 v18, v15

    move/from16 v13, v20

    const/16 v20, -0x1

    const/16 v22, 0x0

    move v15, v5

    move v8, v7

    goto/16 :goto_d

    :pswitch_0
    move-object v11, v8

    move/from16 v18, v15

    move/from16 v13, v20

    const/16 v20, -0x1

    const/16 v22, 0x0

    move v15, v5

    move v8, v7

    if-nez v3, :cond_d

    or-int v17, v17, v29

    invoke-static {v9, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->A([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v10

    iget-wide v2, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->b:J

    invoke-static {v2, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->l(J)J

    move-result-wide v6

    move-object v2, v11

    move-object/from16 v3, p1

    move-wide/from16 v4, v30

    invoke-virtual/range {v2 .. v7}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    :goto_9
    move v2, v10

    move-object v8, v11

    move v4, v15

    move/from16 v3, v18

    const/4 v15, 0x1

    move/from16 v10, p4

    goto :goto_8

    :pswitch_1
    move-object v11, v8

    move/from16 v18, v15

    move/from16 v13, v20

    const/16 v20, -0x1

    const/16 v22, 0x0

    move v15, v5

    move v8, v7

    if-nez v3, :cond_d

    or-int v17, v17, v29

    invoke-static {v9, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    invoke-static {v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->g(I)I

    move-result v3

    move-wide/from16 v5, v30

    invoke-virtual {v11, v0, v5, v6, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_6

    :pswitch_2
    move-object v11, v8

    move/from16 v18, v15

    move/from16 v13, v20

    const/16 v20, -0x1

    const/16 v22, 0x0

    move v15, v5

    move v8, v7

    move-wide/from16 v5, v30

    if-nez v3, :cond_d

    invoke-static {v9, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    invoke-virtual {v1, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->C(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/y5;

    move-result-object v7

    const/high16 v10, -0x80000000

    and-int/2addr v4, v10

    if-eqz v4, :cond_a

    if-eqz v7, :cond_a

    invoke-interface {v7, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/y5;->a(I)Z

    move-result v4

    if-eqz v4, :cond_9

    goto :goto_a

    :cond_9
    invoke-static/range {p1 .. p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->v(Ljava/lang/Object;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    move-result-object v4

    int-to-long v5, v3

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v4, v13, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->c(ILjava/lang/Object;)V

    goto/16 :goto_6

    :cond_a
    :goto_a
    or-int v17, v17, v29

    invoke-virtual {v11, v0, v5, v6, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_6

    :pswitch_3
    move-object v11, v8

    move/from16 v18, v15

    move/from16 v13, v20

    const/4 v2, 0x2

    const/16 v20, -0x1

    const/16 v22, 0x0

    move v15, v5

    move v8, v7

    move-wide/from16 v5, v30

    if-ne v3, v2, :cond_d

    or-int v17, v17, v29

    invoke-static {v9, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->b([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v3

    iget-object v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->c:Ljava/lang/Object;

    invoke-virtual {v11, v0, v5, v6, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move/from16 v10, p4

    move v2, v3

    goto/16 :goto_7

    :pswitch_4
    move-object v11, v8

    move/from16 v18, v15

    move/from16 v13, v20

    const/4 v2, 0x2

    const/16 v20, -0x1

    const/16 v22, 0x0

    move v15, v5

    move v8, v7

    if-ne v3, v2, :cond_d

    or-int v17, v17, v29

    invoke-virtual {v1, v15, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->E(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v1, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v3

    move-object v2, v10

    move-object/from16 v4, p2

    move v5, v14

    move/from16 v6, p4

    move-object/from16 v7, p6

    invoke-static/range {v2 .. v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->C(Ljava/lang/Object;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;[BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    invoke-virtual {v1, v0, v15, v10}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m(Ljava/lang/Object;ILjava/lang/Object;)V

    goto/16 :goto_6

    :pswitch_5
    move-object v11, v8

    move/from16 v18, v15

    move/from16 v13, v20

    const/4 v2, 0x2

    const/16 v20, -0x1

    const/16 v22, 0x0

    move v15, v5

    move v8, v7

    move-wide/from16 v5, v30

    if-ne v3, v2, :cond_d

    or-int v17, v17, v29

    and-int v2, v4, v25

    if-eqz v2, :cond_b

    invoke-static {v9, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->v([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    goto :goto_b

    :cond_b
    invoke-static {v9, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->u([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    :goto_b
    iget-object v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->c:Ljava/lang/Object;

    invoke-virtual {v11, v0, v5, v6, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto/16 :goto_6

    :pswitch_6
    move-object v11, v8

    move/from16 v18, v15

    move/from16 v13, v20

    const/16 v20, -0x1

    const/16 v22, 0x0

    move v15, v5

    move v8, v7

    move-wide/from16 v5, v30

    if-nez v3, :cond_d

    or-int v17, v17, v29

    invoke-static {v9, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->A([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget-wide v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->b:J

    cmp-long v3, v3, v26

    if-eqz v3, :cond_c

    const/4 v7, 0x1

    goto :goto_c

    :cond_c
    move/from16 v7, v22

    :goto_c
    invoke-static {v0, v5, v6, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->k(Ljava/lang/Object;JZ)V

    goto/16 :goto_6

    :pswitch_7
    move-object v11, v8

    move/from16 v18, v15

    move/from16 v13, v20

    const/4 v2, 0x5

    const/16 v20, -0x1

    const/16 v22, 0x0

    move v15, v5

    move v8, v7

    move-wide/from16 v5, v30

    if-ne v3, v2, :cond_d

    add-int/lit8 v2, v14, 0x4

    or-int v17, v17, v29

    invoke-static {v9, v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->k([BI)I

    move-result v3

    invoke-virtual {v11, v0, v5, v6, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_6

    :pswitch_8
    move-object v11, v8

    move/from16 v18, v15

    move/from16 v13, v20

    const/4 v2, 0x1

    const/16 v20, -0x1

    const/16 v22, 0x0

    move v15, v5

    move v8, v7

    move-wide/from16 v5, v30

    if-ne v3, v2, :cond_d

    add-int/lit8 v10, v14, 0x8

    or-int v17, v17, v29

    invoke-static {v9, v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->E([BI)J

    move-result-wide v24

    move-object v2, v11

    move-object/from16 v3, p1

    move-wide v4, v5

    move-wide/from16 v6, v24

    invoke-virtual/range {v2 .. v7}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    goto/16 :goto_9

    :pswitch_9
    move-object v11, v8

    move/from16 v18, v15

    move/from16 v13, v20

    const/16 v20, -0x1

    const/16 v22, 0x0

    move v15, v5

    move v8, v7

    move-wide/from16 v5, v30

    if-nez v3, :cond_d

    or-int v17, v17, v29

    invoke-static {v9, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    invoke-virtual {v11, v0, v5, v6, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_6

    :pswitch_a
    move-object v11, v8

    move/from16 v18, v15

    move/from16 v13, v20

    const/16 v20, -0x1

    const/16 v22, 0x0

    move v15, v5

    move v8, v7

    move-wide/from16 v5, v30

    if-nez v3, :cond_d

    or-int v17, v17, v29

    invoke-static {v9, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->A([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v10

    iget-wide v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->b:J

    move-object v2, v11

    move-wide/from16 v24, v3

    move-object/from16 v3, p1

    move-wide v4, v5

    move-wide/from16 v6, v24

    invoke-virtual/range {v2 .. v7}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    goto/16 :goto_9

    :pswitch_b
    move-object v11, v8

    move/from16 v18, v15

    move/from16 v13, v20

    const/4 v2, 0x5

    const/16 v20, -0x1

    const/16 v22, 0x0

    move v15, v5

    move v8, v7

    move-wide/from16 v5, v30

    if-ne v3, v2, :cond_d

    add-int/lit8 v2, v14, 0x4

    or-int v17, v17, v29

    invoke-static {v9, v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->k([BI)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    invoke-static {v0, v5, v6, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->m(Ljava/lang/Object;JF)V

    goto/16 :goto_6

    :pswitch_c
    move-object v11, v8

    move/from16 v18, v15

    move/from16 v13, v20

    const/4 v2, 0x1

    const/16 v20, -0x1

    const/16 v22, 0x0

    move v15, v5

    move v8, v7

    move-wide/from16 v5, v30

    if-ne v3, v2, :cond_d

    add-int/lit8 v2, v14, 0x8

    or-int v17, v17, v29

    invoke-static {v9, v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->E([BI)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v3

    invoke-static {v0, v5, v6, v3, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->l(Ljava/lang/Object;JD)V

    goto/16 :goto_6

    :cond_d
    :goto_d
    move-object v6, v0

    move-object v10, v9

    move-object/from16 v31, v11

    move v11, v13

    move v4, v14

    move/from16 v30, v16

    move/from16 v29, v17

    move-object/from16 v34, v28

    move-object/from16 v16, p3

    move/from16 v0, p5

    :goto_e
    move/from16 v17, v15

    move/from16 v15, v18

    goto/16 :goto_42

    :cond_e
    move-object/from16 v19, v13

    move/from16 v18, v15

    move/from16 v13, v16

    move/from16 v7, v20

    const/16 v20, -0x1

    const/16 v22, 0x0

    move v15, v5

    move-wide/from16 v35, v10

    move-object v11, v8

    move-wide/from16 v8, v35

    move/from16 v10, v17

    const/16 v2, 0x1b

    if-ne v6, v2, :cond_12

    const/4 v2, 0x2

    if-ne v3, v2, :cond_11

    invoke-virtual {v11, v0, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    check-cast v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a5;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a5;->d()Z

    move-result v3

    if-nez v3, :cond_10

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_f

    const/16 v5, 0xa

    goto :goto_f

    :cond_f
    add-int v5, v3, v3

    :goto_f
    invoke-interface {v2, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;->f(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    move-result-object v2

    invoke-virtual {v11, v0, v8, v9, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_10
    move-object v8, v2

    invoke-virtual {v1, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v2

    move v3, v7

    move-object/from16 v4, p2

    move v5, v14

    move/from16 v6, p4

    move v9, v7

    move-object v7, v8

    const v14, 0xfffff

    move-object/from16 v8, p6

    invoke-static/range {v2 .. v8}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->s(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;I[BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    move/from16 v17, v10

    move-object v8, v11

    move/from16 v16, v13

    move v4, v15

    move/from16 v3, v18

    const/4 v15, 0x1

    move/from16 v10, p4

    move/from16 v11, p5

    move/from16 v18, v9

    move-object/from16 v9, p2

    goto/16 :goto_0

    :cond_11
    move-object/from16 v16, p3

    move/from16 v9, p4

    move/from16 v29, v10

    move-object/from16 v31, v11

    move/from16 v30, v13

    move-object/from16 v1, v28

    move-object/from16 v10, p2

    move v11, v7

    goto/16 :goto_38

    :cond_12
    move v2, v7

    const v7, 0xfffff

    const/16 v5, 0x31

    const-string v7, "Protocol message had invalid UTF-8."

    move/from16 v29, v10

    const-string v10, ""

    move/from16 v30, v13

    const-string v13, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    if-gt v6, v5, :cond_55

    int-to-long v4, v4

    move-object/from16 v31, v11

    sget-object v11, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    invoke-virtual {v11, v0, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v25

    check-cast v25, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    move-object/from16 v32, v7

    move-object/from16 v7, v25

    check-cast v7, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a5;

    invoke-virtual {v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a5;->d()Z

    move-result v25

    if-nez v25, :cond_14

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v25

    if-nez v25, :cond_13

    move-object/from16 v33, v10

    const/16 v10, 0xa

    goto :goto_10

    :cond_13
    add-int v16, v25, v25

    move-object/from16 v33, v10

    move/from16 v10, v16

    :goto_10
    invoke-interface {v7, v10}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;->f(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    move-result-object v7

    invoke-virtual {v11, v0, v8, v9, v7}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :goto_11
    move-object v8, v7

    goto :goto_12

    :cond_14
    move-object/from16 v33, v10

    goto :goto_11

    :goto_12
    const-string v7, "CodedInputStream encountered an embedded string or message which claimed to have negative size."

    packed-switch v6, :pswitch_data_1

    const/4 v6, 0x3

    if-ne v3, v6, :cond_17

    and-int/lit8 v3, v2, -0x8

    or-int/lit8 v9, v3, 0x4

    invoke-virtual {v1, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v10

    move v11, v2

    move-object v2, v10

    move-object/from16 v3, p2

    move v4, v14

    move-object/from16 v16, p3

    move/from16 v5, p4

    move-object/from16 v13, v24

    move v6, v9

    move-object/from16 v34, v28

    move-object/from16 v7, p6

    invoke-static/range {v2 .. v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->m(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;[BIIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget-object v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->c:Ljava/lang/Object;

    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v7, p4

    :goto_13
    if-ge v2, v7, :cond_16

    move-object/from16 v6, p2

    invoke-static {v6, v2, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v4

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-ne v11, v3, :cond_15

    move-object v2, v10

    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 p3, v10

    move-object v10, v6

    move v6, v9

    move/from16 v17, v9

    move v9, v7

    move-object/from16 v7, p6

    invoke-static/range {v2 .. v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->m(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;[BIIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget-object v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->c:Ljava/lang/Object;

    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v10, p3

    move v7, v9

    move/from16 v9, v17

    goto :goto_13

    :cond_15
    move-object v10, v6

    :goto_14
    move v9, v7

    goto :goto_15

    :cond_16
    move-object/from16 v10, p2

    goto :goto_14

    :goto_15
    move-object v7, v1

    move-object/from16 v24, v13

    :goto_16
    move/from16 v1, v18

    goto/16 :goto_31

    :cond_17
    move-object/from16 v10, p2

    move-object/from16 v16, p3

    move/from16 v9, p4

    move v11, v2

    move-object/from16 v34, v28

    :goto_17
    move-object v7, v1

    move/from16 v1, v18

    goto/16 :goto_30

    :pswitch_d
    move-object/from16 v10, p2

    move-object/from16 v16, p3

    move/from16 v9, p4

    move v11, v2

    move-object/from16 v7, v24

    move-object/from16 v34, v28

    const/4 v2, 0x2

    if-ne v3, v2, :cond_1b

    check-cast v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I5;

    invoke-static {v10, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    add-int/2addr v3, v2

    :goto_18
    if-ge v2, v3, :cond_18

    invoke-static {v10, v2, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->A([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget-wide v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->b:J

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->l(J)J

    move-result-wide v4

    invoke-virtual {v8, v4, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I5;->g(J)V

    goto :goto_18

    :cond_18
    if-ne v2, v3, :cond_1a

    :cond_19
    :goto_19
    move-object/from16 v24, v7

    move-object v7, v1

    goto :goto_16

    :cond_1a
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1b
    if-nez v3, :cond_1c

    check-cast v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I5;

    invoke-static {v10, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->A([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget-wide v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->b:J

    invoke-static {v3, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->l(J)J

    move-result-wide v3

    invoke-virtual {v8, v3, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I5;->g(J)V

    :goto_1a
    if-ge v2, v9, :cond_19

    invoke-static {v10, v2, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v3

    iget v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-ne v11, v4, :cond_19

    invoke-static {v10, v3, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->A([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget-wide v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->b:J

    invoke-static {v3, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->l(J)J

    move-result-wide v3

    invoke-virtual {v8, v3, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I5;->g(J)V

    goto :goto_1a

    :cond_1c
    move-object/from16 v24, v7

    goto :goto_17

    :pswitch_e
    move-object/from16 v10, p2

    move-object/from16 v16, p3

    move/from16 v9, p4

    move v11, v2

    move-object/from16 v7, v24

    move-object/from16 v34, v28

    const/4 v2, 0x2

    if-ne v3, v2, :cond_1f

    check-cast v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/x5;

    invoke-static {v10, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    add-int/2addr v3, v2

    :goto_1b
    if-ge v2, v3, :cond_1d

    invoke-static {v10, v2, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    invoke-static {v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->g(I)I

    move-result v4

    invoke-virtual {v8, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/x5;->g(I)V

    goto :goto_1b

    :cond_1d
    if-ne v2, v3, :cond_1e

    goto :goto_19

    :cond_1e
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1f
    if-nez v3, :cond_1c

    check-cast v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/x5;

    invoke-static {v10, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    invoke-static {v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->g(I)I

    move-result v3

    invoke-virtual {v8, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/x5;->g(I)V

    :goto_1c
    if-ge v2, v9, :cond_19

    invoke-static {v10, v2, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v3

    iget v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-ne v11, v4, :cond_19

    invoke-static {v10, v3, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    invoke-static {v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->g(I)I

    move-result v3

    invoke-virtual {v8, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/x5;->g(I)V

    goto :goto_1c

    :pswitch_f
    move-object/from16 v10, p2

    move-object/from16 v16, p3

    move/from16 v9, p4

    move v11, v2

    move-object/from16 v7, v24

    move-object/from16 v34, v28

    const/4 v2, 0x2

    if-ne v3, v2, :cond_20

    invoke-static {v10, v14, v8, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->t([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    move-object v13, v7

    goto :goto_1d

    :cond_20
    if-nez v3, :cond_26

    move v2, v11

    move-object/from16 v3, p2

    move v4, v14

    move/from16 v5, p4

    move-object v6, v8

    move-object v13, v7

    move-object/from16 v7, p6

    invoke-static/range {v2 .. v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->z(I[BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    :goto_1d
    invoke-virtual {v1, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->C(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/y5;

    move-result-object v3

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    if-eqz v3, :cond_24

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v4

    move-object/from16 v6, v21

    move/from16 v5, v22

    move v7, v5

    :goto_1e
    if-ge v7, v4, :cond_23

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    move/from16 p3, v2

    move-object/from16 v2, v17

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v3, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/y5;->a(I)Z

    move-result v17

    if-eqz v17, :cond_22

    if-eq v7, v5, :cond_21

    invoke-interface {v8, v5, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_21
    const/4 v2, 0x1

    add-int/2addr v5, v2

    move v1, v2

    move/from16 v2, v18

    goto :goto_1f

    :cond_22
    move/from16 v2, v18

    invoke-static {v0, v2, v1, v6, v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->r(Ljava/lang/Object;IILjava/lang/Object;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;)Ljava/lang/Object;

    move-result-object v6

    const/4 v1, 0x1

    :goto_1f
    add-int/2addr v7, v1

    move-object/from16 v1, p0

    move/from16 v18, v2

    move/from16 v2, p3

    goto :goto_1e

    :cond_23
    move/from16 p3, v2

    move/from16 v2, v18

    if-eq v5, v4, :cond_25

    invoke-interface {v8, v5, v4}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->clear()V

    goto :goto_20

    :cond_24
    move/from16 p3, v2

    move/from16 v2, v18

    :cond_25
    :goto_20
    move-object/from16 v7, p0

    move v1, v2

    move-object/from16 v24, v13

    move/from16 v2, p3

    goto/16 :goto_31

    :cond_26
    move-object/from16 v24, v7

    move/from16 v1, v18

    :goto_21
    move-object/from16 v7, p0

    goto/16 :goto_30

    :pswitch_10
    move-object/from16 v10, p2

    move-object/from16 v16, p3

    move/from16 v9, p4

    move v11, v2

    move/from16 v2, v18

    move-object/from16 v1, v24

    move-object/from16 v34, v28

    const/4 v4, 0x2

    if-ne v3, v4, :cond_2e

    invoke-static {v10, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v3

    iget v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-ltz v4, :cond_2d

    array-length v5, v10

    sub-int/2addr v5, v3

    if-gt v4, v5, :cond_2c

    if-nez v4, :cond_27

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g5;

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_27
    invoke-static {v10, v3, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->g([BII)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g5;

    move-result-object v5

    invoke-interface {v8, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_22
    add-int/2addr v3, v4

    :goto_23
    if-ge v3, v9, :cond_2b

    invoke-static {v10, v3, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v4

    iget v5, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-ne v11, v5, :cond_2b

    invoke-static {v10, v4, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v3

    iget v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-ltz v4, :cond_2a

    array-length v5, v10

    sub-int/2addr v5, v3

    if-gt v4, v5, :cond_29

    if-nez v4, :cond_28

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g5;

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_28
    invoke-static {v10, v3, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->g([BII)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g5;

    move-result-object v5

    invoke-interface {v8, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_22

    :cond_29
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2a
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2b
    move-object/from16 v7, p0

    move-object/from16 v24, v1

    move v1, v2

    move v2, v3

    goto/16 :goto_31

    :cond_2c
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2d
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2e
    move-object/from16 v7, p0

    move-object/from16 v24, v1

    move v1, v2

    goto/16 :goto_30

    :pswitch_11
    move-object/from16 v10, p2

    move-object/from16 v16, p3

    move/from16 v9, p4

    move v11, v2

    move/from16 v2, v18

    move-object/from16 v1, v24

    move-object/from16 v34, v28

    const/4 v4, 0x2

    if-ne v3, v4, :cond_30

    move-object/from16 v13, p0

    invoke-virtual {v13, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v3

    move v7, v2

    move-object v2, v3

    move v3, v11

    move-object/from16 v4, p2

    move v5, v14

    move/from16 v6, p4

    move-object/from16 v24, v1

    move v1, v7

    move-object v7, v8

    move-object/from16 v8, p6

    invoke-static/range {v2 .. v8}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->s(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;I[BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    :cond_2f
    move-object v7, v13

    goto/16 :goto_31

    :cond_30
    move-object/from16 v24, v1

    move v1, v2

    goto/16 :goto_21

    :pswitch_12
    move-object/from16 v10, p2

    move-object/from16 v16, p3

    move/from16 v9, p4

    move-object v13, v1

    move v11, v2

    move/from16 v1, v18

    move-object/from16 v34, v28

    const/4 v2, 0x2

    if-ne v3, v2, :cond_3c

    const-wide/32 v2, 0x20000000

    and-long/2addr v2, v4

    cmp-long v2, v2, v26

    if-nez v2, :cond_35

    invoke-static {v10, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-ltz v3, :cond_34

    if-nez v3, :cond_31

    move-object/from16 v5, v33

    invoke-interface {v8, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_25

    :cond_31
    move-object/from16 v5, v33

    new-instance v4, Ljava/lang/String;

    sget-object v6, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    invoke-direct {v4, v10, v2, v3, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_24
    add-int/2addr v2, v3

    :goto_25
    if-ge v2, v9, :cond_2f

    invoke-static {v10, v2, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v3

    iget v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-ne v11, v4, :cond_2f

    invoke-static {v10, v3, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-ltz v3, :cond_33

    if-nez v3, :cond_32

    invoke-interface {v8, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_25

    :cond_32
    new-instance v4, Ljava/lang/String;

    sget-object v6, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    invoke-direct {v4, v10, v2, v3, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_24

    :cond_33
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_34
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_35
    move-object/from16 v5, v33

    invoke-static {v10, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-ltz v3, :cond_3b

    if-nez v3, :cond_36

    invoke-interface {v8, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_27

    :cond_36
    add-int v4, v2, v3

    invoke-static {v10, v2, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/j6;->d([BII)Z

    move-result v6

    if-eqz v6, :cond_3a

    new-instance v6, Ljava/lang/String;

    move/from16 p3, v4

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    invoke-direct {v6, v10, v2, v3, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v8, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_26
    move/from16 v2, p3

    :goto_27
    if-ge v2, v9, :cond_2f

    invoke-static {v10, v2, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v3

    iget v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-ne v11, v4, :cond_2f

    invoke-static {v10, v3, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-ltz v3, :cond_39

    if-nez v3, :cond_37

    invoke-interface {v8, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_27

    :cond_37
    add-int v4, v2, v3

    invoke-static {v10, v2, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/j6;->d([BII)Z

    move-result v6

    if-eqz v6, :cond_38

    new-instance v6, Ljava/lang/String;

    move/from16 p3, v4

    sget-object v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    invoke-direct {v6, v10, v2, v3, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v8, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_26

    :cond_38
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    move-object/from16 v2, v32

    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_39
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3a
    move-object/from16 v2, v32

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3b
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3c
    move-object v7, v13

    goto/16 :goto_30

    :pswitch_13
    move-object/from16 v10, p2

    move-object/from16 v16, p3

    move/from16 v9, p4

    move-object v7, v1

    move v11, v2

    move/from16 v1, v18

    move-object/from16 v34, v28

    const/4 v2, 0x2

    if-ne v3, v2, :cond_3f

    invoke-static {v8}, LA/f;->w(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;)V

    invoke-static {v10, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    add-int/2addr v3, v2

    if-lt v2, v3, :cond_3e

    if-ne v2, v3, :cond_3d

    goto/16 :goto_31

    :cond_3d
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3e
    invoke-static {v10, v2, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->A([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    throw v21

    :cond_3f
    if-eqz v3, :cond_40

    goto/16 :goto_30

    :cond_40
    invoke-static {v8}, LA/f;->w(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;)V

    invoke-static {v10, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->A([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    throw v21

    :pswitch_14
    move-object/from16 v10, p2

    move-object/from16 v16, p3

    move/from16 v9, p4

    move-object v7, v1

    move v11, v2

    move/from16 v1, v18

    move-object/from16 v34, v28

    const/4 v2, 0x2

    if-ne v3, v2, :cond_43

    check-cast v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/x5;

    invoke-static {v10, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    add-int/2addr v3, v2

    :goto_28
    if-ge v2, v3, :cond_41

    invoke-static {v10, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->k([BI)I

    move-result v4

    invoke-virtual {v8, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/x5;->g(I)V

    add-int/lit8 v2, v2, 0x4

    goto :goto_28

    :cond_41
    if-ne v2, v3, :cond_42

    goto/16 :goto_31

    :cond_42
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_43
    const/4 v2, 0x5

    if-ne v3, v2, :cond_51

    add-int/lit8 v2, v14, 0x4

    check-cast v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/x5;

    invoke-static {v10, v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->k([BI)I

    move-result v3

    invoke-virtual {v8, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/x5;->g(I)V

    :goto_29
    if-ge v2, v9, :cond_52

    invoke-static {v10, v2, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v3

    iget v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-ne v11, v4, :cond_52

    invoke-static {v10, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->k([BI)I

    move-result v2

    invoke-virtual {v8, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/x5;->g(I)V

    add-int/lit8 v2, v3, 0x4

    goto :goto_29

    :pswitch_15
    move-object/from16 v10, p2

    move-object/from16 v16, p3

    move/from16 v9, p4

    move-object v7, v1

    move v11, v2

    move/from16 v1, v18

    move-object/from16 v34, v28

    const/4 v2, 0x2

    if-ne v3, v2, :cond_46

    check-cast v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I5;

    invoke-static {v10, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    add-int/2addr v3, v2

    :goto_2a
    if-ge v2, v3, :cond_44

    invoke-static {v10, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->E([BI)J

    move-result-wide v4

    invoke-virtual {v8, v4, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I5;->g(J)V

    add-int/lit8 v2, v2, 0x8

    goto :goto_2a

    :cond_44
    if-ne v2, v3, :cond_45

    goto/16 :goto_31

    :cond_45
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_46
    const/4 v2, 0x1

    if-ne v3, v2, :cond_51

    add-int/lit8 v2, v14, 0x8

    check-cast v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I5;

    invoke-static {v10, v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->E([BI)J

    move-result-wide v3

    invoke-virtual {v8, v3, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I5;->g(J)V

    :goto_2b
    if-ge v2, v9, :cond_52

    invoke-static {v10, v2, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v3

    iget v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-ne v11, v4, :cond_52

    invoke-static {v10, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->E([BI)J

    move-result-wide v4

    invoke-virtual {v8, v4, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I5;->g(J)V

    add-int/lit8 v2, v3, 0x8

    goto :goto_2b

    :pswitch_16
    move-object/from16 v10, p2

    move-object/from16 v16, p3

    move/from16 v9, p4

    move-object v7, v1

    move v11, v2

    move/from16 v1, v18

    move-object/from16 v34, v28

    const/4 v2, 0x2

    if-ne v3, v2, :cond_47

    invoke-static {v10, v14, v8, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->t([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    goto/16 :goto_31

    :cond_47
    if-nez v3, :cond_51

    move v2, v11

    move-object/from16 v3, p2

    move v4, v14

    move/from16 v5, p4

    move-object v6, v8

    move-object v8, v7

    move-object/from16 v7, p6

    invoke-static/range {v2 .. v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->z(I[BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    move-object v7, v8

    goto/16 :goto_31

    :pswitch_17
    move-object/from16 v10, p2

    move-object/from16 v16, p3

    move/from16 v9, p4

    move-object v7, v1

    move v11, v2

    move/from16 v1, v18

    move-object/from16 v34, v28

    const/4 v2, 0x2

    if-ne v3, v2, :cond_4a

    check-cast v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I5;

    invoke-static {v10, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    add-int/2addr v3, v2

    :goto_2c
    if-ge v2, v3, :cond_48

    invoke-static {v10, v2, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->A([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget-wide v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->b:J

    invoke-virtual {v8, v4, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I5;->g(J)V

    goto :goto_2c

    :cond_48
    if-ne v2, v3, :cond_49

    goto/16 :goto_31

    :cond_49
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4a
    if-nez v3, :cond_51

    check-cast v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I5;

    invoke-static {v10, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->A([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget-wide v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->b:J

    invoke-virtual {v8, v3, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I5;->g(J)V

    :goto_2d
    if-ge v2, v9, :cond_52

    invoke-static {v10, v2, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v3

    iget v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-ne v11, v4, :cond_52

    invoke-static {v10, v3, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->A([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget-wide v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->b:J

    invoke-virtual {v8, v3, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I5;->g(J)V

    goto :goto_2d

    :pswitch_18
    move-object/from16 v10, p2

    move-object/from16 v16, p3

    move/from16 v9, p4

    move-object v7, v1

    move v11, v2

    move/from16 v1, v18

    move-object/from16 v34, v28

    const/4 v2, 0x2

    if-ne v3, v2, :cond_4d

    check-cast v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p5;

    invoke-static {v10, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    add-int/2addr v3, v2

    :goto_2e
    if-ge v2, v3, :cond_4b

    invoke-static {v10, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->k([BI)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    invoke-virtual {v8, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p5;->e(F)V

    add-int/lit8 v2, v2, 0x4

    goto :goto_2e

    :cond_4b
    if-ne v2, v3, :cond_4c

    goto :goto_31

    :cond_4c
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4d
    const/4 v2, 0x5

    if-ne v3, v2, :cond_51

    add-int/lit8 v2, v14, 0x4

    check-cast v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p5;

    invoke-static {v10, v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->k([BI)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    invoke-virtual {v8, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p5;->e(F)V

    :goto_2f
    if-ge v2, v9, :cond_52

    invoke-static {v10, v2, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v3

    iget v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-ne v11, v4, :cond_52

    invoke-static {v10, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->k([BI)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-virtual {v8, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p5;->e(F)V

    add-int/lit8 v2, v3, 0x4

    goto :goto_2f

    :pswitch_19
    move-object/from16 v10, p2

    move-object/from16 v16, p3

    move/from16 v9, p4

    move-object v7, v1

    move v11, v2

    move/from16 v1, v18

    move-object/from16 v34, v28

    const/4 v2, 0x2

    if-ne v3, v2, :cond_50

    invoke-static {v8}, LA/f;->w(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;)V

    invoke-static {v10, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    add-int/2addr v3, v2

    if-lt v2, v3, :cond_4f

    if-ne v2, v3, :cond_4e

    goto :goto_31

    :cond_4e
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4f
    invoke-static {v10, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->E([BI)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    throw v21

    :cond_50
    const/4 v2, 0x1

    if-eq v3, v2, :cond_54

    :cond_51
    :goto_30
    move v2, v14

    :cond_52
    :goto_31
    if-eq v2, v14, :cond_53

    move v3, v1

    move-object v1, v7

    move/from16 v18, v11

    move v4, v15

    move/from16 v17, v29

    move/from16 v16, v30

    move-object/from16 v8, v31

    const/4 v15, 0x1

    :goto_32
    move/from16 v11, p5

    move-object/from16 v35, v10

    move v10, v9

    move-object/from16 v9, v35

    goto/16 :goto_0

    :cond_53
    move-object v6, v0

    move v4, v2

    move/from16 v17, v15

    move/from16 v0, p5

    move v15, v1

    move-object v1, v7

    goto/16 :goto_42

    :cond_54
    invoke-static {v8}, LA/f;->w(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;)V

    invoke-static {v10, v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->E([BI)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    throw v21

    :cond_55
    move-object/from16 v16, p3

    move-object/from16 v32, v7

    move-wide v7, v8

    move-object v5, v10

    move-object/from16 v31, v11

    move/from16 v1, v18

    move-object/from16 v34, v28

    move-object/from16 v10, p2

    move/from16 v9, p4

    move v11, v2

    const/16 v2, 0x32

    if-ne v6, v2, :cond_61

    const/4 v2, 0x2

    if-ne v3, v2, :cond_60

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    const/4 v3, 0x3

    div-int/lit8 v5, v15, 0x3

    add-int/2addr v5, v5

    aget-object v3, v16, v5

    invoke-virtual {v2, v0, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;

    invoke-virtual {v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;->e()Z

    move-result v5

    if-nez v5, :cond_56

    invoke-static {}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;->a()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;

    move-result-object v5

    invoke-virtual {v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;->b()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;

    move-result-object v5

    invoke-static {v5, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;->c(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;

    invoke-virtual {v2, v0, v7, v8, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v4, v5

    :cond_56
    check-cast v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;->c()LI0/a;

    move-result-object v8

    move-object v7, v4

    check-cast v7, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;

    invoke-static {v10, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-ltz v3, :cond_5f

    sub-int v4, v9, v2

    if-gt v3, v4, :cond_5f

    add-int v13, v2, v3

    iget-object v3, v8, LI0/a;->J:Ljava/lang/Object;

    iget-object v6, v8, LI0/a;->L:Ljava/lang/Object;

    move-object v5, v3

    move-object v4, v6

    :goto_33
    if-ge v2, v13, :cond_5c

    move-object/from16 p3, v4

    const/4 v3, 0x1

    add-int/lit8 v4, v2, 0x1

    aget-byte v2, v10, v2

    if-gez v2, :cond_57

    invoke-static {v2, v10, v4, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->y(I[BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    const/16 v17, 0x3

    move/from16 v35, v4

    move v4, v2

    move/from16 v2, v35

    goto :goto_34

    :cond_57
    const/16 v17, 0x3

    :goto_34
    ushr-int/lit8 v3, v2, 0x3

    move-object/from16 v17, v5

    and-int/lit8 v5, v2, 0x7

    move-object/from16 v18, v7

    const/4 v7, 0x1

    if-eq v3, v7, :cond_5b

    const/4 v7, 0x2

    if-eq v3, v7, :cond_58

    move-object/from16 v0, v17

    move-object/from16 v17, v6

    move-object/from16 v6, p3

    move-object/from16 v35, v18

    move/from16 v18, v1

    move-object/from16 v1, v35

    goto/16 :goto_37

    :cond_58
    iget-object v3, v8, LI0/a;->K:Ljava/lang/Object;

    check-cast v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;->a()I

    move-result v3

    if-ne v5, v3, :cond_59

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    iget-object v2, v8, LI0/a;->K:Ljava/lang/Object;

    move-object v5, v2

    check-cast v5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;

    move-object/from16 v2, p2

    move v3, v4

    move/from16 v4, p4

    move-object/from16 v0, v17

    move-object/from16 v17, v6

    move-object v6, v7

    move-object/from16 v35, v18

    move/from16 v18, v1

    move-object/from16 v1, v35

    move-object/from16 v7, p6

    invoke-static/range {v2 .. v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->t([BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget-object v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->c:Ljava/lang/Object;

    move-object v5, v0

    :goto_35
    move-object v7, v1

    :goto_36
    move-object/from16 v6, v17

    move/from16 v1, v18

    move-object/from16 v0, p1

    goto :goto_33

    :cond_59
    move-object/from16 v0, v17

    move-object/from16 v17, v6

    move-object/from16 v35, v18

    move/from16 v18, v1

    move-object/from16 v1, v35

    :cond_5a
    move-object/from16 v6, p3

    goto :goto_37

    :cond_5b
    move-object/from16 v0, v17

    move-object/from16 v17, v6

    move-object/from16 v35, v18

    move/from16 v18, v1

    move-object/from16 v1, v35

    iget-object v3, v8, LI0/a;->I:Ljava/lang/Object;

    check-cast v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;->a()I

    move-result v3

    if-ne v5, v3, :cond_5a

    iget-object v0, v8, LI0/a;->I:Ljava/lang/Object;

    move-object v5, v0

    check-cast v5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;

    const/4 v6, 0x0

    move-object/from16 v2, p2

    move v3, v4

    move-object/from16 v0, p3

    move/from16 v4, p4

    move-object/from16 v7, p6

    invoke-static/range {v2 .. v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->t([BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget-object v5, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->c:Ljava/lang/Object;

    move-object v4, v0

    goto :goto_35

    :goto_37
    invoke-static {v2, v10, v4, v9, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->D(I[BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    move-object v5, v0

    move-object v7, v1

    move-object v4, v6

    goto :goto_36

    :cond_5c
    move/from16 v18, v1

    move-object v6, v4

    move-object v0, v5

    move-object v1, v7

    if-ne v2, v13, :cond_5e

    invoke-virtual {v1, v0, v6}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v1, p0

    if-eq v13, v14, :cond_5d

    move-object/from16 v0, p1

    move v2, v13

    move v4, v15

    move/from16 v3, v18

    move/from16 v17, v29

    move/from16 v16, v30

    move-object/from16 v8, v31

    const/4 v15, 0x1

    move/from16 v18, v11

    goto/16 :goto_32

    :cond_5d
    move-object/from16 v6, p1

    move/from16 v0, p5

    move v4, v13

    goto/16 :goto_e

    :cond_5e
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    move-object/from16 v1, v34

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5f
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_60
    move/from16 v18, v1

    move-object/from16 v1, v34

    :goto_38
    move-object/from16 v6, p1

    move/from16 v0, p5

    move-object/from16 v34, v1

    move v4, v14

    move/from16 v17, v15

    move/from16 v15, v18

    move-object/from16 v1, p0

    goto/16 :goto_42

    :cond_61
    move/from16 v18, v1

    move-object/from16 v1, v34

    const/4 v0, 0x2

    add-int/lit8 v2, v15, 0x2

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->m:Lsun/misc/Unsafe;

    aget v2, v19, v2

    const v13, 0xfffff

    and-int/2addr v2, v13

    move/from16 p3, v14

    int-to-long v13, v2

    packed-switch v6, :pswitch_data_2

    move-object/from16 v6, p1

    move/from16 v2, p3

    move-object/from16 v34, v1

    move/from16 v17, v15

    move/from16 v15, v18

    move-object/from16 v1, p0

    goto/16 :goto_40

    :pswitch_1a
    const/4 v0, 0x3

    if-ne v3, v0, :cond_62

    and-int/lit8 v0, v11, -0x8

    or-int/lit8 v7, v0, 0x4

    move-object/from16 v13, p0

    move-object/from16 v0, p1

    move/from16 v14, v18

    invoke-virtual {v13, v14, v15, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->F(IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v13, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v3

    move-object v2, v8

    move-object/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v34, v1

    move-object v1, v8

    move-object/from16 v8, p6

    invoke-static/range {v2 .. v8}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->B(Ljava/lang/Object;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;[BIIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    invoke-virtual {v13, v0, v14, v1, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->n(Ljava/lang/Object;ILjava/lang/Object;I)V

    move-object v6, v0

    move v3, v2

    move-object v1, v13

    move/from16 v17, v15

    move/from16 v2, p3

    move v15, v14

    goto/16 :goto_41

    :cond_62
    move-object/from16 v34, v1

    move-object/from16 v1, p0

    move-object/from16 v6, p1

    move/from16 v2, p3

    move/from16 v17, v15

    move/from16 v15, v18

    goto/16 :goto_40

    :pswitch_1b
    move-object/from16 v6, p1

    move-object/from16 v34, v1

    move/from16 v5, v18

    move-object/from16 v1, p0

    if-nez v3, :cond_63

    move/from16 v4, p3

    invoke-static {v10, v4, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->A([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    move/from16 p3, v2

    iget-wide v2, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->b:J

    invoke-static {v2, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->l(J)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v6, v7, v8, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v0, v6, v13, v14, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :goto_39
    move/from16 v3, p3

    :goto_3a
    move v2, v4

    move/from16 v17, v15

    move v15, v5

    goto/16 :goto_41

    :cond_63
    move/from16 v2, p3

    :goto_3b
    move/from16 v17, v15

    move v15, v5

    goto/16 :goto_40

    :pswitch_1c
    move-object/from16 v6, p1

    move/from16 v4, p3

    move-object/from16 v34, v1

    move/from16 v5, v18

    move-object/from16 v1, p0

    if-nez v3, :cond_64

    invoke-static {v10, v4, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    invoke-static {v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->g(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v6, v7, v8, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v0, v6, v13, v14, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move v3, v2

    goto :goto_3a

    :cond_64
    move v2, v4

    goto :goto_3b

    :pswitch_1d
    move-object/from16 v6, p1

    move/from16 v4, p3

    move-object/from16 v34, v1

    move/from16 v5, v18

    move-object/from16 v1, p0

    if-nez v3, :cond_64

    invoke-static {v10, v4, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    iget v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    move/from16 p3, v2

    invoke-virtual {v1, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->C(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/y5;

    move-result-object v2

    if-eqz v2, :cond_66

    invoke-interface {v2, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/y5;->a(I)Z

    move-result v2

    if-eqz v2, :cond_65

    goto :goto_3c

    :cond_65
    invoke-static/range {p1 .. p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->v(Ljava/lang/Object;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    move-result-object v0

    int-to-long v2, v3

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v11, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->c(ILjava/lang/Object;)V

    goto :goto_39

    :cond_66
    :goto_3c
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v6, v7, v8, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v0, v6, v13, v14, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_39

    :pswitch_1e
    move-object/from16 v6, p1

    move/from16 v4, p3

    move-object/from16 v34, v1

    move/from16 v5, v18

    const/4 v2, 0x2

    move-object/from16 v1, p0

    if-ne v3, v2, :cond_64

    invoke-static {v10, v4, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->b([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v3

    iget-object v2, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->c:Ljava/lang/Object;

    invoke-virtual {v0, v6, v7, v8, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v0, v6, v13, v14, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_3a

    :pswitch_1f
    move-object/from16 v6, p1

    move/from16 v4, p3

    move-object/from16 v34, v1

    move/from16 v5, v18

    const/4 v0, 0x2

    move-object/from16 v1, p0

    if-ne v3, v0, :cond_64

    invoke-virtual {v1, v5, v15, v6}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->F(IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->D(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;

    move-result-object v3

    move-object v2, v0

    move v8, v4

    move-object/from16 v4, p2

    move v13, v5

    move v5, v8

    move-object v14, v6

    move/from16 v6, p4

    move-object/from16 v7, p6

    invoke-static/range {v2 .. v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->C(Ljava/lang/Object;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;[BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    invoke-virtual {v1, v14, v13, v0, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->n(Ljava/lang/Object;ILjava/lang/Object;I)V

    move v3, v2

    move v2, v8

    move-object v6, v14

    move/from16 v17, v15

    move v15, v13

    goto/16 :goto_41

    :pswitch_20
    move-object/from16 v6, p1

    move/from16 v2, p3

    move-object/from16 v34, v1

    move/from16 v17, v15

    move/from16 v15, v18

    const/4 v9, 0x2

    move-object/from16 v1, p0

    if-ne v3, v9, :cond_6b

    invoke-static {v10, v2, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v3

    iget v9, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    if-nez v9, :cond_67

    invoke-virtual {v0, v6, v7, v8, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_3e

    :cond_67
    and-int v4, v4, v25

    add-int v5, v3, v9

    if-eqz v4, :cond_69

    invoke-static {v10, v3, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/j6;->d([BII)Z

    move-result v4

    if-eqz v4, :cond_68

    goto :goto_3d

    :cond_68
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    move-object/from16 v2, v32

    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_69
    :goto_3d
    new-instance v4, Ljava/lang/String;

    move/from16 p3, v5

    sget-object v5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D5;->a:Ljava/nio/charset/Charset;

    invoke-direct {v4, v10, v3, v9, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v0, v6, v7, v8, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move/from16 v3, p3

    :goto_3e
    invoke-virtual {v0, v6, v13, v14, v15}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_41

    :pswitch_21
    move-object/from16 v6, p1

    move/from16 v2, p3

    move-object/from16 v34, v1

    move/from16 v17, v15

    move/from16 v15, v18

    move-object/from16 v1, p0

    if-nez v3, :cond_6b

    invoke-static {v10, v2, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->A([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v3

    iget-wide v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->b:J

    cmp-long v4, v4, v26

    if-eqz v4, :cond_6a

    const/4 v4, 0x1

    goto :goto_3f

    :cond_6a
    move/from16 v4, v22

    :goto_3f
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v6, v7, v8, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v0, v6, v13, v14, v15}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_41

    :pswitch_22
    move-object/from16 v6, p1

    move/from16 v2, p3

    move-object/from16 v34, v1

    move/from16 v17, v15

    move/from16 v15, v18

    const/4 v4, 0x5

    move-object/from16 v1, p0

    if-ne v3, v4, :cond_6b

    add-int/lit8 v3, v2, 0x4

    invoke-static {v10, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->k([BI)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v6, v7, v8, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v0, v6, v13, v14, v15}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_41

    :pswitch_23
    move-object/from16 v6, p1

    move/from16 v2, p3

    move-object/from16 v34, v1

    move/from16 v17, v15

    move/from16 v15, v18

    const/4 v4, 0x1

    move-object/from16 v1, p0

    if-ne v3, v4, :cond_6b

    add-int/lit8 v3, v2, 0x8

    invoke-static {v10, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->E([BI)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v0, v6, v7, v8, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v0, v6, v13, v14, v15}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_41

    :pswitch_24
    move-object/from16 v6, p1

    move/from16 v2, p3

    move-object/from16 v34, v1

    move/from16 v17, v15

    move/from16 v15, v18

    move-object/from16 v1, p0

    if-nez v3, :cond_6b

    invoke-static {v10, v2, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v3

    iget v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v6, v7, v8, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v0, v6, v13, v14, v15}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_41

    :pswitch_25
    move-object/from16 v6, p1

    move/from16 v2, p3

    move-object/from16 v34, v1

    move/from16 v17, v15

    move/from16 v15, v18

    move-object/from16 v1, p0

    if-nez v3, :cond_6b

    invoke-static {v10, v2, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->A([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v3

    iget-wide v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->b:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v0, v6, v7, v8, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v0, v6, v13, v14, v15}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_41

    :pswitch_26
    move-object/from16 v6, p1

    move/from16 v2, p3

    move-object/from16 v34, v1

    move/from16 v17, v15

    move/from16 v15, v18

    const/4 v4, 0x5

    move-object/from16 v1, p0

    if-ne v3, v4, :cond_6b

    add-int/lit8 v3, v2, 0x4

    invoke-static {v10, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->k([BI)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v0, v6, v7, v8, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v0, v6, v13, v14, v15}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_41

    :pswitch_27
    move-object/from16 v6, p1

    move/from16 v2, p3

    move-object/from16 v34, v1

    move/from16 v17, v15

    move/from16 v15, v18

    const/4 v4, 0x1

    move-object/from16 v1, p0

    if-ne v3, v4, :cond_6b

    add-int/lit8 v3, v2, 0x8

    invoke-static {v10, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->E([BI)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-virtual {v0, v6, v7, v8, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v0, v6, v13, v14, v15}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_41

    :cond_6b
    :goto_40
    move v3, v2

    :goto_41
    if-eq v3, v2, :cond_6c

    move v2, v3

    move-object v0, v6

    move-object v9, v10

    move/from16 v18, v11

    move v3, v15

    move/from16 v4, v17

    move/from16 v17, v29

    move/from16 v16, v30

    move-object/from16 v8, v31

    const/4 v15, 0x1

    move/from16 v10, p4

    move/from16 v11, p5

    goto/16 :goto_0

    :cond_6c
    move/from16 v0, p5

    move v4, v3

    :goto_42
    if-ne v11, v0, :cond_6d

    if-eqz v0, :cond_6d

    move v2, v4

    move-object v8, v6

    :goto_43
    move/from16 v4, v29

    move/from16 v3, v30

    const v5, 0xfffff

    goto/16 :goto_45

    :cond_6d
    iget-boolean v2, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->f:Z

    if-eqz v2, :cond_6e

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S5;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S5;

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;

    iget-object v3, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->d:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;

    if-eq v3, v2, :cond_6e

    iget-object v2, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->e:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;

    invoke-virtual {v3, v2, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;->a(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/v5;

    invoke-static/range {p1 .. p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->v(Ljava/lang/Object;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    move-result-object v7

    move v2, v11

    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object v8, v6

    move-object v6, v7

    move-object/from16 v7, p6

    invoke-static/range {v2 .. v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->w(I[BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    goto :goto_44

    :cond_6e
    move-object v8, v6

    invoke-static/range {p1 .. p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->v(Ljava/lang/Object;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    move-result-object v6

    move v2, v11

    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 v7, p6

    invoke-static/range {v2 .. v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->w(I[BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v2

    :goto_44
    move-object v9, v10

    move/from16 v18, v11

    move v3, v15

    move/from16 v4, v17

    move/from16 v17, v29

    move/from16 v16, v30

    const/4 v15, 0x1

    move/from16 v10, p4

    move v11, v0

    move-object v0, v8

    move-object/from16 v8, v31

    goto/16 :goto_0

    :cond_6f
    move-object/from16 v24, v6

    move-object/from16 v34, v7

    move-object/from16 v31, v8

    move-object/from16 v19, v13

    move/from16 v30, v16

    move/from16 v29, v17

    move-object v8, v0

    move-object/from16 v16, v5

    move v0, v11

    move/from16 v11, v18

    goto :goto_43

    :goto_45
    if-eq v3, v5, :cond_70

    int-to-long v5, v3

    move-object/from16 v3, v31

    invoke-virtual {v3, v8, v5, v6, v4}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_70
    iget v3, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->h:I

    move-object/from16 v4, v21

    :goto_46
    iget v5, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->i:I

    if-ge v3, v5, :cond_74

    iget-object v5, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->g:[I

    aget v5, v5, v3

    aget v6, v19, v5

    invoke-virtual {v1, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->A(I)I

    move-result v7

    const v9, 0xfffff

    and-int/2addr v7, v9

    int-to-long v12, v7

    invoke-static {v12, v13, v8}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h6;->i(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_73

    invoke-virtual {v1, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->C(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/y5;

    move-result-object v10

    if-eqz v10, :cond_73

    check-cast v7, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;

    const/4 v12, 0x3

    div-int/2addr v5, v12

    add-int/2addr v5, v5

    aget-object v5, v16, v5

    check-cast v5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;

    invoke-virtual {v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;->c()LI0/a;

    move-result-object v5

    invoke-virtual {v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_71
    :goto_47
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_73

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-interface {v10, v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/y5;->a(I)Z

    move-result v13

    if-nez v13, :cond_71

    if-nez v4, :cond_72

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {p1 .. p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;->d(Ljava/lang/Object;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    move-result-object v4

    :cond_72
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    invoke-static {v5, v13, v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;->b(LI0/a;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v13

    sget-object v14, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g5;

    new-array v14, v13, [B

    new-instance v15, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;

    invoke-direct {v15, v14, v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;-><init>([BI)V

    :try_start_0
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    invoke-static {v15, v5, v13, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;->d(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;LI0/a;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-static {v15, v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->c(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;[B)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g5;

    move-result-object v12

    const/4 v13, 0x3

    shl-int/lit8 v14, v6, 0x3

    const/4 v15, 0x2

    or-int/2addr v14, v15

    invoke-virtual {v4, v14, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->c(ILjava/lang/Object;)V

    invoke-interface {v7}, Ljava/util/Iterator;->remove()V

    goto :goto_47

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :cond_73
    const/4 v13, 0x3

    const/4 v15, 0x2

    const/4 v5, 0x1

    add-int/2addr v3, v5

    goto/16 :goto_46

    :cond_74
    if-eqz v4, :cond_75

    move-object v3, v8

    check-cast v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    iput-object v4, v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->zbc:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    :cond_75
    if-nez v0, :cond_77

    move/from16 v3, p4

    if-ne v2, v3, :cond_76

    goto :goto_48

    :cond_76
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    move-object/from16 v4, v34

    invoke-direct {v0, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_77
    move/from16 v3, p4

    move-object/from16 v4, v34

    if-gt v2, v3, :cond_78

    if-ne v11, v0, :cond_78

    :goto_48
    return v2

    :cond_78
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    invoke-direct {v0, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_79
    move-object v8, v0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Mutating immutable message: "

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_9
        :pswitch_2
        :pswitch_7
        :pswitch_8
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x12
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_16
        :pswitch_f
        :pswitch_14
        :pswitch_15
        :pswitch_e
        :pswitch_d
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_16
        :pswitch_f
        :pswitch_14
        :pswitch_15
        :pswitch_e
        :pswitch_d
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x33
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_24
        :pswitch_1d
        :pswitch_22
        :pswitch_23
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
    .end packed-switch
.end method

.method public final y(II)I
    .locals 6

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P5;->a:[I

    array-length v1, v0

    div-int/lit8 v1, v1, 0x3

    const/4 v2, -0x1

    add-int/2addr v1, v2

    :goto_0
    if-gt p2, v1, :cond_2

    add-int v3, v1, p2

    ushr-int/lit8 v3, v3, 0x1

    mul-int/lit8 v4, v3, 0x3

    aget v5, v0, v4

    if-ne p1, v5, :cond_0

    return v4

    :cond_0
    if-ge p1, v5, :cond_1

    add-int/lit8 v1, v3, -0x1

    goto :goto_0

    :cond_1
    add-int/lit8 p2, v3, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method
