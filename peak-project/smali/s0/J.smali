.class public final Ls0/J;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ls0/K;

.field public final synthetic J:Ls0/Y;

.field public final synthetic K:LH0/q;

.field public final synthetic L:Z

.field public final synthetic M:Ls0/C;

.field public final synthetic N:LK4/e;

.field public final synthetic O:LK4/f;

.field public final synthetic P:F

.field public final synthetic Q:F

.field public final synthetic R:I


# direct methods
.method public constructor <init>(Ls0/K;Ls0/Y;LH0/q;ZLs0/C;LK4/e;LK4/f;FFI)V
    .locals 0

    iput-object p1, p0, Ls0/J;->I:Ls0/K;

    iput-object p2, p0, Ls0/J;->J:Ls0/Y;

    iput-object p3, p0, Ls0/J;->K:LH0/q;

    iput-boolean p4, p0, Ls0/J;->L:Z

    iput-object p5, p0, Ls0/J;->M:Ls0/C;

    iput-object p6, p0, Ls0/J;->N:LK4/e;

    iput-object p7, p0, Ls0/J;->O:LK4/f;

    iput p8, p0, Ls0/J;->P:F

    iput p9, p0, Ls0/J;->Q:F

    iput p10, p0, Ls0/J;->R:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    move-object v9, p1

    check-cast v9, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, Ls0/J;->R:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v10

    iget-object v5, p0, Ls0/J;->N:LK4/e;

    iget-object v6, p0, Ls0/J;->O:LK4/f;

    iget-object v0, p0, Ls0/J;->I:Ls0/K;

    iget-object v1, p0, Ls0/J;->J:Ls0/Y;

    iget-object v2, p0, Ls0/J;->K:LH0/q;

    iget-boolean v3, p0, Ls0/J;->L:Z

    iget-object v4, p0, Ls0/J;->M:Ls0/C;

    iget v7, p0, Ls0/J;->P:F

    iget v8, p0, Ls0/J;->Q:F

    invoke-virtual/range {v0 .. v10}, Ls0/K;->b(Ls0/Y;LH0/q;ZLs0/C;LK4/e;LK4/f;FFLv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
