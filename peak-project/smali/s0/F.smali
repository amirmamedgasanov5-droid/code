.class public final Ls0/F;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ls0/K;

.field public final synthetic J:LW/i;

.field public final synthetic K:LH0/q;

.field public final synthetic L:Ls0/C;

.field public final synthetic M:Z

.field public final synthetic N:J

.field public final synthetic O:I


# direct methods
.method public constructor <init>(Ls0/K;LW/i;LH0/q;Ls0/C;ZJI)V
    .locals 0

    iput-object p1, p0, Ls0/F;->I:Ls0/K;

    iput-object p2, p0, Ls0/F;->J:LW/i;

    iput-object p3, p0, Ls0/F;->K:LH0/q;

    iput-object p4, p0, Ls0/F;->L:Ls0/C;

    iput-boolean p5, p0, Ls0/F;->M:Z

    iput-wide p6, p0, Ls0/F;->N:J

    iput p8, p0, Ls0/F;->O:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    move-object v7, p1

    check-cast v7, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, Ls0/F;->O:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v8

    iget-object v2, p0, Ls0/F;->K:LH0/q;

    iget-object v3, p0, Ls0/F;->L:Ls0/C;

    iget-object v0, p0, Ls0/F;->I:Ls0/K;

    iget-object v1, p0, Ls0/F;->J:LW/i;

    iget-boolean v4, p0, Ls0/F;->M:Z

    iget-wide v5, p0, Ls0/F;->N:J

    invoke-virtual/range {v0 .. v8}, Ls0/K;->a(LW/i;LH0/q;Ls0/C;ZJLv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
