.class public final LQ/u;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Z

.field public final synthetic K:LH0/q;

.field public final synthetic L:LQ/P;

.field public final synthetic M:LQ/Q;

.field public final synthetic N:Ljava/lang/String;

.field public final synthetic O:LD0/g;

.field public final synthetic P:I

.field public final synthetic Q:I


# direct methods
.method public synthetic constructor <init>(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;III)V
    .locals 0

    iput p9, p0, LQ/u;->I:I

    iput-boolean p1, p0, LQ/u;->J:Z

    iput-object p2, p0, LQ/u;->K:LH0/q;

    iput-object p3, p0, LQ/u;->L:LQ/P;

    iput-object p4, p0, LQ/u;->M:LQ/Q;

    iput-object p5, p0, LQ/u;->N:Ljava/lang/String;

    iput-object p6, p0, LQ/u;->O:LD0/g;

    iput p7, p0, LQ/u;->P:I

    iput p8, p0, LQ/u;->Q:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    iget v0, p0, LQ/u;->I:I

    packed-switch v0, :pswitch_data_0

    move-object v7, p1

    check-cast v7, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, LQ/u;->P:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v8

    iget-object v6, p0, LQ/u;->O:LD0/g;

    iget-object v4, p0, LQ/u;->M:LQ/Q;

    iget v9, p0, LQ/u;->Q:I

    iget-boolean v1, p0, LQ/u;->J:Z

    iget-object v2, p0, LQ/u;->K:LH0/q;

    iget-object v3, p0, LQ/u;->L:LQ/P;

    iget-object v5, p0, LQ/u;->N:Ljava/lang/String;

    invoke-static/range {v1 .. v9}, Landroidx/compose/animation/b;->d(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    move-object v6, p1

    check-cast v6, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, LQ/u;->P:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v7

    iget-object v5, p0, LQ/u;->O:LD0/g;

    iget-object v3, p0, LQ/u;->M:LQ/Q;

    iget v8, p0, LQ/u;->Q:I

    iget-boolean v0, p0, LQ/u;->J:Z

    iget-object v1, p0, LQ/u;->K:LH0/q;

    iget-object v2, p0, LQ/u;->L:LQ/P;

    iget-object v4, p0, LQ/u;->N:Ljava/lang/String;

    invoke-static/range {v0 .. v8}, Landroidx/compose/animation/b;->c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
