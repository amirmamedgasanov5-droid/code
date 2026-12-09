.class public final synthetic Lf0/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/lang/String;

.field public final synthetic J:LK4/c;

.field public final synthetic K:LH0/q;

.field public final synthetic L:Z

.field public final synthetic M:Z

.field public final synthetic N:Lr1/N;

.field public final synthetic O:Lf0/S;

.field public final synthetic P:Lf0/Q;

.field public final synthetic Q:Z

.field public final synthetic R:I

.field public final synthetic S:I

.field public final synthetic T:LD/c;

.field public final synthetic U:LK4/c;

.field public final synthetic V:LW/i;

.field public final synthetic W:LO0/q;

.field public final synthetic X:LK4/f;

.field public final synthetic Y:I

.field public final synthetic Z:I

.field public final synthetic a0:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;LK4/c;LH0/q;ZZLr1/N;Lf0/S;Lf0/Q;ZIILD/c;LK4/c;LW/i;LO0/q;LK4/f;III)V
    .locals 2

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, Lf0/h;->I:Ljava/lang/String;

    move-object v1, p2

    iput-object v1, v0, Lf0/h;->J:LK4/c;

    move-object v1, p3

    iput-object v1, v0, Lf0/h;->K:LH0/q;

    move v1, p4

    iput-boolean v1, v0, Lf0/h;->L:Z

    move v1, p5

    iput-boolean v1, v0, Lf0/h;->M:Z

    move-object v1, p6

    iput-object v1, v0, Lf0/h;->N:Lr1/N;

    move-object v1, p7

    iput-object v1, v0, Lf0/h;->O:Lf0/S;

    move-object v1, p8

    iput-object v1, v0, Lf0/h;->P:Lf0/Q;

    move v1, p9

    iput-boolean v1, v0, Lf0/h;->Q:Z

    move v1, p10

    iput v1, v0, Lf0/h;->R:I

    move v1, p11

    iput v1, v0, Lf0/h;->S:I

    move-object v1, p12

    iput-object v1, v0, Lf0/h;->T:LD/c;

    move-object v1, p13

    iput-object v1, v0, Lf0/h;->U:LK4/c;

    move-object/from16 v1, p14

    iput-object v1, v0, Lf0/h;->V:LW/i;

    move-object/from16 v1, p15

    iput-object v1, v0, Lf0/h;->W:LO0/q;

    move-object/from16 v1, p16

    iput-object v1, v0, Lf0/h;->X:LK4/f;

    move/from16 v1, p17

    iput v1, v0, Lf0/h;->Y:I

    move/from16 v1, p18

    iput v1, v0, Lf0/h;->Z:I

    move/from16 v1, p19

    iput v1, v0, Lf0/h;->a0:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v17, p1

    check-cast v17, Lv0/r;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, v0, Lf0/h;->Y:I

    or-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Lv0/b;->B(I)I

    move-result v18

    iget v1, v0, Lf0/h;->Z:I

    invoke-static {v1}, Lv0/b;->B(I)I

    move-result v19

    iget-object v1, v0, Lf0/h;->X:LK4/f;

    move-object/from16 v16, v1

    iget v1, v0, Lf0/h;->a0:I

    move/from16 v20, v1

    iget-object v1, v0, Lf0/h;->I:Ljava/lang/String;

    iget-object v2, v0, Lf0/h;->J:LK4/c;

    iget-object v3, v0, Lf0/h;->K:LH0/q;

    iget-boolean v4, v0, Lf0/h;->L:Z

    iget-boolean v5, v0, Lf0/h;->M:Z

    iget-object v6, v0, Lf0/h;->N:Lr1/N;

    iget-object v7, v0, Lf0/h;->O:Lf0/S;

    iget-object v8, v0, Lf0/h;->P:Lf0/Q;

    iget-boolean v9, v0, Lf0/h;->Q:Z

    iget v10, v0, Lf0/h;->R:I

    iget v11, v0, Lf0/h;->S:I

    iget-object v12, v0, Lf0/h;->T:LD/c;

    iget-object v13, v0, Lf0/h;->U:LK4/c;

    iget-object v14, v0, Lf0/h;->V:LW/i;

    iget-object v15, v0, Lf0/h;->W:LO0/q;

    invoke-static/range {v1 .. v20}, Lf0/i;->a(Ljava/lang/String;LK4/c;LH0/q;ZZLr1/N;Lf0/S;Lf0/Q;ZIILD/c;LK4/c;LW/i;LO0/q;LK4/f;Lv0/r;III)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
