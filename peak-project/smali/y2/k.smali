.class public final Ly2/k;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Lx2/k;

.field public final synthetic J:Ly2/p;

.field public final synthetic K:LE0/i;

.field public final synthetic L:LF0/v;

.field public final synthetic M:Ly2/o;


# direct methods
.method public constructor <init>(Lx2/k;Ly2/p;LE0/i;LF0/v;Ly2/o;)V
    .locals 0

    iput-object p1, p0, Ly2/k;->I:Lx2/k;

    iput-object p2, p0, Ly2/k;->J:Ly2/p;

    iput-object p3, p0, Ly2/k;->K:LE0/i;

    iput-object p4, p0, Ly2/k;->L:LF0/v;

    iput-object p5, p0, Ly2/k;->M:Ly2/o;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    and-int/lit8 p2, p2, 0x3

    const/4 v0, 0x2

    if-ne p2, v0, :cond_1

    invoke-virtual {p1}, Lv0/r;->D()Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lv0/r;->U()V

    goto :goto_1

    :cond_1
    :goto_0
    iget-object p2, p0, Ly2/k;->I:Lx2/k;

    invoke-virtual {p1, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, p0, Ly2/k;->J:Ly2/p;

    invoke-virtual {p1, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v0, :cond_2

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne v2, v0, :cond_3

    :cond_2
    new-instance v2, LG1/i;

    iget-object v0, p0, Ly2/k;->L:LF0/v;

    const/16 v3, 0xb

    invoke-direct {v2, v0, p2, v1, v3}, LG1/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p1, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast v2, LK4/c;

    invoke-static {p2, v2, p1}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    new-instance v0, LH1/r;

    iget-object v1, p0, Ly2/k;->M:Ly2/o;

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, p2}, LH1/r;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const v1, -0x1da93fb4

    invoke-static {v1, v0, p1}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/16 v1, 0x180

    iget-object v2, p0, Ly2/k;->K:LE0/i;

    invoke-static {p2, v2, v0, p1, v1}, LP3/m5;->a(Lx2/k;LE0/i;LD0/g;Lv0/r;I)V

    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
