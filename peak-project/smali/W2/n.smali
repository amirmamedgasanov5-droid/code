.class public final LW2/n;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:I

.field public final synthetic N:Lv0/d0;

.field public final synthetic O:LU4/w;

.field public final synthetic P:Lv0/Y;

.field public final synthetic Q:LW2/d;

.field public final synthetic R:LL2/j;

.field public final synthetic S:Lv0/Y;

.field public final synthetic T:Lv0/Y;

.field public final synthetic U:Lv0/Y;

.field public final synthetic V:Lv0/d0;

.field public final synthetic W:Lv0/Y;

.field public final synthetic X:Lv0/d0;


# direct methods
.method public constructor <init>(ILv0/d0;LU4/w;Lv0/Y;LW2/d;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/d0;Lv0/Y;Lv0/d0;LB4/d;)V
    .locals 0

    iput p1, p0, LW2/n;->M:I

    iput-object p2, p0, LW2/n;->N:Lv0/d0;

    iput-object p3, p0, LW2/n;->O:LU4/w;

    iput-object p4, p0, LW2/n;->P:Lv0/Y;

    iput-object p5, p0, LW2/n;->Q:LW2/d;

    iput-object p6, p0, LW2/n;->R:LL2/j;

    iput-object p7, p0, LW2/n;->S:Lv0/Y;

    iput-object p8, p0, LW2/n;->T:Lv0/Y;

    iput-object p9, p0, LW2/n;->U:Lv0/Y;

    iput-object p10, p0, LW2/n;->V:Lv0/d0;

    iput-object p11, p0, LW2/n;->W:Lv0/Y;

    iput-object p12, p0, LW2/n;->X:Lv0/d0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p13}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 16

    move-object/from16 v0, p0

    new-instance v15, LW2/n;

    iget-object v10, v0, LW2/n;->U:Lv0/Y;

    iget-object v11, v0, LW2/n;->V:Lv0/d0;

    iget v2, v0, LW2/n;->M:I

    iget-object v3, v0, LW2/n;->N:Lv0/d0;

    iget-object v4, v0, LW2/n;->O:LU4/w;

    iget-object v5, v0, LW2/n;->P:Lv0/Y;

    iget-object v6, v0, LW2/n;->Q:LW2/d;

    iget-object v7, v0, LW2/n;->R:LL2/j;

    iget-object v8, v0, LW2/n;->S:Lv0/Y;

    iget-object v9, v0, LW2/n;->T:Lv0/Y;

    iget-object v12, v0, LW2/n;->W:Lv0/Y;

    iget-object v13, v0, LW2/n;->X:Lv0/d0;

    move-object v1, v15

    move-object/from16 v14, p1

    invoke-direct/range {v1 .. v14}, LW2/n;-><init>(ILv0/d0;LU4/w;Lv0/Y;LW2/d;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/d0;Lv0/Y;Lv0/d0;LB4/d;)V

    return-object v15
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object p1, LW2/s;->b:Le0/c;

    iget-object p1, p0, LW2/n;->N:Lv0/d0;

    invoke-virtual {p1}, Lv0/d0;->h()I

    move-result v0

    iget v1, p0, LW2/n;->M:I

    if-le v1, v0, :cond_0

    iget-object v8, p0, LW2/n;->U:Lv0/Y;

    iget-object v9, p0, LW2/n;->V:Lv0/d0;

    iget-object v2, p0, LW2/n;->O:LU4/w;

    iget-object v3, p0, LW2/n;->P:Lv0/Y;

    iget-object v4, p0, LW2/n;->Q:LW2/d;

    iget-object v5, p0, LW2/n;->R:LL2/j;

    iget-object v6, p0, LW2/n;->S:Lv0/Y;

    iget-object v7, p0, LW2/n;->T:Lv0/Y;

    iget-object v10, p0, LW2/n;->W:Lv0/Y;

    iget-object v11, p0, LW2/n;->X:Lv0/d0;

    invoke-static/range {v2 .. v11}, LW2/s;->d(LU4/w;Lv0/Y;LW2/d;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/d0;Lv0/Y;Lv0/d0;)V

    :cond_0
    invoke-virtual {p1, v1}, Lv0/d0;->i(I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LW2/n;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LW2/n;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LW2/n;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
