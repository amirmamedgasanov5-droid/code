.class public final Ls0/P;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:F

.field public final synthetic J:LK4/c;

.field public final synthetic K:LH0/q;

.field public final synthetic L:Z

.field public final synthetic M:LK4/a;

.field public final synthetic N:Ls0/C;

.field public final synthetic O:LW/i;

.field public final synthetic P:I

.field public final synthetic Q:LK4/f;

.field public final synthetic R:LK4/f;

.field public final synthetic S:LP4/a;

.field public final synthetic T:I

.field public final synthetic U:I


# direct methods
.method public constructor <init>(FLK4/c;LH0/q;ZLK4/a;Ls0/C;LW/i;ILK4/f;LK4/f;LP4/a;II)V
    .locals 0

    iput p1, p0, Ls0/P;->I:F

    iput-object p2, p0, Ls0/P;->J:LK4/c;

    iput-object p3, p0, Ls0/P;->K:LH0/q;

    iput-boolean p4, p0, Ls0/P;->L:Z

    iput-object p5, p0, Ls0/P;->M:LK4/a;

    iput-object p6, p0, Ls0/P;->N:Ls0/C;

    iput-object p7, p0, Ls0/P;->O:LW/i;

    iput p8, p0, Ls0/P;->P:I

    iput-object p9, p0, Ls0/P;->Q:LK4/f;

    iput-object p10, p0, Ls0/P;->R:LK4/f;

    iput-object p11, p0, Ls0/P;->S:LP4/a;

    iput p12, p0, Ls0/P;->T:I

    iput p13, p0, Ls0/P;->U:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 15

    move-object v0, p0

    move-object/from16 v12, p1

    check-cast v12, Lv0/r;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    iget v1, v0, Ls0/P;->T:I

    or-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Lv0/b;->B(I)I

    move-result v13

    iget v1, v0, Ls0/P;->U:I

    invoke-static {v1}, Lv0/b;->B(I)I

    move-result v14

    iget v8, v0, Ls0/P;->P:I

    iget-object v9, v0, Ls0/P;->Q:LK4/f;

    iget v1, v0, Ls0/P;->I:F

    iget-object v2, v0, Ls0/P;->J:LK4/c;

    iget-object v3, v0, Ls0/P;->K:LH0/q;

    iget-boolean v4, v0, Ls0/P;->L:Z

    iget-object v5, v0, Ls0/P;->M:LK4/a;

    iget-object v6, v0, Ls0/P;->N:Ls0/C;

    iget-object v7, v0, Ls0/P;->O:LW/i;

    iget-object v10, v0, Ls0/P;->R:LK4/f;

    iget-object v11, v0, Ls0/P;->S:LP4/a;

    invoke-static/range {v1 .. v14}, Ls0/W;->a(FLK4/c;LH0/q;ZLK4/a;Ls0/C;LW/i;ILK4/f;LK4/f;LP4/a;Lv0/r;II)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
