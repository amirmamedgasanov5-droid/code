.class public final synthetic LX2/i0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:LJ/g;

.field public final synthetic J:LU4/w;

.field public final synthetic K:LR/c;

.field public final synthetic L:F

.field public final synthetic M:F

.field public final synthetic N:F

.field public final synthetic O:Ljava/lang/Float;

.field public final synthetic P:LL2/j;

.field public final synthetic Q:LK4/c;

.field public final synthetic R:Lv0/Y;

.field public final synthetic S:Lv0/Y;

.field public final synthetic T:Lv0/Y;

.field public final synthetic U:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(LJ/g;LU4/w;LR/c;FFFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/i0;->I:LJ/g;

    iput-object p2, p0, LX2/i0;->J:LU4/w;

    iput-object p3, p0, LX2/i0;->K:LR/c;

    iput p4, p0, LX2/i0;->L:F

    iput p5, p0, LX2/i0;->M:F

    iput p6, p0, LX2/i0;->N:F

    iput-object p7, p0, LX2/i0;->O:Ljava/lang/Float;

    iput-object p8, p0, LX2/i0;->P:LL2/j;

    iput-object p9, p0, LX2/i0;->Q:LK4/c;

    iput-object p10, p0, LX2/i0;->R:Lv0/Y;

    iput-object p11, p0, LX2/i0;->S:Lv0/Y;

    iput-object p12, p0, LX2/i0;->T:Lv0/Y;

    iput-object p13, p0, LX2/i0;->U:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, La1/r;

    iget-wide v2, v1, La1/r;->b:J

    iget-wide v4, v1, La1/r;->c:J

    iget-object v6, v0, LX2/i0;->I:LJ/g;

    invoke-virtual {v6, v2, v3, v4, v5}, LJ/g;->e(JJ)V

    const/4 v2, 0x0

    invoke-static {v1, v2}, La1/q;->h(La1/r;Z)J

    move-result-wide v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    sget-object v3, LU4/x;->L:LU4/x;

    new-instance v4, LX2/m0;

    iget v5, v0, LX2/i0;->L:F

    iget-object v6, v0, LX2/i0;->K:LR/c;

    const/4 v7, 0x0

    invoke-direct {v4, v6, v2, v5, v7}, LX2/m0;-><init>(LR/c;FFLB4/d;)V

    const/4 v2, 0x1

    iget-object v5, v0, LX2/i0;->J:LU4/w;

    invoke-static {v5, v7, v3, v4, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    iget-object v2, v0, LX2/i0;->U:Lv0/Y;

    iget v7, v0, LX2/i0;->M:F

    iget v8, v0, LX2/i0;->N:F

    const/high16 v9, 0x3f800000    # 1.0f

    iget-object v10, v0, LX2/i0;->O:Ljava/lang/Float;

    iget-object v11, v0, LX2/i0;->P:LL2/j;

    iget-object v12, v0, LX2/i0;->Q:LK4/c;

    iget-object v13, v0, LX2/i0;->R:Lv0/Y;

    iget-object v14, v0, LX2/i0;->S:Lv0/Y;

    iget-object v15, v0, LX2/i0;->T:Lv0/Y;

    move-object/from16 v16, v2

    invoke-static/range {v6 .. v16}, LX2/s0;->c(LR/c;FFFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/T0;)V

    invoke-virtual {v1}, La1/r;->a()V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
