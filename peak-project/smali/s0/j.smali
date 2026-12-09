.class public final Ls0/j;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# static fields
.field public static final J:Ls0/j;

.field public static final K:Ls0/j;

.field public static final L:Ls0/j;

.field public static final M:Ls0/j;

.field public static final N:Ls0/j;

.field public static final O:Ls0/j;

.field public static final P:Ls0/j;

.field public static final Q:Ls0/j;

.field public static final R:Ls0/j;

.field public static final S:Ls0/j;

.field public static final T:Ls0/j;

.field public static final U:Ls0/j;


# instance fields
.field public final synthetic I:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    new-instance v0, Ls0/j;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ls0/j;-><init>(II)V

    sput-object v0, Ls0/j;->J:Ls0/j;

    new-instance v0, Ls0/j;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ls0/j;-><init>(II)V

    sput-object v0, Ls0/j;->K:Ls0/j;

    new-instance v0, Ls0/j;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Ls0/j;-><init>(II)V

    sput-object v0, Ls0/j;->L:Ls0/j;

    new-instance v0, Ls0/j;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Ls0/j;-><init>(II)V

    sput-object v0, Ls0/j;->M:Ls0/j;

    new-instance v0, Ls0/j;

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Ls0/j;-><init>(II)V

    sput-object v0, Ls0/j;->N:Ls0/j;

    new-instance v0, Ls0/j;

    const/4 v1, 0x0

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Ls0/j;-><init>(II)V

    sput-object v0, Ls0/j;->O:Ls0/j;

    new-instance v0, Ls0/j;

    const/4 v1, 0x0

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Ls0/j;-><init>(II)V

    sput-object v0, Ls0/j;->P:Ls0/j;

    new-instance v0, Ls0/j;

    const/4 v1, 0x0

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Ls0/j;-><init>(II)V

    sput-object v0, Ls0/j;->Q:Ls0/j;

    new-instance v0, Ls0/j;

    const/4 v1, 0x0

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Ls0/j;-><init>(II)V

    sput-object v0, Ls0/j;->R:Ls0/j;

    new-instance v0, Ls0/j;

    const/4 v1, 0x0

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Ls0/j;-><init>(II)V

    sput-object v0, Ls0/j;->S:Ls0/j;

    new-instance v0, Ls0/j;

    const/4 v1, 0x0

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Ls0/j;-><init>(II)V

    sput-object v0, Ls0/j;->T:Ls0/j;

    new-instance v0, Ls0/j;

    const/4 v1, 0x0

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Ls0/j;-><init>(II)V

    sput-object v0, Ls0/j;->U:Ls0/j;

    return-void
.end method

.method public synthetic constructor <init>(II)V
    .locals 0

    iput p2, p0, Ls0/j;->I:I

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 75

    move-object/from16 v0, p0

    iget v1, v0, Ls0/j;->I:I

    packed-switch v1, :pswitch_data_0

    new-instance v1, Ls0/k0;

    invoke-direct {v1}, Ls0/k0;-><init>()V

    return-object v1

    :pswitch_0
    sget-object v1, Lu0/m;->a:Lr1/N;

    return-object v1

    :pswitch_1
    const/4 v1, 0x0

    int-to-float v1, v1

    new-instance v2, LD1/f;

    invoke-direct {v2, v1}, LD1/f;-><init>(F)V

    return-object v2

    :pswitch_2
    new-instance v1, Ls0/A;

    invoke-direct {v1}, Ls0/A;-><init>()V

    return-object v1

    :pswitch_3
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v1

    :pswitch_4
    new-instance v1, Ls0/v;

    invoke-direct {v1}, Ls0/v;-><init>()V

    return-object v1

    :pswitch_5
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v1

    :pswitch_6
    const/16 v1, 0x30

    int-to-float v1, v1

    new-instance v2, LD1/f;

    invoke-direct {v2, v1}, LD1/f;-><init>(F)V

    return-object v2

    :pswitch_7
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v1

    :pswitch_8
    sget-wide v1, LO0/u;->b:J

    new-instance v3, LO0/u;

    invoke-direct {v3, v1, v2}, LO0/u;-><init>(J)V

    return-object v3

    :pswitch_9
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v1

    :pswitch_a
    sget-object v1, Ls0/k;->a:Lv0/U0;

    sget-wide v41, Lu0/b;->t:J

    sget-wide v5, Lu0/b;->j:J

    sget-wide v7, Lu0/b;->u:J

    sget-wide v9, Lu0/b;->k:J

    sget-wide v11, Lu0/b;->e:J

    sget-wide v13, Lu0/b;->w:J

    sget-wide v15, Lu0/b;->l:J

    sget-wide v17, Lu0/b;->x:J

    sget-wide v19, Lu0/b;->m:J

    sget-wide v21, Lu0/b;->H:J

    sget-wide v23, Lu0/b;->p:J

    sget-wide v25, Lu0/b;->I:J

    sget-wide v27, Lu0/b;->q:J

    sget-wide v29, Lu0/b;->a:J

    sget-wide v31, Lu0/b;->g:J

    sget-wide v33, Lu0/b;->y:J

    sget-wide v35, Lu0/b;->n:J

    sget-wide v37, Lu0/b;->G:J

    sget-wide v39, Lu0/b;->o:J

    sget-wide v43, Lu0/b;->f:J

    sget-wide v45, Lu0/b;->d:J

    sget-wide v47, Lu0/b;->b:J

    sget-wide v49, Lu0/b;->h:J

    sget-wide v51, Lu0/b;->c:J

    sget-wide v53, Lu0/b;->i:J

    sget-wide v55, Lu0/b;->r:J

    sget-wide v57, Lu0/b;->s:J

    sget-wide v59, Lu0/b;->v:J

    sget-wide v61, Lu0/b;->z:J

    sget-wide v65, Lu0/b;->A:J

    sget-wide v67, Lu0/b;->B:J

    sget-wide v69, Lu0/b;->C:J

    sget-wide v71, Lu0/b;->D:J

    sget-wide v73, Lu0/b;->E:J

    sget-wide v63, Lu0/b;->F:J

    new-instance v1, Ls0/i;

    move-object v2, v1

    move-wide/from16 v3, v41

    invoke-direct/range {v2 .. v74}, Ls0/i;-><init>(JJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJ)V

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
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
