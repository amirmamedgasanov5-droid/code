.class public final synthetic LR2/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:LU4/w;

.field public final synthetic J:Lv0/Y;

.field public final synthetic K:Landroid/content/Context;

.field public final synthetic L:LJ2/g;

.field public final synthetic M:Lv0/Y;

.field public final synthetic N:LK4/a;

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:Lv0/Y;

.field public final synthetic Q:Lv0/Y;

.field public final synthetic R:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(LU4/w;Lv0/Y;Landroid/content/Context;LJ2/g;Lv0/Y;LK4/a;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR2/r;->I:LU4/w;

    iput-object p2, p0, LR2/r;->J:Lv0/Y;

    iput-object p3, p0, LR2/r;->K:Landroid/content/Context;

    iput-object p4, p0, LR2/r;->L:LJ2/g;

    iput-object p5, p0, LR2/r;->M:Lv0/Y;

    iput-object p6, p0, LR2/r;->N:LK4/a;

    iput-object p7, p0, LR2/r;->O:Lv0/Y;

    iput-object p8, p0, LR2/r;->P:Lv0/Y;

    iput-object p9, p0, LR2/r;->Q:Lv0/Y;

    iput-object p10, p0, LR2/r;->R:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 12

    sget-object v0, LR2/b;->J:LR2/b;

    iget-object v10, p0, LR2/r;->J:Lv0/Y;

    invoke-interface {v10, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    new-instance v0, LR2/x;

    iget-object v9, p0, LR2/r;->R:Lv0/Y;

    iget-object v2, p0, LR2/r;->K:Landroid/content/Context;

    iget-object v3, p0, LR2/r;->L:LJ2/g;

    iget-object v4, p0, LR2/r;->M:Lv0/Y;

    iget-object v5, p0, LR2/r;->N:LK4/a;

    iget-object v6, p0, LR2/r;->O:Lv0/Y;

    iget-object v7, p0, LR2/r;->P:Lv0/Y;

    iget-object v8, p0, LR2/r;->Q:Lv0/Y;

    const/4 v11, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v11}, LR2/x;-><init>(Landroid/content/Context;LJ2/g;Lv0/Y;LK4/a;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    const/4 v1, 0x3

    iget-object v2, p0, LR2/r;->I:LU4/w;

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v0, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
