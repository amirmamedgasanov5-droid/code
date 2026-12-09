.class public final synthetic LP2/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:I

.field public final synthetic L:Z

.field public final synthetic M:I

.field public final synthetic N:Ljava/lang/Object;

.field public final synthetic O:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LH0/q;LH0/d;ZLD0/g;II)V
    .locals 1

    .line 1
    const/4 v0, 0x2

    iput v0, p0, LP2/d;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/d;->J:Ljava/lang/Object;

    iput-object p2, p0, LP2/d;->N:Ljava/lang/Object;

    iput-boolean p3, p0, LP2/d;->L:Z

    iput-object p4, p0, LP2/d;->O:Ljava/lang/Object;

    iput p5, p0, LP2/d;->K:I

    iput p6, p0, LP2/d;->M:I

    return-void
.end method

.method public synthetic constructor <init>(LW2/d;Ljava/lang/String;IZLH0/q;I)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, LP2/d;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/d;->N:Ljava/lang/Object;

    iput-object p2, p0, LP2/d;->J:Ljava/lang/Object;

    iput p3, p0, LP2/d;->K:I

    iput-boolean p4, p0, LP2/d;->L:Z

    iput-object p5, p0, LP2/d;->O:Ljava/lang/Object;

    iput p6, p0, LP2/d;->M:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;ZLD1/f;LK4/a;II)V
    .locals 1

    .line 3
    const/4 v0, 0x0

    iput v0, p0, LP2/d;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/d;->J:Ljava/lang/Object;

    iput-boolean p2, p0, LP2/d;->L:Z

    iput-object p3, p0, LP2/d;->N:Ljava/lang/Object;

    iput-object p4, p0, LP2/d;->O:Ljava/lang/Object;

    iput p5, p0, LP2/d;->K:I

    iput p6, p0, LP2/d;->M:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iget v0, p0, LP2/d;->I:I

    packed-switch v0, :pswitch_data_0

    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LP2/d;->K:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object p1, p0, LP2/d;->O:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, LD0/g;

    iget v7, p0, LP2/d;->M:I

    iget-object p1, p0, LP2/d;->J:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, LH0/q;

    iget-object p1, p0, LP2/d;->N:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LH0/d;

    iget-boolean v3, p0, LP2/d;->L:Z

    invoke-static/range {v1 .. v7}, LY/c;->a(LH0/q;LH0/d;ZLD0/g;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LP2/d;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-boolean v3, p0, LP2/d;->L:Z

    iget-object p1, p0, LP2/d;->O:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, LH0/q;

    iget-object p1, p0, LP2/d;->N:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, LW2/d;

    iget-object p1, p0, LP2/d;->J:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    iget v2, p0, LP2/d;->K:I

    invoke-static/range {v0 .. v6}, LW2/s;->b(LW2/d;Ljava/lang/String;IZLH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    move-object v4, p1

    check-cast v4, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LP2/d;->K:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v5

    iget-object p1, p0, LP2/d;->J:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    iget-object p1, p0, LP2/d;->O:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LK4/a;

    iget v6, p0, LP2/d;->M:I

    iget-boolean v1, p0, LP2/d;->L:Z

    iget-object p1, p0, LP2/d;->N:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LD1/f;

    invoke-static/range {v0 .. v6}, LP2/i;->b(Ljava/lang/String;ZLD1/f;LK4/a;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
