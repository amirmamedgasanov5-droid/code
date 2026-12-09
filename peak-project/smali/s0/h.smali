.class public final Ls0/h;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/a;

.field public final synthetic K:LH0/q;

.field public final synthetic L:Z

.field public final synthetic M:LO0/P;

.field public final synthetic N:Ls0/a;

.field public final synthetic O:LY/b0;

.field public final synthetic P:LW/i;

.field public final synthetic Q:LD0/g;

.field public final synthetic R:I


# direct methods
.method public synthetic constructor <init>(LK4/a;LH0/q;ZLO0/P;Ls0/a;Ls0/w;LY/b0;LW/i;LD0/g;II)V
    .locals 0

    iput p11, p0, Ls0/h;->I:I

    iput-object p1, p0, Ls0/h;->J:LK4/a;

    iput-object p2, p0, Ls0/h;->K:LH0/q;

    iput-boolean p3, p0, Ls0/h;->L:Z

    iput-object p4, p0, Ls0/h;->M:LO0/P;

    iput-object p5, p0, Ls0/h;->N:Ls0/a;

    iput-object p7, p0, Ls0/h;->O:LY/b0;

    iput-object p8, p0, Ls0/h;->P:LW/i;

    iput-object p9, p0, Ls0/h;->Q:LD0/g;

    iput p10, p0, Ls0/h;->R:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    iget v0, p0, Ls0/h;->I:I

    packed-switch v0, :pswitch_data_0

    move-object v10, p1

    check-cast v10, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, Ls0/h;->R:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v11

    iget-object v9, p0, Ls0/h;->Q:LD0/g;

    const/4 v6, 0x0

    iget-object v7, p0, Ls0/h;->O:LY/b0;

    iget-object v1, p0, Ls0/h;->J:LK4/a;

    iget-object v2, p0, Ls0/h;->K:LH0/q;

    iget-boolean v3, p0, Ls0/h;->L:Z

    iget-object v4, p0, Ls0/h;->M:LO0/P;

    iget-object v5, p0, Ls0/h;->N:Ls0/a;

    iget-object v8, p0, Ls0/h;->P:LW/i;

    invoke-static/range {v1 .. v11}, Ls0/w;->b(LK4/a;LH0/q;ZLO0/P;Ls0/a;Ls0/w;LY/b0;LW/i;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    move-object v9, p1

    check-cast v9, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, Ls0/h;->R:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v10

    iget-object v8, p0, Ls0/h;->Q:LD0/g;

    const/4 v5, 0x0

    iget-object v6, p0, Ls0/h;->O:LY/b0;

    iget-object v0, p0, Ls0/h;->J:LK4/a;

    iget-object v1, p0, Ls0/h;->K:LH0/q;

    iget-boolean v2, p0, Ls0/h;->L:Z

    iget-object v3, p0, Ls0/h;->M:LO0/P;

    iget-object v4, p0, Ls0/h;->N:Ls0/a;

    iget-object v7, p0, Ls0/h;->P:LW/i;

    invoke-static/range {v0 .. v10}, Ls0/w;->a(LK4/a;LH0/q;ZLO0/P;Ls0/a;Ls0/w;LY/b0;LW/i;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
