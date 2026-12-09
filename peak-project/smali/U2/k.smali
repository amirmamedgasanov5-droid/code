.class public final LU2/k;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:I

.field public final synthetic N:LT2/t;

.field public final synthetic O:Lv0/Y;


# direct methods
.method public constructor <init>(ILT2/t;Lv0/Y;LB4/d;)V
    .locals 0

    iput p1, p0, LU2/k;->M:I

    iput-object p2, p0, LU2/k;->N:LT2/t;

    iput-object p3, p0, LU2/k;->O:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, LU2/k;

    iget-object v0, p0, LU2/k;->N:LT2/t;

    iget-object v1, p0, LU2/k;->O:Lv0/Y;

    iget v2, p0, LU2/k;->M:I

    invoke-direct {p2, v2, v0, v1, p1}, LU2/k;-><init>(ILT2/t;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget p1, p0, LU2/k;->M:I

    if-lez p1, :cond_0

    iget-object p1, p0, LU2/k;->N:LT2/t;

    invoke-virtual {p1}, LT2/t;->a()Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, LU2/k;->O:Lv0/Y;

    invoke-interface {v0, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LU2/k;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LU2/k;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LU2/k;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
