.class public final synthetic LM2/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:LK4/c;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:I

.field public final synthetic N:Ljava/lang/Object;

.field public final synthetic O:Ljava/lang/Object;

.field public final synthetic P:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILK4/c;LK4/a;Ls4/b;LH0/q;Ljava/lang/Integer;I)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LM2/y;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LM2/y;->J:I

    iput-object p2, p0, LM2/y;->K:LK4/c;

    iput-object p3, p0, LM2/y;->N:Ljava/lang/Object;

    iput-object p4, p0, LM2/y;->O:Ljava/lang/Object;

    iput-object p5, p0, LM2/y;->L:Ljava/lang/Object;

    iput-object p6, p0, LM2/y;->P:Ljava/lang/Object;

    iput p7, p0, LM2/y;->M:I

    return-void
.end method

.method public synthetic constructor <init>(LP2/b;LT/H0;ILK4/c;LK4/c;LK4/c;I)V
    .locals 1

    .line 2
    const/4 v0, 0x2

    iput v0, p0, LM2/y;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM2/y;->N:Ljava/lang/Object;

    iput-object p2, p0, LM2/y;->O:Ljava/lang/Object;

    iput p3, p0, LM2/y;->J:I

    iput-object p4, p0, LM2/y;->K:LK4/c;

    iput-object p5, p0, LM2/y;->P:Ljava/lang/Object;

    iput-object p6, p0, LM2/y;->L:Ljava/lang/Object;

    iput p7, p0, LM2/y;->M:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;ILK4/c;LN2/a;LD0/g;LH0/q;I)V
    .locals 1

    .line 3
    const/4 v0, 0x0

    iput v0, p0, LM2/y;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM2/y;->N:Ljava/lang/Object;

    iput p2, p0, LM2/y;->J:I

    iput-object p3, p0, LM2/y;->K:LK4/c;

    iput-object p4, p0, LM2/y;->O:Ljava/lang/Object;

    iput-object p5, p0, LM2/y;->P:Ljava/lang/Object;

    iput-object p6, p0, LM2/y;->L:Ljava/lang/Object;

    iput p7, p0, LM2/y;->M:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    iget v0, p0, LM2/y;->I:I

    packed-switch v0, :pswitch_data_0

    move-object v7, p1

    check-cast v7, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LM2/y;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v8

    iget-object p1, p0, LM2/y;->P:Ljava/lang/Object;

    move-object v5, p1

    check-cast v5, LK4/c;

    iget-object p1, p0, LM2/y;->L:Ljava/lang/Object;

    move-object v6, p1

    check-cast v6, LK4/c;

    iget-object p1, p0, LM2/y;->N:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, LP2/b;

    iget-object p1, p0, LM2/y;->O:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LT/H0;

    iget v3, p0, LM2/y;->J:I

    iget-object v4, p0, LM2/y;->K:LK4/c;

    invoke-static/range {v1 .. v8}, LP2/i;->a(LP2/b;LT/H0;ILK4/c;LK4/c;LK4/c;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    move-object v6, p1

    check-cast v6, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LM2/y;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v7

    iget-object p1, p0, LM2/y;->O:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, Ls4/b;

    iget-object p1, p0, LM2/y;->L:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, LH0/q;

    iget-object p1, p0, LM2/y;->P:Ljava/lang/Object;

    move-object v5, p1

    check-cast v5, Ljava/lang/Integer;

    iget v0, p0, LM2/y;->J:I

    iget-object v1, p0, LM2/y;->K:LK4/c;

    iget-object p1, p0, LM2/y;->N:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LK4/a;

    invoke-static/range {v0 .. v7}, LM2/a0;->a(ILK4/c;LK4/a;Ls4/b;LH0/q;Ljava/lang/Integer;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    move-object v6, p1

    check-cast v6, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LM2/y;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v7

    iget-object p1, p0, LM2/y;->N:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    iget-object p1, p0, LM2/y;->P:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, LD0/g;

    iget-object p1, p0, LM2/y;->L:Ljava/lang/Object;

    move-object v5, p1

    check-cast v5, LH0/q;

    iget v1, p0, LM2/y;->J:I

    iget-object v2, p0, LM2/y;->K:LK4/c;

    iget-object p1, p0, LM2/y;->O:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LN2/a;

    invoke-static/range {v0 .. v7}, LM2/I;->a(Ljava/util/List;ILK4/c;LN2/a;LD0/g;LH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
