.class public final LV/K0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:J


# direct methods
.method public constructor <init>(JLB4/d;)V
    .locals 0

    iput-wide p1, p0, LV/K0;->N:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance v0, LV/K0;

    iget-wide v1, p0, LV/K0;->N:J

    invoke-direct {v0, v1, v2, p1}, LV/K0;-><init>(JLB4/d;)V

    iput-object p2, v0, LV/K0;->M:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV/K0;->M:Ljava/lang/Object;

    check-cast p1, LV/U0;

    iget-object p1, p1, LV/U0;->a:LV/X0;

    iget-object v0, p1, LV/X0;->k:LV/z0;

    const/4 v1, 0x1

    iget-wide v2, p0, LV/K0;->N:J

    invoke-virtual {p1, v0, v2, v3, v1}, LV/X0;->c(LV/z0;JI)J

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LV/U0;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/K0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/K0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/K0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
