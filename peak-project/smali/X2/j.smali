.class public final LX2/j;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:[I

.field public final synthetic N:LX2/c;

.field public final synthetic O:LL2/j;

.field public final synthetic P:Lv0/Y;


# direct methods
.method public constructor <init>([ILX2/c;LL2/j;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/j;->M:[I

    iput-object p2, p0, LX2/j;->N:LX2/c;

    iput-object p3, p0, LX2/j;->O:LL2/j;

    iput-object p4, p0, LX2/j;->P:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, LX2/j;

    iget-object v3, p0, LX2/j;->O:LL2/j;

    iget-object v4, p0, LX2/j;->P:Lv0/Y;

    iget-object v1, p0, LX2/j;->M:[I

    iget-object v2, p0, LX2/j;->N:LX2/c;

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LX2/j;-><init>([ILX2/c;LL2/j;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LX2/j;->P:Lv0/Y;

    invoke-static {p1}, LX2/q;->b(Lv0/Y;)I

    move-result v0

    iget-object v1, p0, LX2/j;->M:[I

    const/4 v2, 0x0

    aput v0, v1, v2

    invoke-static {p1}, LX2/q;->b(Lv0/Y;)I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    iget-object p1, p0, LX2/j;->N:LX2/c;

    invoke-virtual {p1}, LX2/c;->b()V

    iget-object p1, p0, LX2/j;->O:LL2/j;

    invoke-virtual {p1}, LL2/j;->f()V

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/j;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/j;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/j;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
