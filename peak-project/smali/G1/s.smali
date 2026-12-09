.class public final LG1/s;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:Landroid/content/Context;

.field public final synthetic J:LK4/c;

.field public final synthetic K:Lv0/q;

.field public final synthetic L:LE0/k;

.field public final synthetic M:I

.field public final synthetic N:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;LK4/c;Lv0/q;LE0/k;ILandroid/view/View;)V
    .locals 0

    iput-object p1, p0, LG1/s;->I:Landroid/content/Context;

    iput-object p2, p0, LG1/s;->J:LK4/c;

    iput-object p3, p0, LG1/s;->K:Lv0/q;

    iput-object p4, p0, LG1/s;->L:LE0/k;

    iput p5, p0, LG1/s;->M:I

    iput-object p6, p0, LG1/s;->N:Landroid/view/View;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 8

    new-instance v7, LG1/w;

    const-string v0, "null cannot be cast to non-null type androidx.compose.ui.node.Owner"

    iget-object v1, p0, LG1/s;->N:Landroid/view/View;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v6, v1

    check-cast v6, Lg1/s0;

    iget-object v3, p0, LG1/s;->K:Lv0/q;

    iget-object v1, p0, LG1/s;->I:Landroid/content/Context;

    iget-object v2, p0, LG1/s;->J:LK4/c;

    iget-object v4, p0, LG1/s;->L:LE0/k;

    iget v5, p0, LG1/s;->M:I

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, LG1/w;-><init>(Landroid/content/Context;LK4/c;Lv0/q;LE0/k;ILg1/s0;)V

    invoke-virtual {v7}, LG1/n;->getLayoutNode()Lg1/I;

    move-result-object v0

    return-object v0
.end method
