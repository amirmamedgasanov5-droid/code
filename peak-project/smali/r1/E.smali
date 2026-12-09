.class public final Lr1/E;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lr1/b;


# instance fields
.field public final a:LC1/o;

.field public final b:J

.field public final c:Lv1/y;

.field public final d:Lv1/u;

.field public final e:Lv1/v;

.field public final f:Lv1/n;

.field public final g:Ljava/lang/String;

.field public final h:J

.field public final i:LC1/a;

.field public final j:LC1/p;

.field public final k:Ly1/b;

.field public final l:J

.field public final m:LC1/l;

.field public final n:LO0/O;

.field public final o:LQ0/c;


# direct methods
.method public constructor <init>(JJLv1/y;Lv1/u;Lv1/v;Lv1/n;Ljava/lang/String;JLC1/a;LC1/p;Ly1/b;JLC1/l;LO0/O;I)V
    .locals 23

    move/from16 v0, p19

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    .line 19
    sget-wide v1, LO0/u;->g:J

    move-wide v4, v1

    goto :goto_0

    :cond_0
    move-wide/from16 v4, p1

    :goto_0
    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_1

    .line 20
    sget-wide v1, LD1/o;->c:J

    move-wide v6, v1

    goto :goto_1

    :cond_1
    move-wide/from16 v6, p3

    :goto_1
    and-int/lit8 v1, v0, 0x4

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    move-object v8, v2

    goto :goto_2

    :cond_2
    move-object/from16 v8, p5

    :goto_2
    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_3

    move-object v9, v2

    goto :goto_3

    :cond_3
    move-object/from16 v9, p6

    :goto_3
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_4

    move-object v10, v2

    goto :goto_4

    :cond_4
    move-object/from16 v10, p7

    :goto_4
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_5

    move-object v11, v2

    goto :goto_5

    :cond_5
    move-object/from16 v11, p8

    :goto_5
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_6

    move-object v12, v2

    goto :goto_6

    :cond_6
    move-object/from16 v12, p9

    :goto_6
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_7

    .line 21
    sget-wide v13, LD1/o;->c:J

    goto :goto_7

    :cond_7
    move-wide/from16 v13, p10

    :goto_7
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_8

    move-object v15, v2

    goto :goto_8

    :cond_8
    move-object/from16 v15, p12

    :goto_8
    and-int/lit16 v1, v0, 0x200

    if-eqz v1, :cond_9

    move-object/from16 v16, v2

    goto :goto_9

    :cond_9
    move-object/from16 v16, p13

    :goto_9
    and-int/lit16 v1, v0, 0x400

    if-eqz v1, :cond_a

    move-object/from16 v17, v2

    goto :goto_a

    :cond_a
    move-object/from16 v17, p14

    :goto_a
    and-int/lit16 v1, v0, 0x800

    if-eqz v1, :cond_b

    .line 22
    sget-wide v18, LO0/u;->g:J

    goto :goto_b

    :cond_b
    move-wide/from16 v18, p15

    :goto_b
    and-int/lit16 v1, v0, 0x1000

    if-eqz v1, :cond_c

    move-object/from16 v20, v2

    goto :goto_c

    :cond_c
    move-object/from16 v20, p17

    :goto_c
    and-int/lit16 v0, v0, 0x2000

    if-eqz v0, :cond_d

    move-object/from16 v21, v2

    goto :goto_d

    :cond_d
    move-object/from16 v21, p18

    :goto_d
    const/16 v22, 0x0

    move-object/from16 v3, p0

    .line 23
    invoke-direct/range {v3 .. v22}, Lr1/E;-><init>(JJLv1/y;Lv1/u;Lv1/v;Lv1/n;Ljava/lang/String;JLC1/a;LC1/p;Ly1/b;JLC1/l;LO0/O;LQ0/c;)V

    return-void
.end method

