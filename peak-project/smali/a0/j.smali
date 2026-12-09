.class public final synthetic La0/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LH0/q;

.field public final synthetic J:La0/s;

.field public final synthetic K:LY/b0;

.field public final synthetic L:Z

.field public final synthetic M:Z

.field public final synthetic N:LV/n;

.field public final synthetic O:Z

.field public final synthetic P:LT/r;

.field public final synthetic Q:I

.field public final synthetic R:LH0/f;

.field public final synthetic S:LY/h;

.field public final synthetic T:LH0/g;

.field public final synthetic U:LY/f;

.field public final synthetic V:LK4/c;

.field public final synthetic W:I

.field public final synthetic X:I

.field public final synthetic Y:I


# direct methods
.method public synthetic constructor <init>(LH0/q;La0/s;LY/b0;ZZLV/n;ZLT/r;ILH0/f;LY/h;LH0/g;LY/f;LK4/c;III)V
    .locals 2

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, La0/j;->I:LH0/q;

    move-object v1, p2

    iput-object v1, v0, La0/j;->J:La0/s;

    move-object v1, p3

    iput-object v1, v0, La0/j;->K:LY/b0;

    move v1, p4

    iput-boolean v1, v0, La0/j;->L:Z

    move v1, p5

    iput-boolean v1, v0, La0/j;->M:Z

    move-object v1, p6

    iput-object v1, v0, La0/j;->N:LV/n;

    move v1, p7

    iput-boolean v1, v0, La0/j;->O:Z

    move-object v1, p8

    iput-object v1, v0, La0/j;->P:LT/r;

    move v1, p9

    iput v1, v0, La0/j;->Q:I

    move-object v1, p10

    iput-object v1, v0, La0/j;->R:LH0/f;

    move-object v1, p11

    iput-object v1, v0, La0/j;->S:LY/h;

    move-object v1, p12

    iput-object v1, v0, La0/j;->T:LH0/g;

    move-object v1, p13

    iput-object v1, v0, La0/j;->U:LY/f;

    move-object/from16 v1, p14

    iput-object v1, v0, La0/j;->V:LK4/c;

    move/from16 v1, p15

    iput v1, v0, La0/j;->W:I

    move/from16 v1, p16

    iput v1, v0, La0/j;->X:I

    move/from16 v1, p17

    iput v1, v0, La0/j;->Y:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v15, p1

    check-cast v15, Lv0/r;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, v0, La0/j;->W:I

    or-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Lv0/b;->B(I)I

    move-result v16

    iget v1, v0, La0/j;->X:I

    invoke-static {v1}, Lv0/b;->B(I)I

    move-result v17

    iget-object v14, v0, La0/j;->V:LK4/c;

    iget v1, v0, La0/j;->Y:I

    move/from16 v18, v1

    iget-object v1, v0, La0/j;->I:LH0/q;

    iget-object v2, v0, La0/j;->J:La0/s;

    iget-object v3, v0, La0/j;->K:LY/b0;

    iget-boolean v4, v0, La0/j;->L:Z

    iget-boolean v5, v0, La0/j;->M:Z

    iget-object v6, v0, La0/j;->N:LV/n;

    iget-boolean v7, v0, La0/j;->O:Z

    iget-object v8, v0, La0/j;->P:LT/r;

    iget v9, v0, La0/j;->Q:I

    iget-object v10, v0, La0/j;->R:LH0/f;

    iget-object v11, v0, La0/j;->S:LY/h;

    iget-object v12, v0, La0/j;->T:LH0/g;

    iget-object v13, v0, La0/j;->U:LY/f;

    invoke-static/range {v1 .. v18}, LO3/o4;->a(LH0/q;La0/s;LY/b0;ZZLV/n;ZLT/r;ILH0/f;LY/h;LH0/g;LY/f;LK4/c;Lv0/r;III)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
