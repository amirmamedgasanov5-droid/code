.class public final LV2/M0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV2/M0;->M:Landroid/content/Context;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 1

    new-instance p2, LV2/M0;

    iget-object v0, p0, LV2/M0;->M:Landroid/content/Context;

    invoke-direct {p2, v0, p1}, LV2/M0;-><init>(Landroid/content/Context;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    const-string p1, "context"

    iget-object v0, p0, LV2/M0;->M:Landroid/content/Context;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, ""

    invoke-static {v0, p1}, LV2/H;->h(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV2/M0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV2/M0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV2/M0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
