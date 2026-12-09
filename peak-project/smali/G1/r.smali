.class public final LG1/r;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LH0/q;

.field public final synthetic K:I

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;

.field public final synthetic N:Ljava/lang/Object;

.field public final synthetic O:Lx4/c;


# direct methods
.method public constructor <init>(LR/x0;LH0/q;LR/z;LK4/c;LD0/g;I)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, LG1/r;->I:I

    .line 1
    iput-object p1, p0, LG1/r;->M:Ljava/lang/Object;

    iput-object p2, p0, LG1/r;->J:LH0/q;

    iput-object p3, p0, LG1/r;->N:Ljava/lang/Object;

    iput-object p4, p0, LG1/r;->L:Ljava/lang/Object;

    iput-object p5, p0, LG1/r;->O:Lx4/c;

    iput p6, p0, LG1/r;->K:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;LH0/q;Ljava/lang/Object;Ljava/lang/Object;Lx4/c;II)V
    .locals 0

    .line 2
    iput p7, p0, LG1/r;->I:I

    iput-object p1, p0, LG1/r;->L:Ljava/lang/Object;

    iput-object p2, p0, LG1/r;->J:LH0/q;

    iput-object p3, p0, LG1/r;->M:Ljava/lang/Object;

    iput-object p4, p0, LG1/r;->N:Ljava/lang/Object;

    iput-object p5, p0, LG1/r;->O:Lx4/c;

    iput p6, p0, LG1/r;->K:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iget v0, p0, LG1/r;->I:I

    packed-switch v0, :pswitch_data_0

    move-object v6, p1

    check-cast v6, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, LG1/r;->K:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v7

    iget-object p1, p0, LG1/r;->O:Lx4/c;

    move-object v5, p1

    check-cast v5, LD0/g;

    iget-object p1, p0, LG1/r;->M:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, LR/x0;

    iget-object v2, p0, LG1/r;->J:LH0/q;

    iget-object p1, p0, LG1/r;->N:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LR/z;

    iget-object p1, p0, LG1/r;->L:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, LK4/c;

    invoke-static/range {v1 .. v7}, LO3/z3;->a(LR/x0;LH0/q;LR/z;LK4/c;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, LG1/r;->K:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object p1, p0, LG1/r;->O:Lx4/c;

    move-object v4, p1

    check-cast v4, LD0/g;

    iget-object v0, p0, LG1/r;->L:Ljava/lang/Object;

    iget-object v1, p0, LG1/r;->J:LH0/q;

    iget-object p1, p0, LG1/r;->M:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LR/z;

    iget-object p1, p0, LG1/r;->N:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, Ljava/lang/String;

    invoke-static/range {v0 .. v6}, LO3/z3;->b(Ljava/lang/Object;LH0/q;LR/z;Ljava/lang/String;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, LG1/r;->K:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object v1, p0, LG1/r;->J:LH0/q;

    iget-object p1, p0, LG1/r;->M:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LK4/c;

    iget-object p1, p0, LG1/r;->L:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, LK4/c;

    iget-object p1, p0, LG1/r;->N:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LK4/c;

    iget-object p1, p0, LG1/r;->O:Lx4/c;

    move-object v4, p1

    check-cast v4, LK4/c;

    invoke-static/range {v0 .. v6}, Landroidx/compose/ui/viewinterop/a;->b(LK4/c;LH0/q;LK4/c;LK4/c;LK4/c;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
