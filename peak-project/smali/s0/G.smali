.class public final Ls0/G;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ls0/C;

.field public final synthetic J:Z


# direct methods
.method public constructor <init>(Ls0/C;Z)V
    .locals 0

    iput-object p1, p0, Ls0/G;->I:Ls0/C;

    iput-boolean p2, p0, Ls0/G;->J:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    move-object v0, p1

    check-cast v0, LQ0/d;

    check-cast p2, LN0/b;

    iget-wide v4, p2, LN0/b;->a:J

    sget-object p1, Ls0/K;->a:Ls0/K;

    iget-object p1, p0, Ls0/G;->I:Ls0/C;

    iget-boolean p2, p0, Ls0/G;->J:Z

    const/4 v1, 0x1

    invoke-virtual {p1, p2, v1}, Ls0/C;->a(ZZ)J

    move-result-wide v1

    sget p1, Ls0/K;->b:F

    invoke-interface {v0, p1}, LD1/c;->o0(F)F

    move-result p1

    const/high16 p2, 0x40000000    # 2.0f

    div-float v3, p1, p2

    const/4 v6, 0x0

    const/16 v7, 0x78

    invoke-static/range {v0 .. v7}, LQ0/d;->W(LQ0/d;JFJLQ0/g;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
