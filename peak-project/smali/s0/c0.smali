.class public final Ls0/c0;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LH0/q;

.field public final synthetic K:Z

.field public final synthetic L:Z

.field public final synthetic M:Ls0/b0;

.field public final synthetic N:LK4/e;

.field public final synthetic O:LW/i;

.field public final synthetic P:I

.field public final synthetic Q:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LH0/q;ZZLs0/b0;LK4/e;LW/i;LO0/P;I)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Ls0/c0;->I:I

    .line 1
    iput-object p1, p0, Ls0/c0;->J:LH0/q;

    iput-boolean p2, p0, Ls0/c0;->K:Z

    iput-boolean p3, p0, Ls0/c0;->L:Z

    iput-object p4, p0, Ls0/c0;->M:Ls0/b0;

    iput-object p5, p0, Ls0/c0;->N:LK4/e;

    iput-object p6, p0, Ls0/c0;->O:LW/i;

    iput-object p7, p0, Ls0/c0;->Q:Ljava/lang/Object;

    iput p8, p0, Ls0/c0;->P:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method

.method public constructor <init>(ZLK4/c;LH0/q;LK4/e;ZLs0/b0;LW/i;I)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Ls0/c0;->I:I

    .line 2
    iput-boolean p1, p0, Ls0/c0;->K:Z

    iput-object p2, p0, Ls0/c0;->Q:Ljava/lang/Object;

    iput-object p3, p0, Ls0/c0;->J:LH0/q;

    iput-object p4, p0, Ls0/c0;->N:LK4/e;

    iput-boolean p5, p0, Ls0/c0;->L:Z

    iput-object p6, p0, Ls0/c0;->M:Ls0/b0;

    iput-object p7, p0, Ls0/c0;->O:LW/i;

    iput p8, p0, Ls0/c0;->P:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    iget v0, p0, Ls0/c0;->I:I

    packed-switch v0, :pswitch_data_0

    move-object v8, p1

    check-cast v8, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, Ls0/c0;->P:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v9

    iget-object v4, p0, Ls0/c0;->M:Ls0/b0;

    iget-object v5, p0, Ls0/c0;->N:LK4/e;

    iget-object v1, p0, Ls0/c0;->J:LH0/q;

    iget-boolean v2, p0, Ls0/c0;->K:Z

    iget-boolean v3, p0, Ls0/c0;->L:Z

    iget-object v6, p0, Ls0/c0;->O:LW/i;

    iget-object p1, p0, Ls0/c0;->Q:Ljava/lang/Object;

    move-object v7, p1

    check-cast v7, LO0/P;

    invoke-static/range {v1 .. v9}, Landroidx/compose/material3/a;->b(LH0/q;ZZLs0/b0;LK4/e;LW/i;LO0/P;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    move-object v7, p1

    check-cast v7, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, Ls0/c0;->P:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v8

    iget-object v3, p0, Ls0/c0;->N:LK4/e;

    iget-boolean v4, p0, Ls0/c0;->L:Z

    iget-boolean v0, p0, Ls0/c0;->K:Z

    iget-object p1, p0, Ls0/c0;->Q:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, LK4/c;

    iget-object v2, p0, Ls0/c0;->J:LH0/q;

    iget-object v5, p0, Ls0/c0;->M:Ls0/b0;

    iget-object v6, p0, Ls0/c0;->O:LW/i;

    invoke-static/range {v0 .. v8}, Landroidx/compose/material3/a;->a(ZLK4/c;LH0/q;LK4/e;ZLs0/b0;LW/i;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
