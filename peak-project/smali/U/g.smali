.class public final synthetic LU/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:I

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;

.field public final synthetic N:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LH0/q;LU/c;LK4/c;II)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, LU/g;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LU/g;->L:Ljava/lang/Object;

    iput-object p2, p0, LU/g;->M:Ljava/lang/Object;

    iput-object p3, p0, LU/g;->N:Ljava/lang/Object;

    iput p4, p0, LU/g;->J:I

    iput p5, p0, LU/g;->K:I

    return-void
.end method

.method public synthetic constructor <init>(La0/i;Ljava/lang/Object;ILjava/lang/Object;I)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, LU/g;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LU/g;->L:Ljava/lang/Object;

    iput-object p2, p0, LU/g;->M:Ljava/lang/Object;

    iput p3, p0, LU/g;->J:I

    iput-object p4, p0, LU/g;->N:Ljava/lang/Object;

    iput p5, p0, LU/g;->K:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILb0/K;LD0/g;I)V
    .locals 1

    .line 3
    const/4 v0, 0x2

    iput v0, p0, LU/g;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LU/g;->L:Ljava/lang/Object;

    iput p2, p0, LU/g;->J:I

    iput-object p3, p0, LU/g;->M:Ljava/lang/Object;

    iput-object p4, p0, LU/g;->N:Ljava/lang/Object;

    iput p5, p0, LU/g;->K:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, LU/g;->I:I

    packed-switch v0, :pswitch_data_0

    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LU/g;->K:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object v1, p0, LU/g;->L:Ljava/lang/Object;

    iget-object p1, p0, LU/g;->N:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, LD0/g;

    iget v2, p0, LU/g;->J:I

    iget-object p1, p0, LU/g;->M:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, Lb0/K;

    invoke-static/range {v1 .. v6}, Lb0/D;->b(Ljava/lang/Object;ILb0/K;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    move-object v4, p1

    check-cast v4, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LU/g;->K:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v5

    iget-object p1, p0, LU/g;->L:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, La0/i;

    iget-object v3, p0, LU/g;->N:Ljava/lang/Object;

    iget-object v1, p0, LU/g;->M:Ljava/lang/Object;

    iget v2, p0, LU/g;->J:I

    invoke-static/range {v0 .. v5}, Lb0/D;->d(La0/i;Ljava/lang/Object;ILjava/lang/Object;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    move-object v3, p1

    check-cast v3, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LU/g;->J:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v4

    iget-object p1, p0, LU/g;->N:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LK4/c;

    iget v5, p0, LU/g;->K:I

    iget-object p1, p0, LU/g;->L:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, LH0/q;

    iget-object p1, p0, LU/g;->M:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, LU/c;

    invoke-static/range {v0 .. v5}, LU/j;->b(LH0/q;LU/c;LK4/c;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
