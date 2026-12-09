.class public abstract Lu0/j;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final A:J

.field public static final B:J

.field public static final C:J

.field public static final D:Lv1/y;

.field public static final E:Lv1/A;

.field public static final F:J

.field public static final G:J

.field public static final H:J

.field public static final I:Lv1/y;

.field public static final J:Lv1/A;

.field public static final K:J

.field public static final L:J

.field public static final M:J

.field public static final N:Lv1/y;

.field public static final O:Lv1/A;

.field public static final P:J

.field public static final Q:J

.field public static final R:J

.field public static final S:Lv1/y;

.field public static final T:Lv1/A;

.field public static final U:J

.field public static final V:J

.field public static final W:J

.field public static final X:Lv1/y;

.field public static final Y:Lv1/A;

.field public static final Z:J

.field public static final a:Lv1/A;

.field public static final a0:J

.field public static final b:J

.field public static final b0:J

.field public static final c:J

.field public static final c0:Lv1/y;

.field public static final d:J

.field public static final d0:Lv1/A;

.field public static final e:Lv1/y;

.field public static final e0:J

.field public static final f:Lv1/A;

.field public static final f0:J

.field public static final g:J

.field public static final g0:J

.field public static final h:J

.field public static final h0:Lv1/y;

.field public static final i:J

.field public static final i0:Lv1/A;

.field public static final j:Lv1/y;

.field public static final j0:J

.field public static final k:Lv1/A;

.field public static final k0:J

.field public static final l:J

.field public static final l0:J

.field public static final m:J

.field public static final m0:Lv1/y;

.field public static final n:J

.field public static final n0:Lv1/A;

.field public static final o:Lv1/y;

.field public static final o0:J

.field public static final p:Lv1/A;

.field public static final p0:J

.field public static final q:J

.field public static final q0:J

.field public static final r:J

.field public static final r0:Lv1/y;

.field public static final s:J

.field public static final s0:Lv1/A;

.field public static final t:Lv1/y;

.field public static final t0:J

.field public static final u:Lv1/A;

.field public static final u0:J

.field public static final v:J

.field public static final v0:J

.field public static final w:J

.field public static final w0:Lv1/y;

.field public static final x:J

.field public static final y:Lv1/y;

.field public static final z:Lv1/A;


