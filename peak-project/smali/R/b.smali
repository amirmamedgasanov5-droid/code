.class public final LR/b;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic M:LR/c;

.field public final synthetic N:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LR/c;Ljava/lang/Object;LB4/d;)V
    .locals 0

    iput-object p1, p0, LR/b;->M:LR/c;

    iput-object p2, p0, LR/b;->N:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LR/b;->M:LR/c;

    invoke-static {p1}, LR/c;->a(LR/c;)V

    iget-object v0, p0, LR/b;->N:Ljava/lang/Object;

    invoke-virtual {p1, v0}, LR/c;->c(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p1, LR/c;->c:LR/m;

    iget-object v1, v1, LR/m;->J:Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object p1, p1, LR/c;->e:Lv0/g0;

    invoke-virtual {p1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, LB4/d;

    new-instance v0, LR/b;

    iget-object v1, p0, LR/b;->M:LR/c;

    iget-object v2, p0, LR/b;->N:Ljava/lang/Object;

    invoke-direct {v0, v1, v2, p1}, LR/b;-><init>(LR/c;Ljava/lang/Object;LB4/d;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {v0, p1}, LR/b;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method
