.class public final LQ/v;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LH0/q;

.field public final synthetic K:Z

.field public final synthetic L:I

.field public final synthetic M:Ljava/lang/Object;

.field public final synthetic N:Ljava/lang/Object;

.field public final synthetic O:Ljava/lang/Object;

.field public final synthetic P:LK4/f;


# direct methods
.method public constructor <init>(LH0/q;Ls0/Y;ZLW/i;LK4/f;LK4/f;I)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LQ/v;->I:I

    .line 1
    iput-object p1, p0, LQ/v;->J:LH0/q;

    iput-object p2, p0, LQ/v;->M:Ljava/lang/Object;

    iput-boolean p3, p0, LQ/v;->K:Z

    iput-object p4, p0, LQ/v;->N:Ljava/lang/Object;

    iput-object p5, p0, LQ/v;->O:Ljava/lang/Object;

    iput-object p6, p0, LQ/v;->P:LK4/f;

    iput p7, p0, LQ/v;->L:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method

.method public constructor <init>(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;I)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, LQ/v;->I:I

    .line 2
    iput-boolean p1, p0, LQ/v;->K:Z

    iput-object p2, p0, LQ/v;->J:LH0/q;

    iput-object p3, p0, LQ/v;->M:Ljava/lang/Object;

    iput-object p4, p0, LQ/v;->N:Ljava/lang/Object;

    iput-object p5, p0, LQ/v;->O:Ljava/lang/Object;

    iput-object p6, p0, LQ/v;->P:LK4/f;

    iput p7, p0, LQ/v;->L:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    iget v0, p0, LQ/v;->I:I

    packed-switch v0, :pswitch_data_0

    move-object v7, p1

    check-cast v7, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, LQ/v;->L:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v8

    iget-object p1, p0, LQ/v;->O:Ljava/lang/Object;

    move-object v5, p1

    check-cast v5, LK4/f;

    iget-object v6, p0, LQ/v;->P:LK4/f;

    iget-object v1, p0, LQ/v;->J:LH0/q;

    iget-object p1, p0, LQ/v;->M:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, Ls0/Y;

    iget-boolean v3, p0, LQ/v;->K:Z

    iget-object p1, p0, LQ/v;->N:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, LW/i;

    invoke-static/range {v1 .. v8}, Ls0/W;->d(LH0/q;Ls0/Y;ZLW/i;LK4/f;LK4/f;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    move-object v6, p1

    check-cast v6, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, LQ/v;->L:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v7

    iget-object p1, p0, LQ/v;->P:LK4/f;

    move-object v5, p1

    check-cast v5, LD0/g;

    iget-object p1, p0, LQ/v;->M:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LQ/P;

    iget-object p1, p0, LQ/v;->N:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LQ/Q;

    iget-boolean v0, p0, LQ/v;->K:Z

    iget-object v1, p0, LQ/v;->J:LH0/q;

    iget-object p1, p0, LQ/v;->O:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, Ljava/lang/String;

    invoke-static/range {v0 .. v7}, Landroidx/compose/animation/b;->b(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