# direct methods
.method static constructor <clinit>()V
    .locals 21

    sget-object v0, Lu0/k;->a:Lv1/y;

    sget-object v0, Lv1/n;->J:Lv1/A;

    sput-object v0, Lu0/j;->a:Lv1/A;

    const-wide/high16 v1, 0x4038000000000000L    # 24.0

    invoke-static {v1, v2}, LO3/D;->a(D)J

    move-result-wide v3

    sput-wide v3, Lu0/j;->b:J

    const/16 v3, 0x10

    invoke-static {v3}, LO3/D;->b(I)J

    move-result-wide v4

    sput-wide v4, Lu0/j;->c:J

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    invoke-static {v4, v5}, LO3/D;->a(D)J

    move-result-wide v6

    sput-wide v6, Lu0/j;->d:J

    sget-object v6, Lu0/k;->b:Lv1/y;

    sput-object v6, Lu0/j;->e:Lv1/y;

    sput-object v0, Lu0/j;->f:Lv1/A;

    const-wide/high16 v7, 0x4034000000000000L    # 20.0

    invoke-static {v7, v8}, LO3/D;->a(D)J

    move-result-wide v9

    sput-wide v9, Lu0/j;->g:J

    const/16 v9, 0xe

    invoke-static {v9}, LO3/D;->b(I)J

    move-result-wide v10

    sput-wide v10, Lu0/j;->h:J

    const-wide v10, 0x3fc999999999999aL    # 0.2

    invoke-static {v10, v11}, LO3/D;->a(D)J

    move-result-wide v12

    sput-wide v12, Lu0/j;->i:J

    sput-object v6, Lu0/j;->j:Lv1/y;

    sput-object v0, Lu0/j;->k:Lv1/A;

    const-wide/high16 v12, 0x4030000000000000L    # 16.0

    invoke-static {v12, v13}, LO3/D;->a(D)J

    move-result-wide v14

    sput-wide v14, Lu0/j;->l:J

    const/16 v14, 0xc

    invoke-static {v14}, LO3/D;->b(I)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->m:J

    const-wide v15, 0x3fd999999999999aL    # 0.4

    invoke-static/range {v15 .. v16}, LO3/D;->a(D)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->n:J

    sput-object v6, Lu0/j;->o:Lv1/y;

    sput-object v0, Lu0/j;->p:Lv1/A;

    const-wide/high16 v15, 0x4050000000000000L    # 64.0

    invoke-static/range {v15 .. v16}, LO3/D;->a(D)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->q:J

    const/16 v15, 0x39

    invoke-static {v15}, LO3/D;->b(I)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->r:J

    invoke-static {v10, v11}, LO3/D;->a(D)J

    move-result-wide v15

    sget-object v17, LD1/o;->b:[LD1/p;

    const-wide v17, 0xff00000000L

    and-long v10, v15, v17

    const-wide/16 v17, 0x0

    cmp-long v17, v10, v17

    if-nez v17, :cond_0

    const-string v17, "Cannot perform operation for Unspecified type."

    invoke-static/range {v17 .. v17}, LD1/i;->a(Ljava/lang/String;)V

    :cond_0
    invoke-static/range {v15 .. v16}, LD1/o;->c(J)F

    move-result v15

    neg-float v15, v15

    invoke-static {v10, v11, v15}, LO3/D;->c(JF)J

    move-result-wide v10

    sput-wide v10, Lu0/j;->s:J

    sput-object v6, Lu0/j;->t:Lv1/y;

    sput-object v0, Lu0/j;->u:Lv1/A;

    const-wide/high16 v10, 0x404a000000000000L    # 52.0

    invoke-static {v10, v11}, LO3/D;->a(D)J

    move-result-wide v10

    sput-wide v10, Lu0/j;->v:J

    const/16 v10, 0x2d

    invoke-static {v10}, LO3/D;->b(I)J

    move-result-wide v10

    sput-wide v10, Lu0/j;->w:J

    const-wide/16 v10, 0x0

    invoke-static {v10, v11}, LO3/D;->a(D)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->x:J

    sput-object v6, Lu0/j;->y:Lv1/y;

    sput-object v0, Lu0/j;->z:Lv1/A;

    const-wide/high16 v15, 0x4046000000000000L    # 44.0

    invoke-static/range {v15 .. v16}, LO3/D;->a(D)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->A:J

    const/16 v15, 0x24

    invoke-static {v15}, LO3/D;->b(I)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->B:J

    invoke-static {v10, v11}, LO3/D;->a(D)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->C:J

    sput-object v6, Lu0/j;->D:Lv1/y;

    sput-object v0, Lu0/j;->E:Lv1/A;

    const-wide/high16 v15, 0x4044000000000000L    # 40.0

    invoke-static/range {v15 .. v16}, LO3/D;->a(D)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->F:J

    const/16 v15, 0x20

    invoke-static {v15}, LO3/D;->b(I)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->G:J

    invoke-static {v10, v11}, LO3/D;->a(D)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->H:J

    sput-object v6, Lu0/j;->I:Lv1/y;

    sput-object v0, Lu0/j;->J:Lv1/A;

    const-wide/high16 v15, 0x4042000000000000L    # 36.0

    invoke-static/range {v15 .. v16}, LO3/D;->a(D)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->K:J

    const/16 v15, 0x1c

    invoke-static {v15}, LO3/D;->b(I)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->L:J

    invoke-static {v10, v11}, LO3/D;->a(D)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->M:J

    sput-object v6, Lu0/j;->N:Lv1/y;

    sput-object v0, Lu0/j;->O:Lv1/A;

    const-wide/high16 v15, 0x4040000000000000L    # 32.0

    invoke-static/range {v15 .. v16}, LO3/D;->a(D)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->P:J

    const/16 v15, 0x18

    invoke-static {v15}, LO3/D;->b(I)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->Q:J

    invoke-static {v10, v11}, LO3/D;->a(D)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->R:J

    sput-object v6, Lu0/j;->S:Lv1/y;

    sput-object v0, Lu0/j;->T:Lv1/A;

    invoke-static {v7, v8}, LO3/D;->a(D)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->U:J

    invoke-static {v9}, LO3/D;->b(I)J

    move-result-wide v15

    sput-wide v15, Lu0/j;->V:J

    const-wide v15, 0x3fb999999999999aL    # 0.1

    invoke-static/range {v15 .. v16}, LO3/D;->a(D)J

    move-result-wide v17

    sput-wide v17, Lu0/j;->W:J

    sget-object v17, Lu0/k;->a:Lv1/y;

    sput-object v17, Lu0/j;->X:Lv1/y;

    sput-object v0, Lu0/j;->Y:Lv1/A;

    invoke-static {v12, v13}, LO3/D;->a(D)J

    move-result-wide v19

    sput-wide v19, Lu0/j;->Z:J

    invoke-static {v14}, LO3/D;->b(I)J

    move-result-wide v19

    sput-wide v19, Lu0/j;->a0:J

    invoke-static {v4, v5}, LO3/D;->a(D)J

    move-result-wide v19

    sput-wide v19, Lu0/j;->b0:J

    sput-object v17, Lu0/j;->c0:Lv1/y;

    sput-object v0, Lu0/j;->d0:Lv1/A;

    invoke-static {v12, v13}, LO3/D;->a(D)J

    move-result-wide v12

    sput-wide v12, Lu0/j;->e0:J

    const/16 v12, 0xb

    invoke-static {v12}, LO3/D;->b(I)J

    move-result-wide v12

    sput-wide v12, Lu0/j;->f0:J

    invoke-static {v4, v5}, LO3/D;->a(D)J

    move-result-wide v4

    sput-wide v4, Lu0/j;->g0:J

    sput-object v17, Lu0/j;->h0:Lv1/y;

    sput-object v0, Lu0/j;->i0:Lv1/A;

    const-wide/high16 v4, 0x403c000000000000L    # 28.0

    invoke-static {v4, v5}, LO3/D;->a(D)J

    move-result-wide v4

    sput-wide v4, Lu0/j;->j0:J

    const/16 v4, 0x16

    invoke-static {v4}, LO3/D;->b(I)J

    move-result-wide v4

    sput-wide v4, Lu0/j;->k0:J

    invoke-static {v10, v11}, LO3/D;->a(D)J

    move-result-wide v4

    sput-wide v4, Lu0/j;->l0:J

    sput-object v6, Lu0/j;->m0:Lv1/y;

    sput-object v0, Lu0/j;->n0:Lv1/A;

    invoke-static {v1, v2}, LO3/D;->a(D)J

    move-result-wide v1

    sput-wide v1, Lu0/j;->o0:J

    invoke-static {v3}, LO3/D;->b(I)J

    move-result-wide v1

    sput-wide v1, Lu0/j;->p0:J

    const-wide v1, 0x3fc999999999999aL    # 0.2

    invoke-static {v1, v2}, LO3/D;->a(D)J

    move-result-wide v1

    sput-wide v1, Lu0/j;->q0:J

    sput-object v17, Lu0/j;->r0:Lv1/y;

    sput-object v0, Lu0/j;->s0:Lv1/A;

    invoke-static {v7, v8}, LO3/D;->a(D)J

    move-result-wide v0

    sput-wide v0, Lu0/j;->t0:J

    invoke-static {v9}, LO3/D;->b(I)J

    move-result-wide v0

    sput-wide v0, Lu0/j;->u0:J

    invoke-static/range {v15 .. v16}, LO3/D;->a(D)J

    move-result-wide v0

    sput-wide v0, Lu0/j;->v0:J

    sput-object v17, Lu0/j;->w0:Lv1/y;

    return-void
.end method
