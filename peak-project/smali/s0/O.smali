.class public final Ls0/O;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:F

.field public final synthetic J:LK4/c;

.field public final synthetic K:LH0/q;

.field public final synthetic L:Z

.field public final synthetic M:LP4/a;

.field public final synthetic N:I

.field public final synthetic O:LK4/a;

.field public final synthetic P:Ls0/C;

.field public final synthetic Q:LW/i;

.field public final synthetic R:I


# direct methods
.method public constructor <init>(FLK4/c;LH0/q;ZLP4/a;ILK4/a;Ls0/C;LW/i;I)V
    .locals 0

    iput p1, p0, Ls0/O;->I:F

    iput-object p2, p0, Ls0/O;->J:LK4/c;

    iput-object p3, p0, Ls0/O;->K:LH0/q;

    iput-boolean p4, p0, Ls0/O;->L:Z

    iput-object p5, p0, Ls0/O;->M:LP4/a;

    iput p6, p0, Ls0/O;->N:I

    iput-object p7, p0, Ls0/O;->O:LK4/a;

    iput-object p8, p0, Ls0/O;->P:Ls0/C;

    iput-object p9, p0, Ls0/O;->Q:LW/i;

    iput p10, p0, Ls0/O;->R:I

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

    iget p1, p0, Ls0/O;->R:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v10

    iget v5, p0, Ls0/O;->N:I

    iget-object v6, p0, Ls0/O;->O:LK4/a;

    iget v0, p0, Ls0/O;->I:F

    iget-object v1, p0, Ls0/O;->J:LK4/c;

    iget-object v2, p0, Ls0/O;->K:LH0/q;

    iget-boolean v3, p0, Ls0/O;->L:Z

    iget-object v4, p0, Ls0/O;->M:LP4/a;

    iget-object v7, p0, Ls0/O;->P:Ls0/C;

    iget-object v8, p0, Ls0/O;->Q:LW/i;

    invoke-static/range {v0 .. v10}, Ls0/W;->b(FLK4/c;LH0/q;ZLP4/a;ILK4/a;Ls0/C;LW/i;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
