.class public final synthetic LX2/A;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LX2/c;

.field public final synthetic J:LL2/j;

.field public final synthetic K:Lv0/Y;

.field public final synthetic L:Lv0/Y;

.field public final synthetic M:Lv0/Y;

.field public final synthetic N:LK4/e;

.field public final synthetic O:LF0/v;

.field public final synthetic P:Lv0/Y;

.field public final synthetic Q:Lv0/Y;

.field public final synthetic R:Lv0/Y;

.field public final synthetic S:Lv0/Y;

.field public final synthetic T:Ljava/lang/Float;

.field public final synthetic U:F


# direct methods
.method public synthetic constructor <init>(FLF0/v;LK4/e;LL2/j;LX2/c;Ljava/lang/Float;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p5, p0, LX2/A;->I:LX2/c;

    iput-object p4, p0, LX2/A;->J:LL2/j;

    iput-object p7, p0, LX2/A;->K:Lv0/Y;

    iput-object p8, p0, LX2/A;->L:Lv0/Y;

    iput-object p9, p0, LX2/A;->M:Lv0/Y;

    iput-object p3, p0, LX2/A;->N:LK4/e;

    iput-object p2, p0, LX2/A;->O:LF0/v;

    iput-object p10, p0, LX2/A;->P:Lv0/Y;

    iput-object p11, p0, LX2/A;->Q:Lv0/Y;

    iput-object p12, p0, LX2/A;->R:Lv0/Y;

    iput-object p13, p0, LX2/A;->S:Lv0/Y;

    iput-object p6, p0, LX2/A;->T:Ljava/lang/Float;

    iput p1, p0, LX2/A;->U:F

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    move-object/from16 v3, p2

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    iget-object v4, v0, LX2/A;->K:Lv0/Y;

    invoke-static {v4}, LX2/r;->e(Lv0/Y;)I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_1

    iget-object v5, v0, LX2/A;->L:Lv0/Y;

    invoke-interface {v5}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    const/4 v7, 0x1

    iget-object v15, v0, LX2/A;->I:LX2/c;

    iget-object v14, v0, LX2/A;->J:LL2/j;

    if-ne v6, v7, :cond_0

    iget-object v6, v15, LX2/c;->a:LX2/Y;

    invoke-virtual {v6, v1, v2, v3}, LX2/Y;->a(JF)I

    iget-object v1, v15, LX2/c;->a:LX2/Y;

    iget v1, v1, LX2/Y;->c:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, v0, LX2/A;->M:Lv0/Y;

    invoke-interface {v2, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v1, v0, LX2/A;->T:Ljava/lang/Float;

    iget v3, v0, LX2/A;->U:F

    iget-object v8, v0, LX2/A;->N:LK4/e;

    iget-object v9, v0, LX2/A;->O:LF0/v;

    iget-object v11, v0, LX2/A;->P:Lv0/Y;

    iget-object v12, v0, LX2/A;->Q:Lv0/Y;

    iget-object v13, v0, LX2/A;->R:Lv0/Y;

    iget-object v6, v0, LX2/A;->S:Lv0/Y;

    const/16 v19, 0x0

    move-object v7, v15

    move-object v10, v14

    move-object/from16 v20, v14

    move-object v14, v2

    move-object v2, v15

    move-object v15, v6

    move-object/from16 v16, v1

    move/from16 v17, v3

    move-object/from16 v18, v5

    invoke-static/range {v7 .. v19}, LX2/r;->c(LX2/c;LK4/e;LF0/v;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Ljava/lang/Float;FLv0/Y;Z)V

    goto :goto_0

    :cond_0
    move-object/from16 v20, v14

    move-object v2, v15

    :goto_0
    invoke-virtual {v2}, LX2/c;->b()V

    invoke-virtual/range {v20 .. v20}, LL2/j;->f()V

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v4, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_1
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