.method public constructor <init>(JJLv1/y;Lv1/u;Lv1/v;Lv1/n;Ljava/lang/String;JLC1/a;LC1/p;Ly1/b;JLC1/l;LO0/O;LQ0/c;)V
    .locals 22

    move-wide/from16 v0, p1

    const-wide/16 v2, 0x10

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 1
    new-instance v2, LC1/c;

    invoke-direct {v2, v0, v1}, LC1/c;-><init>(J)V

    :goto_0
    move-object v4, v2

    goto :goto_1

    :cond_0
    sget-object v2, LC1/n;->a:LC1/n;

    goto :goto_0

    :goto_1
    move-object/from16 v3, p0

    move-wide/from16 v5, p3

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    move-wide/from16 v12, p10

    move-object/from16 v14, p12

    move-object/from16 v15, p13

    move-object/from16 v16, p14

    move-wide/from16 v17, p15

    move-object/from16 v19, p17

    move-object/from16 v20, p18

    move-object/from16 v21, p19

    .line 2
    invoke-direct/range {v3 .. v21}, Lr1/E;-><init>(LC1/o;JLv1/y;Lv1/u;Lv1/v;Lv1/n;Ljava/lang/String;JLC1/a;LC1/p;Ly1/b;JLC1/l;LO0/O;LQ0/c;)V

    return-void
.end method

.method public constructor <init>(LC1/o;JLv1/y;Lv1/u;Lv1/v;Lv1/n;Ljava/lang/String;JLC1/a;LC1/p;Ly1/b;JLC1/l;LO0/O;LQ0/c;)V
    .locals 3

    move-object v0, p0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    .line 4
    iput-object v1, v0, Lr1/E;->a:LC1/o;

    move-wide v1, p2

    .line 5
    iput-wide v1, v0, Lr1/E;->b:J

    move-object v1, p4

    .line 6
    iput-object v1, v0, Lr1/E;->c:Lv1/y;

    move-object v1, p5

    .line 7
    iput-object v1, v0, Lr1/E;->d:Lv1/u;

    move-object v1, p6

    .line 8
    iput-object v1, v0, Lr1/E;->e:Lv1/v;

    move-object v1, p7

    .line 9
    iput-object v1, v0, Lr1/E;->f:Lv1/n;

    move-object v1, p8

    .line 10
    iput-object v1, v0, Lr1/E;->g:Ljava/lang/String;

    move-wide v1, p9

    .line 11
    iput-wide v1, v0, Lr1/E;->h:J

    move-object v1, p11

    .line 12
    iput-object v1, v0, Lr1/E;->i:LC1/a;

    move-object v1, p12

    .line 13
    iput-object v1, v0, Lr1/E;->j:LC1/p;

    move-object/from16 v1, p13

    .line 14
    iput-object v1, v0, Lr1/E;->k:Ly1/b;

    move-wide/from16 v1, p14

    .line 15
    iput-wide v1, v0, Lr1/E;->l:J

    move-object/from16 v1, p16

    .line 16
    iput-object v1, v0, Lr1/E;->m:LC1/l;

    move-object/from16 v1, p17

    .line 17
    iput-object v1, v0, Lr1/E;->n:LO0/O;

    move-object/from16 v1, p18

    .line 18
    iput-object v1, v0, Lr1/E;->o:LQ0/c;

    return-void
.end method


