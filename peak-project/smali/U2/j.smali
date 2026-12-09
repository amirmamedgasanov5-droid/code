.class public final LU2/j;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:I

.field public final synthetic N:Lv0/d0;


# direct methods
.method public constructor <init>(ILv0/d0;LB4/d;)V
    .locals 0

    iput p1, p0, LU2/j;->M:I

    iput-object p2, p0, LU2/j;->N:Lv0/d0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, LU2/j;

    iget v0, p0, LU2/j;->M:I

    iget-object v1, p0, LU2/j;->N:Lv0/d0;

    invoke-direct {p2, v0, v1, p1}, LU2/j;-><init>(ILv0/d0;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget p1, p0, LU2/j;->M:I

    if-lez p1, :cond_0

    iget-object p1, p0, LU2/j;->N:Lv0/d0;

    invoke-virtual {p1}, Lv0/d0;->h()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lv0/d0;->i(I)V

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LU2/j;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LU2/j;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LU2/j;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
