.class public final Ls0/L;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ls0/Y;

.field public final synthetic J:LH0/q;

.field public final synthetic K:Z

.field public final synthetic L:Ls0/C;

.field public final synthetic M:LW/i;

.field public final synthetic N:LK4/f;

.field public final synthetic O:LK4/f;

.field public final synthetic P:I


# direct methods
.method public constructor <init>(Ls0/Y;LH0/q;ZLs0/C;LW/i;LK4/f;LK4/f;I)V
    .locals 0

    iput-object p1, p0, Ls0/L;->I:Ls0/Y;

    iput-object p2, p0, Ls0/L;->J:LH0/q;

    iput-boolean p3, p0, Ls0/L;->K:Z

    iput-object p4, p0, Ls0/L;->L:Ls0/C;

    iput-object p5, p0, Ls0/L;->M:LW/i;

    iput-object p6, p0, Ls0/L;->N:LK4/f;

    iput-object p7, p0, Ls0/L;->O:LK4/f;

    iput p8, p0, Ls0/L;->P:I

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

    iget p1, p0, Ls0/L;->P:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v8

    iget-object v0, p0, Ls0/L;->I:Ls0/Y;

    iget-object v3, p0, Ls0/L;->L:Ls0/C;

    iget-object v4, p0, Ls0/L;->M:LW/i;

    iget-object v1, p0, Ls0/L;->J:LH0/q;

    iget-boolean v2, p0, Ls0/L;->K:Z

    iget-object v5, p0, Ls0/L;->N:LK4/f;

    iget-object v6, p0, Ls0/L;->O:LK4/f;

    invoke-static/range {v0 .. v8}, Ls0/W;->c(Ls0/Y;LH0/q;ZLs0/C;LW/i;LK4/f;LK4/f;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