# virtual methods
.method public final a(Lr1/E;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    iget-wide v1, p1, Lr1/E;->b:J

    iget-wide v3, p0, Lr1/E;->b:J

    invoke-static {v3, v4, v1, v2}, LD1/o;->a(JJ)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    iget-object v1, p0, Lr1/E;->c:Lv1/y;

    iget-object v3, p1, Lr1/E;->c:Lv1/y;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lr1/E;->d:Lv1/u;

    iget-object v3, p1, Lr1/E;->d:Lv1/u;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lr1/E;->e:Lv1/v;

    iget-object v3, p1, Lr1/E;->e:Lv1/v;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lr1/E;->f:Lv1/n;

    iget-object v3, p1, Lr1/E;->f:Lv1/n;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lr1/E;->g:Ljava/lang/String;

    iget-object v3, p1, Lr1/E;->g:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-wide v3, p0, Lr1/E;->h:J

    iget-wide v5, p1, Lr1/E;->h:J

    invoke-static {v3, v4, v5, v6}, LD1/o;->a(JJ)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lr1/E;->i:LC1/a;

    iget-object v3, p1, Lr1/E;->i:LC1/a;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lr1/E;->j:LC1/p;

    iget-object v3, p1, Lr1/E;->j:LC1/p;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    return v2

    :cond_9
    iget-object v1, p0, Lr1/E;->k:Ly1/b;

    iget-object v3, p1, Lr1/E;->k:Ly1/b;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    return v2

    :cond_a
    iget-wide v3, p0, Lr1/E;->l:J

    iget-wide v5, p1, Lr1/E;->l:J

    invoke-static {v3, v4, v5, v6}, LO0/u;->c(JJ)Z

    move-result p1

    if-nez p1, :cond_b

    return v2

    :cond_b
    const/4 p1, 0x0

    invoke-static {p1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    return v2

    :cond_c
    return v0
.end method

.method public final b(Lr1/E;)Z
    .locals 3

    iget-object v0, p1, Lr1/E;->a:LC1/o;

    iget-object v1, p0, Lr1/E;->a:LC1/o;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lr1/E;->m:LC1/l;

    iget-object v2, p1, Lr1/E;->m:LC1/l;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    iget-object v0, p0, Lr1/E;->n:LO0/O;

    iget-object v2, p1, Lr1/E;->n:LO0/O;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    :cond_2
    iget-object v0, p0, Lr1/E;->o:LQ0/c;

    iget-object p1, p1, Lr1/E;->o:LQ0/c;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    return v1

    :cond_3
    const/4 p1, 0x1

    return p1
.end method

.method public final c(Lr1/E;)Lr1/E;
    .locals 25

    move-object/from16 v0, p1

    if-nez v0, :cond_0

    return-object p0

    :cond_0
    iget-object v1, v0, Lr1/E;->a:LC1/o;

    invoke-interface {v1}, LC1/o;->a()J

    move-result-wide v2

    invoke-interface {v1}, LC1/o;->d()LO0/q;

    move-result-object v4

    invoke-interface {v1}, LC1/o;->c()F

    move-result v5

    iget-object v1, v0, Lr1/E;->m:LC1/l;

    move-object/from16 v20, v1

    iget-object v1, v0, Lr1/E;->n:LO0/O;

    move-object/from16 v21, v1

    iget-wide v6, v0, Lr1/E;->b:J

    iget-object v8, v0, Lr1/E;->c:Lv1/y;

    iget-object v9, v0, Lr1/E;->d:Lv1/u;

    iget-object v10, v0, Lr1/E;->e:Lv1/v;

    iget-object v11, v0, Lr1/E;->f:Lv1/n;

    iget-object v12, v0, Lr1/E;->g:Ljava/lang/String;

    iget-wide v13, v0, Lr1/E;->h:J

    iget-object v15, v0, Lr1/E;->i:LC1/a;

    iget-object v1, v0, Lr1/E;->j:LC1/p;

    move-object/from16 v16, v1

    iget-object v1, v0, Lr1/E;->k:Ly1/b;

    move-object/from16 v17, v1

    move-wide/from16 v23, v2

    iget-wide v1, v0, Lr1/E;->l:J

    move-wide/from16 v18, v1

    iget-object v0, v0, Lr1/E;->o:LQ0/c;

    move-object/from16 v22, v0

    move-object/from16 v1, p0

    move-wide/from16 v2, v23

    invoke-static/range {v1 .. v22}, Lr1/F;->a(Lr1/E;JLO0/q;FJLv1/y;Lv1/u;Lv1/v;Lv1/n;Ljava/lang/String;JLC1/a;LC1/p;Ly1/b;JLC1/l;LO0/O;LQ0/c;)Lr1/E;

    move-result-object v0

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lr1/E;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lr1/E;

    invoke-virtual {p0, p1}, Lr1/E;->a(Lr1/E;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0, p1}, Lr1/E;->b(Lr1/E;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    return v0
.end method

.method public final hashCode()I
    .locals 7

    iget-object v0, p0, Lr1/E;->a:LC1/o;

    invoke-interface {v0}, LC1/o;->a()J

    move-result-wide v1

    sget v3, LO0/u;->h:I

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    const/16 v2, 0x1f

    mul-int/2addr v1, v2

    invoke-interface {v0}, LC1/o;->d()LO0/q;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_0

    :cond_0
    move v3, v4

    :goto_0
    add-int/2addr v1, v3

    mul-int/2addr v1, v2

    invoke-interface {v0}, LC1/o;->c()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    add-int/2addr v0, v1

    mul-int/2addr v0, v2

    sget-object v1, LD1/o;->b:[LD1/p;

    iget-wide v5, p0, Lr1/E;->b:J

    invoke-static {v0, v2, v5, v6}, LA/f;->c(IIJ)I

    move-result v0

    iget-object v1, p0, Lr1/E;->c:Lv1/y;

    if-eqz v1, :cond_1

    iget v1, v1, Lv1/y;->I:I

    goto :goto_1

    :cond_1
    move v1, v4

    :goto_1
    add-int/2addr v0, v1

    mul-int/2addr v0, v2

    iget-object v1, p0, Lr1/E;->d:Lv1/u;

    if-eqz v1, :cond_2

    iget v1, v1, Lv1/u;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    goto :goto_2

    :cond_2
    move v1, v4

    :goto_2
    add-int/2addr v0, v1

    mul-int/2addr v0, v2

    iget-object v1, p0, Lr1/E;->e:Lv1/v;

    if-eqz v1, :cond_3

    iget v1, v1, Lv1/v;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    goto :goto_3

    :cond_3
    move v1, v4

    :goto_3
    add-int/2addr v0, v1

    mul-int/2addr v0, v2

    iget-object v1, p0, Lr1/E;->f:Lv1/n;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_4

    :cond_4
    move v1, v4

    :goto_4
    add-int/2addr v0, v1

    mul-int/2addr v0, v2

    iget-object v1, p0, Lr1/E;->g:Ljava/lang/String;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    goto :goto_5

    :cond_5
    move v1, v4

    :goto_5
    add-int/2addr v0, v1

    mul-int/2addr v0, v2

    iget-wide v5, p0, Lr1/E;->h:J

    invoke-static {v0, v2, v5, v6}, LA/f;->c(IIJ)I

    move-result v0

    iget-object v1, p0, Lr1/E;->i:LC1/a;

    if-eqz v1, :cond_6

    iget v1, v1, LC1/a;->a:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    goto :goto_6

    :cond_6
    move v1, v4

    :goto_6
    add-int/2addr v0, v1

    mul-int/2addr v0, v2

    iget-object v1, p0, Lr1/E;->j:LC1/p;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, LC1/p;->hashCode()I

    move-result v1

    goto :goto_7

    :cond_7
    move v1, v4

    :goto_7
    add-int/2addr v0, v1

    mul-int/2addr v0, v2

    iget-object v1, p0, Lr1/E;->k:Ly1/b;

    if-eqz v1, :cond_8

    iget-object v1, v1, Ly1/b;->I:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_8

    :cond_8
    move v1, v4

    :goto_8
    add-int/2addr v0, v1

    mul-int/2addr v0, v2

    iget-wide v5, p0, Lr1/E;->l:J

    invoke-static {v0, v2, v5, v6}, LA/f;->c(IIJ)I

    move-result v0

    iget-object v1, p0, Lr1/E;->m:LC1/l;

    if-eqz v1, :cond_9

    iget v1, v1, LC1/l;->a:I

    goto :goto_9

    :cond_9
    move v1, v4

    :goto_9
    add-int/2addr v0, v1

    mul-int/2addr v0, v2

    iget-object v1, p0, Lr1/E;->n:LO0/O;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, LO0/O;->hashCode()I

    move-result v1

    goto :goto_a

    :cond_a
    move v1, v4

    :goto_a
    add-int/2addr v0, v1

    mul-int/lit16 v0, v0, 0x3c1

    iget-object v1, p0, Lr1/E;->o:LQ0/c;

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v4

    :cond_b
    add-int/2addr v0, v4

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SpanStyle(color="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lr1/E;->a:LC1/o;

    invoke-interface {v1}, LC1/o;->a()J

    move-result-wide v2

    invoke-static {v2, v3}, LO0/u;->i(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", brush="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, LC1/o;->d()LO0/q;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", alpha="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, LC1/o;->c()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", fontSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lr1/E;->b:J

    invoke-static {v1, v2}, LD1/o;->d(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", fontWeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr1/E;->c:Lv1/y;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", fontStyle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr1/E;->d:Lv1/u;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", fontSynthesis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr1/E;->e:Lv1/v;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", fontFamily="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr1/E;->f:Lv1/n;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", fontFeatureSettings="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr1/E;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", letterSpacing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lr1/E;->h:J

    invoke-static {v1, v2}, LD1/o;->d(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", baselineShift="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr1/E;->i:LC1/a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", textGeometricTransform="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr1/E;->j:LC1/p;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", localeList="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr1/E;->k:Ly1/b;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", background="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lr1/E;->l:J

    const-string v3, ", textDecoration="

    invoke-static {v1, v2, v0, v3}, LA/f;->u(JLjava/lang/StringBuilder;Ljava/lang/String;)V

    iget-object v1, p0, Lr1/E;->m:LC1/l;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", shadow="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr1/E;->n:LO0/O;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", platformStyle=null, drawStyle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr1/E;->o:LQ0/c;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
