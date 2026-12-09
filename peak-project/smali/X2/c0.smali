.class public final synthetic LX2/c0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:LX2/Q;

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:LK4/c;

.field public final synthetic L:F

.field public final synthetic M:Z

.field public final synthetic N:Lv0/Y;

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:F

.field public final synthetic Q:F

.field public final synthetic R:LU4/w;

.field public final synthetic S:LR/c;

.field public final synthetic T:Lv0/Y;

.field public final synthetic U:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(LX2/Q;Ljava/lang/Object;LK4/c;FZLv0/Y;Lv0/Y;FFLU4/w;LR/c;Lv0/Y;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/c0;->I:LX2/Q;

    iput-object p2, p0, LX2/c0;->J:Ljava/lang/Object;

    iput-object p3, p0, LX2/c0;->K:LK4/c;

    iput p4, p0, LX2/c0;->L:F

    iput-boolean p5, p0, LX2/c0;->M:Z

    iput-object p6, p0, LX2/c0;->N:Lv0/Y;

    iput-object p7, p0, LX2/c0;->O:Lv0/Y;

    iput p8, p0, LX2/c0;->P:F

    iput p9, p0, LX2/c0;->Q:F

    iput-object p10, p0, LX2/c0;->R:LU4/w;

    iput-object p11, p0, LX2/c0;->S:LR/c;

    iput-object p12, p0, LX2/c0;->T:Lv0/Y;

    iput-object p13, p0, LX2/c0;->U:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 11

    iget-object v0, p0, LX2/c0;->N:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, LX2/c0;->O:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, LX2/c0;->L:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget-object v1, p0, LX2/c0;->K:LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v9, LX2/e0;

    iget-object v8, p0, LX2/c0;->U:Lv0/Y;

    iget-boolean v10, p0, LX2/c0;->M:Z

    iget v3, p0, LX2/c0;->P:F

    iget v4, p0, LX2/c0;->Q:F

    iget-object v5, p0, LX2/c0;->R:LU4/w;

    iget-object v6, p0, LX2/c0;->S:LR/c;

    iget-object v7, p0, LX2/c0;->T:Lv0/Y;

    move-object v1, v9

    move v2, v10

    invoke-direct/range {v1 .. v8}, LX2/e0;-><init>(ZFFLU4/w;LR/c;Lv0/Y;Lv0/Y;)V

    iget-object v1, p0, LX2/c0;->I:LX2/Q;

    iget-object v2, p0, LX2/c0;->J:Ljava/lang/Object;

    const-string v3, "owner"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "initial"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, LX2/Q;->a()V

    iget-object v3, v1, LX2/Q;->a:Lv0/g0;

    invoke-virtual {v3, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-object v3, v1, LX2/Q;->c:Lv0/g0;

    invoke-virtual {v3, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, LX2/Q;->e(Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, v1, LX2/Q;->d:Z

    iput-object v9, v1, LX2/Q;->e:LX2/e0;

    :cond_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
