.class public final Lf0/l0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:Lf0/T;

.field public final synthetic J:Lq0/Z;

.field public final synthetic K:Lw1/u;

.field public final synthetic L:Z

.field public final synthetic M:Z

.field public final synthetic N:LV1/g;

.field public final synthetic O:Lf0/w0;

.field public final synthetic P:Lf0/q;

.field public final synthetic Q:I


# direct methods
.method public constructor <init>(Lf0/T;Lq0/Z;Lw1/u;ZZLV1/g;Lf0/w0;Lf0/q;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf0/l0;->I:Lf0/T;

    iput-object p2, p0, Lf0/l0;->J:Lq0/Z;

    iput-object p3, p0, Lf0/l0;->K:Lw1/u;

    iput-boolean p4, p0, Lf0/l0;->L:Z

    iput-boolean p5, p0, Lf0/l0;->M:Z

    iput-object p6, p0, Lf0/l0;->N:LV1/g;

    iput-object p7, p0, Lf0/l0;->O:Lf0/w0;

    iput-object p8, p0, Lf0/l0;->P:Lf0/q;

    iput p9, p0, Lf0/l0;->Q:I

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, LH0/q;

    move-object/from16 v1, p2

    check-cast v1, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    const v2, 0x32c59664

    invoke-virtual {v1, v2}, Lv0/r;->Z(I)V

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v2, v3, :cond_0

    new-instance v2, Lq0/f0;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v1, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    move-object v10, v2

    check-cast v10, Lq0/f0;

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v3, :cond_1

    new-instance v2, Lf0/D;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v1, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    move-object v13, v2

    check-cast v13, Lf0/D;

    new-instance v2, Lf0/k0;

    iget-object v5, v0, Lf0/l0;->I:Lf0/T;

    iget-object v6, v0, Lf0/l0;->J:Lq0/Z;

    iget-object v7, v0, Lf0/l0;->K:Lw1/u;

    iget-object v12, v0, Lf0/l0;->O:Lf0/w0;

    iget-boolean v8, v0, Lf0/l0;->L:Z

    iget-boolean v9, v0, Lf0/l0;->M:Z

    iget-object v11, v0, Lf0/l0;->N:LV1/g;

    iget-object v14, v0, Lf0/l0;->P:Lf0/q;

    iget v15, v0, Lf0/l0;->Q:I

    move-object v4, v2

    invoke-direct/range {v4 .. v15}, Lf0/k0;-><init>(Lf0/T;Lq0/Z;Lw1/u;ZZLq0/f0;LV1/g;Lf0/w0;Lf0/D;Lf0/q;I)V

    invoke-virtual {v1, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_2

    if-ne v5, v3, :cond_3

    :cond_2
    new-instance v5, LT/d;

    const-string v19, "process-ZmokQxo(Landroid/view/KeyEvent;)Z"

    const/16 v20, 0x0

    const/4 v15, 0x1

    const-class v17, Lf0/k0;

    const-string v18, "process"

    const/16 v21, 0x6

    move-object v14, v5

    move-object/from16 v16, v2

    invoke-direct/range {v14 .. v21}, LT/d;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-virtual {v1, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast v5, LQ4/e;

    check-cast v5, LK4/c;

    invoke-static {v5}, Landroidx/compose/ui/input/key/a;->a(LK4/c;)LH0/q;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lv0/r;->p(Z)V

    return-object v2
.end method
