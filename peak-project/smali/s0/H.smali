.class public final Ls0/H;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/f;


# static fields
.field public static final I:Ls0/H;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ls0/H;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/l;-><init>(I)V

    sput-object v0, Ls0/H;->I:Ls0/H;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    move-object v0, p1

    check-cast v0, LQ0/d;

    check-cast p2, LN0/b;

    iget-wide v4, p2, LN0/b;->a:J

    check-cast p3, LO0/u;

    sget p1, Ls0/K;->c:F

    invoke-interface {v0, p1}, LD1/c;->o0(F)F

    move-result p1

    const/high16 p2, 0x40000000    # 2.0f

    div-float v3, p1, p2

    const/4 v6, 0x0

    const/16 v7, 0x78

    iget-wide v1, p3, LO0/u;->a:J

    invoke-static/range {v0 .. v7}, LQ0/d;->W(LQ0/d;JFJLQ0/g;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
