.class public final Ls0/g;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:J

.field public final synthetic J:LY/b0;

.field public final synthetic K:LD0/g;


# direct methods
.method public constructor <init>(JLY/b0;LD0/g;)V
    .locals 0

    iput-wide p1, p0, Ls0/g;->I:J

    iput-object p3, p0, Ls0/g;->J:LY/b0;

    iput-object p4, p0, Ls0/g;->K:LD0/g;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    move-object v4, p1

    check-cast v4, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p1

    and-int/lit8 p1, p1, 0x3

    const/4 p2, 0x2

    if-ne p1, p2, :cond_1

    invoke-virtual {v4}, Lv0/r;->D()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v4}, Lv0/r;->U()V

    goto :goto_1

    :cond_1
    :goto_0
    sget-object p1, Ls0/l0;->a:Lv0/U0;

    invoke-virtual {v4, p1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ls0/k0;

    iget-object v2, p1, Ls0/k0;->m:Lr1/N;

    new-instance p1, LH1/r;

    iget-object p2, p0, Ls0/g;->K:LD0/g;

    iget-object v0, p0, Ls0/g;->J:LY/b0;

    const/4 v1, 0x4

    invoke-direct {p1, v0, v1, p2}, LH1/r;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const p2, 0x4f204156

    invoke-static {p2, p1, v4}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v3

    const/16 v5, 0x180

    iget-wide v0, p0, Ls0/g;->I:J

    invoke-static/range {v0 .. v5}, LP3/y0;->a(JLr1/N;LD0/g;Lv0/r;I)V

    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
