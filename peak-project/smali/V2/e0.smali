.class public final LV2/e0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:Landroid/content/Context;

.field public final synthetic N:LQ2/e;


# direct methods
.method public constructor <init>(Landroid/content/Context;LQ2/e;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV2/e0;->M:Landroid/content/Context;

    iput-object p2, p0, LV2/e0;->N:LQ2/e;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, LV2/e0;

    iget-object v0, p0, LV2/e0;->M:Landroid/content/Context;

    iget-object v1, p0, LV2/e0;->N:LQ2/e;

    invoke-direct {p2, v0, v1, p1}, LV2/e0;-><init>(Landroid/content/Context;LQ2/e;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object p1, LJ2/a;->a:LJ2/a;

    iget-object v0, p0, LV2/e0;->M:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "getApplicationContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, LV2/e0;->N:LQ2/e;

    iget-object v1, v1, LQ2/e;->a:LQ2/g;

    iget-object v2, v1, LQ2/g;->a:Ljava/lang/String;

    iget-object v3, v1, LQ2/g;->e:Ljava/lang/String;

    iget-object v1, v1, LQ2/g;->b:Ljava/lang/String;

    invoke-virtual {p1, v0, v2, v3, v1}, LJ2/a;->h(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV2/e0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV2/e0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV2/e0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
