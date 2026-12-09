.class public final synthetic LP2/L;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:I

.field public final synthetic L:LK4/a;

.field public final synthetic M:I

.field public final synthetic N:Ljava/lang/Object;

.field public final synthetic O:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LP2/j0;ILK4/a;LK4/e;LK4/a;I)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, LP2/L;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/L;->J:Ljava/lang/Object;

    iput p2, p0, LP2/L;->K:I

    iput-object p3, p0, LP2/L;->L:LK4/a;

    iput-object p4, p0, LP2/L;->O:Ljava/lang/Object;

    iput-object p5, p0, LP2/L;->N:Ljava/lang/Object;

    iput p6, p0, LP2/L;->M:I

    return-void
.end method

.method public synthetic constructor <init>(LP2/j0;LY2/f;ILK4/c;LK4/a;I)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, LP2/L;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/L;->J:Ljava/lang/Object;

    iput-object p2, p0, LP2/L;->N:Ljava/lang/Object;

    iput p3, p0, LP2/L;->K:I

    iput-object p4, p0, LP2/L;->O:Ljava/lang/Object;

    iput-object p5, p0, LP2/L;->L:LK4/a;

    iput p6, p0, LP2/L;->M:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;LK4/c;LK4/a;Ljava/lang/String;II)V
    .locals 1

    .line 3
    const/4 v0, 0x2

    iput v0, p0, LP2/L;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/L;->J:Ljava/lang/Object;

    iput-object p2, p0, LP2/L;->N:Ljava/lang/Object;

    iput-object p3, p0, LP2/L;->L:LK4/a;

    iput-object p4, p0, LP2/L;->O:Ljava/lang/Object;

    iput p5, p0, LP2/L;->K:I

    iput p6, p0, LP2/L;->M:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iget v0, p0, LP2/L;->I:I

    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LP2/L;->K:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object p1, p0, LP2/L;->O:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, Ljava/lang/String;

    iget v7, p0, LP2/L;->M:I

    iget-object p1, p0, LP2/L;->J:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    iget-object p1, p0, LP2/L;->N:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LK4/c;

    iget-object v3, p0, LP2/L;->L:LK4/a;

    invoke-static/range {v1 .. v7}, LX2/q;->a(Ljava/lang/String;LK4/c;LK4/a;Ljava/lang/String;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p1, p0, LP2/L;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object p1, p0, LP2/L;->J:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, LP2/j0;

    iget-object p1, p0, LP2/L;->N:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, LY2/f;

    iget v2, p0, LP2/L;->K:I

    iget-object p1, p0, LP2/L;->O:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LK4/c;

    iget-object v4, p0, LP2/L;->L:LK4/a;

    invoke-static/range {v0 .. v6}, LP2/i0;->f(LP2/j0;LY2/f;ILK4/c;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p1, p0, LP2/L;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object p1, p0, LP2/L;->J:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, LP2/j0;

    iget v1, p0, LP2/L;->K:I

    iget-object v2, p0, LP2/L;->L:LK4/a;

    iget-object p1, p0, LP2/L;->O:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LK4/e;

    iget-object p1, p0, LP2/L;->N:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, LK4/a;

    invoke-static/range {v0 .. v6}, LP2/i0;->g(LP2/j0;ILK4/a;LK4/e;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
