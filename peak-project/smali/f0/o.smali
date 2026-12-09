.class public final synthetic Lf0/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Lw1/u;

.field public final synthetic J:LK4/c;

.field public final synthetic K:LH0/q;

.field public final synthetic L:Lr1/N;

.field public final synthetic M:LD/c;

.field public final synthetic N:LK4/c;

.field public final synthetic O:LW/i;

.field public final synthetic P:LO0/q;

.field public final synthetic Q:Z

.field public final synthetic R:I

.field public final synthetic S:I

.field public final synthetic T:Lw1/k;

.field public final synthetic U:Lf0/Q;

.field public final synthetic V:Z

.field public final synthetic W:Z

.field public final synthetic X:LK4/f;

.field public final synthetic Y:Lf0/s0;

.field public final synthetic Z:I

.field public final synthetic a0:I


# direct methods
.method public synthetic constructor <init>(Lw1/u;LK4/c;LH0/q;Lr1/N;LD/c;LK4/c;LW/i;LO0/q;ZIILw1/k;Lf0/Q;ZZLK4/f;Lf0/s0;II)V
    .locals 2

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, Lf0/o;->I:Lw1/u;

    move-object v1, p2

    iput-object v1, v0, Lf0/o;->J:LK4/c;

    move-object v1, p3

    iput-object v1, v0, Lf0/o;->K:LH0/q;

    move-object v1, p4

    iput-object v1, v0, Lf0/o;->L:Lr1/N;

    move-object v1, p5

    iput-object v1, v0, Lf0/o;->M:LD/c;

    move-object v1, p6

    iput-object v1, v0, Lf0/o;->N:LK4/c;

    move-object v1, p7

    iput-object v1, v0, Lf0/o;->O:LW/i;

    move-object v1, p8

    iput-object v1, v0, Lf0/o;->P:LO0/q;

    move v1, p9

    iput-boolean v1, v0, Lf0/o;->Q:Z

    move v1, p10

    iput v1, v0, Lf0/o;->R:I

    move v1, p11

    iput v1, v0, Lf0/o;->S:I

    move-object v1, p12

    iput-object v1, v0, Lf0/o;->T:Lw1/k;

    move-object v1, p13

    iput-object v1, v0, Lf0/o;->U:Lf0/Q;

    move/from16 v1, p14

    iput-boolean v1, v0, Lf0/o;->V:Z

    move/from16 v1, p15

    iput-boolean v1, v0, Lf0/o;->W:Z

    move-object/from16 v1, p16

    iput-object v1, v0, Lf0/o;->X:LK4/f;

    move-object/from16 v1, p17

    iput-object v1, v0, Lf0/o;->Y:Lf0/s0;

    move/from16 v1, p18

    iput v1, v0, Lf0/o;->Z:I

    move/from16 v1, p19

    iput v1, v0, Lf0/o;->a0:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v18, p1

    check-cast v18, Lv0/r;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, v0, Lf0/o;->Z:I

    or-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Lv0/b;->B(I)I

    move-result v19

    iget v1, v0, Lf0/o;->a0:I

    invoke-static {v1}, Lv0/b;->B(I)I

    move-result v20

    iget-object v1, v0, Lf0/o;->I:Lw1/u;

    iget-object v2, v0, Lf0/o;->X:LK4/f;

    move-object/from16 v16, v2

    iget-object v2, v0, Lf0/o;->Y:Lf0/s0;

    move-object/from16 v17, v2

    iget-object v2, v0, Lf0/o;->J:LK4/c;

    iget-object v3, v0, Lf0/o;->K:LH0/q;

    iget-object v4, v0, Lf0/o;->L:Lr1/N;

    iget-object v5, v0, Lf0/o;->M:LD/c;

    iget-object v6, v0, Lf0/o;->N:LK4/c;

    iget-object v7, v0, Lf0/o;->O:LW/i;

    iget-object v8, v0, Lf0/o;->P:LO0/q;

    iget-boolean v9, v0, Lf0/o;->Q:Z

    iget v10, v0, Lf0/o;->R:I

    iget v11, v0, Lf0/o;->S:I

    iget-object v12, v0, Lf0/o;->T:Lw1/k;

    iget-object v13, v0, Lf0/o;->U:Lf0/Q;

    iget-boolean v14, v0, Lf0/o;->V:Z

    iget-boolean v15, v0, Lf0/o;->W:Z

    invoke-static/range {v1 .. v20}, Lf0/O;->d(Lw1/u;LK4/c;LH0/q;Lr1/N;LD/c;LK4/c;LW/i;LO0/q;ZIILw1/k;Lf0/Q;ZZLK4/f;Lf0/s0;Lv0/r;II)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
