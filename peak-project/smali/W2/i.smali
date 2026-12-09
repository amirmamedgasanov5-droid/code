.class public final synthetic LW2/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:F

.field public final synthetic L:LH0/q;

.field public final synthetic M:I

.field public final synthetic N:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;IFLH0/q;II)V
    .locals 0

    iput p6, p0, LW2/i;->I:I

    iput-object p1, p0, LW2/i;->N:Ljava/lang/Object;

    iput p2, p0, LW2/i;->J:I

    iput p3, p0, LW2/i;->K:F

    iput-object p4, p0, LW2/i;->L:LH0/q;

    iput p5, p0, LW2/i;->M:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, LW2/i;->I:I

    packed-switch v0, :pswitch_data_0

    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LW2/i;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object p1, p0, LW2/i;->N:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    iget v3, p0, LW2/i;->K:F

    iget-object v4, p0, LW2/i;->L:LH0/q;

    iget v2, p0, LW2/i;->J:I

    invoke-static/range {v1 .. v6}, LX2/r;->g(Ljava/lang/String;IFLH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    move-object v4, p1

    check-cast v4, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LW2/i;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v5

    iget v2, p0, LW2/i;->K:F

    iget-object v3, p0, LW2/i;->L:LH0/q;

    iget-object p1, p0, LW2/i;->N:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, LW2/f;

    iget v1, p0, LW2/i;->J:I

    invoke-static/range {v0 .. v5}, LW2/j;->a(LW2/f;IFLH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
