.class public final synthetic LV2/X0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:LV2/P;

.field public final synthetic J:LK4/c;

.field public final synthetic K:LK4/c;

.field public final synthetic L:LL2/j;

.field public final synthetic M:LU4/w;

.field public final synthetic N:LR/c;

.field public final synthetic O:LK4/a;

.field public final synthetic P:Lc/i;

.field public final synthetic Q:LK4/a;

.field public final synthetic R:Lv0/Y;

.field public final synthetic S:Lv0/Y;

.field public final synthetic T:Lv0/Y;

.field public final synthetic U:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(LV2/P;LK4/c;LK4/c;LL2/j;LU4/w;LR/c;LK4/a;Lc/i;LK4/a;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/X0;->I:LV2/P;

    iput-object p2, p0, LV2/X0;->J:LK4/c;

    iput-object p3, p0, LV2/X0;->K:LK4/c;

    iput-object p4, p0, LV2/X0;->L:LL2/j;

    iput-object p5, p0, LV2/X0;->M:LU4/w;

    iput-object p6, p0, LV2/X0;->N:LR/c;

    iput-object p7, p0, LV2/X0;->O:LK4/a;

    iput-object p8, p0, LV2/X0;->P:Lc/i;

    iput-object p9, p0, LV2/X0;->Q:LK4/a;

    iput-object p10, p0, LV2/X0;->R:Lv0/Y;

    iput-object p11, p0, LV2/X0;->S:Lv0/Y;

    iput-object p12, p0, LV2/X0;->T:Lv0/Y;

    iput-object p13, p0, LV2/X0;->U:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, LQ/x;

    move-object/from16 v9, p2

    check-cast v9, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    const-string v2, "$this$AnimatedVisibility"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v1, v2, :cond_0

    new-instance v1, LV2/n;

    const/16 v2, 0xa

    invoke-direct {v1, v2}, LV2/n;-><init>(I)V

    invoke-virtual {v9, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    move-object v4, v1

    check-cast v4, LK4/c;

    new-instance v1, LR2/t;

    iget-object v2, v0, LV2/X0;->T:Lv0/Y;

    iget-object v3, v0, LV2/X0;->U:Lv0/Y;

    iget-object v11, v0, LV2/X0;->J:LK4/c;

    iget-object v12, v0, LV2/X0;->K:LK4/c;

    iget-object v13, v0, LV2/X0;->L:LL2/j;

    iget-object v14, v0, LV2/X0;->M:LU4/w;

    iget-object v15, v0, LV2/X0;->N:LR/c;

    iget-object v5, v0, LV2/X0;->O:LK4/a;

    iget-object v6, v0, LV2/X0;->P:Lc/i;

    iget-object v7, v0, LV2/X0;->Q:LK4/a;

    iget-object v8, v0, LV2/X0;->R:Lv0/Y;

    iget-object v10, v0, LV2/X0;->S:Lv0/Y;

    move-object/from16 v20, v10

    move-object v10, v1

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v21, v2

    move-object/from16 v22, v3

    invoke-direct/range {v10 .. v22}, LR2/t;-><init>(LK4/c;LK4/c;LL2/j;LU4/w;LR/c;LK4/a;Lc/i;LK4/a;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V

    const v2, 0x2b0d4846

    invoke-static {v2, v1, v9}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v8

    const-string v6, "verifyContent"

    const/4 v7, 0x0

    iget-object v2, v0, LV2/X0;->I:LV2/P;

    const/4 v3, 0x0

    const/4 v5, 0x0

    const v10, 0x186180

    const/16 v11, 0x2a

    invoke-static/range {v2 .. v11}, Landroidx/compose/animation/a;->b(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;Lv0/r;II)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
