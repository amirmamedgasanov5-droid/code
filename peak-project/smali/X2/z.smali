.class public final synthetic LX2/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:LX2/c;

.field public final synthetic J:Lv0/Y;

.field public final synthetic K:Lv0/Y;

.field public final synthetic L:LK4/e;

.field public final synthetic M:LF0/v;

.field public final synthetic N:LL2/j;

.field public final synthetic O:Lv0/Y;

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

    iput-object p5, p0, LX2/z;->I:LX2/c;

    iput-object p7, p0, LX2/z;->J:Lv0/Y;

    iput-object p8, p0, LX2/z;->K:Lv0/Y;

    iput-object p3, p0, LX2/z;->L:LK4/e;

    iput-object p2, p0, LX2/z;->M:LF0/v;

    iput-object p4, p0, LX2/z;->N:LL2/j;

    iput-object p9, p0, LX2/z;->O:Lv0/Y;

    iput-object p10, p0, LX2/z;->P:Lv0/Y;

    iput-object p11, p0, LX2/z;->Q:Lv0/Y;

    iput-object p12, p0, LX2/z;->R:Lv0/Y;

    iput-object p13, p0, LX2/z;->S:Lv0/Y;

    iput-object p6, p0, LX2/z;->T:Ljava/lang/Float;

    iput p1, p0, LX2/z;->U:F

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, LX2/z;->J:Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    const/4 v3, 0x2

    iget-object v15, v0, LX2/z;->I:LX2/c;

    if-ne v2, v3, :cond_0

    iget-object v2, v0, LX2/z;->K:Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    iget-object v11, v0, LX2/z;->R:Lv0/Y;

    iget-object v13, v0, LX2/z;->T:Ljava/lang/Float;

    iget v14, v0, LX2/z;->U:F

    iget-object v5, v0, LX2/z;->L:LK4/e;

    iget-object v6, v0, LX2/z;->M:LF0/v;

    iget-object v7, v0, LX2/z;->N:LL2/j;

    iget-object v8, v0, LX2/z;->O:Lv0/Y;

    iget-object v9, v0, LX2/z;->P:Lv0/Y;

    iget-object v10, v0, LX2/z;->Q:Lv0/Y;

    iget-object v12, v0, LX2/z;->S:Lv0/Y;

    const/16 v16, 0x0

    move-object v4, v15

    move-object v3, v15

    move-object v15, v2

    invoke-static/range {v4 .. v16}, LX2/r;->c(LX2/c;LK4/e;LF0/v;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Ljava/lang/Float;FLv0/Y;Z)V

    goto :goto_0

    :cond_0
    move-object v3, v15

    :goto_0
    invoke-virtual {v3}, LX2/c;->b()V

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
