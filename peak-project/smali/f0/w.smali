.class public final Lf0/w;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LK4/f;

.field public final synthetic J:Lf0/T;

.field public final synthetic K:Lr1/N;

.field public final synthetic L:I

.field public final synthetic M:I

.field public final synthetic N:Lf0/s0;

.field public final synthetic O:Lw1/u;

.field public final synthetic P:LD/c;

.field public final synthetic Q:LH0/q;

.field public final synthetic R:LH0/q;

.field public final synthetic S:LH0/q;

.field public final synthetic T:LH0/q;

.field public final synthetic U:Lc0/b;

.field public final synthetic V:Lq0/Z;

.field public final synthetic W:Z

.field public final synthetic X:Z

.field public final synthetic Y:LK4/c;

.field public final synthetic Z:LV1/g;

.field public final synthetic a0:LD1/c;


# direct methods
.method public constructor <init>(LK4/f;Lf0/T;Lr1/N;IILf0/s0;Lw1/u;LD/c;LH0/q;LH0/q;LH0/q;LH0/q;Lc0/b;Lq0/Z;ZZLK4/c;LV1/g;LD1/c;)V
    .locals 2

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, Lf0/w;->I:LK4/f;

    move-object v1, p2

    iput-object v1, v0, Lf0/w;->J:Lf0/T;

    move-object v1, p3

    iput-object v1, v0, Lf0/w;->K:Lr1/N;

    move v1, p4

    iput v1, v0, Lf0/w;->L:I

    move v1, p5

    iput v1, v0, Lf0/w;->M:I

    move-object v1, p6

    iput-object v1, v0, Lf0/w;->N:Lf0/s0;

    move-object v1, p7

    iput-object v1, v0, Lf0/w;->O:Lw1/u;

    move-object v1, p8

    iput-object v1, v0, Lf0/w;->P:LD/c;

    move-object v1, p9

    iput-object v1, v0, Lf0/w;->Q:LH0/q;

    move-object v1, p10

    iput-object v1, v0, Lf0/w;->R:LH0/q;

    move-object v1, p11

    iput-object v1, v0, Lf0/w;->S:LH0/q;

    move-object v1, p12

    iput-object v1, v0, Lf0/w;->T:LH0/q;

    move-object v1, p13

    iput-object v1, v0, Lf0/w;->U:Lc0/b;

    move-object/from16 v1, p14

    iput-object v1, v0, Lf0/w;->V:Lq0/Z;

    move/from16 v1, p15

    iput-boolean v1, v0, Lf0/w;->W:Z

    move/from16 v1, p16

    iput-boolean v1, v0, Lf0/w;->X:Z

    move-object/from16 v1, p17

    iput-object v1, v0, Lf0/w;->Y:LK4/c;

    move-object/from16 v1, p18

    iput-object v1, v0, Lf0/w;->Z:LV1/g;

    move-object/from16 v1, p19

    iput-object v1, v0, Lf0/w;->a0:LD1/c;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Lv0/r;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    and-int/lit8 v3, v2, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eq v3, v4, :cond_0

    move v3, v5

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    and-int/2addr v2, v5

    invoke-virtual {v1, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Lf0/v;

    move-object v3, v2

    iget-object v4, v0, Lf0/w;->J:Lf0/T;

    iget-object v8, v0, Lf0/w;->N:Lf0/s0;

    iget-object v9, v0, Lf0/w;->O:Lw1/u;

    iget-object v5, v0, Lf0/w;->V:Lq0/Z;

    move-object/from16 v16, v5

    iget-object v5, v0, Lf0/w;->Z:LV1/g;

    move-object/from16 v20, v5

    iget-object v5, v0, Lf0/w;->a0:LD1/c;

    move-object/from16 v21, v5

    iget-object v5, v0, Lf0/w;->K:Lr1/N;

    iget v6, v0, Lf0/w;->L:I

    iget v7, v0, Lf0/w;->M:I

    iget-object v10, v0, Lf0/w;->P:LD/c;

    iget-object v11, v0, Lf0/w;->Q:LH0/q;

    iget-object v12, v0, Lf0/w;->R:LH0/q;

    iget-object v13, v0, Lf0/w;->S:LH0/q;

    iget-object v14, v0, Lf0/w;->T:LH0/q;

    iget-object v15, v0, Lf0/w;->U:Lc0/b;

    move-object/from16 p1, v1

    iget-boolean v1, v0, Lf0/w;->W:Z

    move/from16 v17, v1

    iget-boolean v1, v0, Lf0/w;->X:Z

    move/from16 v18, v1

    iget-object v1, v0, Lf0/w;->Y:LK4/c;

    move-object/from16 v19, v1

    invoke-direct/range {v3 .. v21}, Lf0/v;-><init>(Lf0/T;Lr1/N;IILf0/s0;Lw1/u;LD/c;LH0/q;LH0/q;LH0/q;LH0/q;Lc0/b;Lq0/Z;ZZLK4/c;LV1/g;LD1/c;)V

    const v1, -0x2a4ac0e

    move-object/from16 v3, p1

    invoke-static {v1, v2, v3}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v1

    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v4, v0, Lf0/w;->I:LK4/f;

    invoke-interface {v4, v1, v3, v2}, LK4/f;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    move-object v3, v1

    invoke-virtual {v3}, Lv0/r;->U()V

    :goto_1
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
