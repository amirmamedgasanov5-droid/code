.class public final synthetic LD0/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;

.field public final synthetic N:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LR2/b;LK4/a;LK4/a;LK4/a;I)V
    .locals 1

    .line 1
    const/4 v0, 0x2

    iput v0, p0, LD0/c;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LD0/c;->K:Ljava/lang/Object;

    iput-object p2, p0, LD0/c;->N:Ljava/lang/Object;

    iput-object p3, p0, LD0/c;->L:Ljava/lang/Object;

    iput-object p4, p0, LD0/c;->M:Ljava/lang/Object;

    iput p5, p0, LD0/c;->J:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 0

    .line 2
    iput p6, p0, LD0/c;->I:I

    iput-object p1, p0, LD0/c;->K:Ljava/lang/Object;

    iput-object p2, p0, LD0/c;->L:Ljava/lang/Object;

    iput-object p3, p0, LD0/c;->M:Ljava/lang/Object;

    iput-object p4, p0, LD0/c;->N:Ljava/lang/Object;

    iput p5, p0, LD0/c;->J:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, LD0/c;->I:I

    packed-switch v0, :pswitch_data_0

    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LD0/c;->J:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object p1, p0, LD0/c;->M:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, Lb0/N;

    iget-object p1, p0, LD0/c;->N:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, La0/l;

    iget-object p1, p0, LD0/c;->K:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, LQ4/g;

    iget-object p1, p0, LD0/c;->L:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LH0/q;

    invoke-static/range {v1 .. v6}, Lb0/D;->a(LQ4/g;LH0/q;Lb0/N;La0/l;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    move-object v4, p1

    check-cast v4, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p1, p0, LD0/c;->J:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v5

    iget-object p1, p0, LD0/c;->K:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    iget-object p1, p0, LD0/c;->L:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, LK4/e;

    iget-object p1, p0, LD0/c;->M:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LK4/e;

    iget-object p1, p0, LD0/c;->N:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LK4/a;

    invoke-static/range {v0 .. v5}, LX2/r;->b(Ljava/lang/String;LK4/e;LK4/e;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    move-object v4, p1

    check-cast v4, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p1, p0, LD0/c;->J:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v5

    iget-object p1, p0, LD0/c;->K:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    iget-object p1, p0, LD0/c;->L:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    iget-object p1, p0, LD0/c;->M:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, Ljava/lang/String;

    iget-object p1, p0, LD0/c;->N:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LK4/a;

    invoke-static/range {v0 .. v5}, LV2/H;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    move-object v4, p1

    check-cast v4, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LD0/c;->J:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v5

    iget-object p1, p0, LD0/c;->L:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LK4/a;

    iget-object p1, p0, LD0/c;->M:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LK4/a;

    iget-object p1, p0, LD0/c;->K:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, LR2/b;

    iget-object p1, p0, LD0/c;->N:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, LK4/a;

    invoke-static/range {v0 .. v5}, LR2/a;->b(LR2/b;LK4/a;LK4/a;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_3
    move-object v4, p1

    check-cast v4, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p1, p0, LD0/c;->J:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v5

    iget-object p1, p0, LD0/c;->K:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, LL2/f;

    iget-object p1, p0, LD0/c;->L:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, LP2/F;

    iget-object p1, p0, LD0/c;->M:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, LP2/G;

    iget-object p1, p0, LD0/c;->N:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LK4/c;

    invoke-static/range {v0 .. v5}, LP2/E;->g(LL2/f;LP2/F;LP2/G;LK4/c;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_4
    move-object v4, p1

    check-cast v4, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LD0/c;->J:I

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result p1

    or-int/lit8 v5, p1, 0x1

    iget-object p1, p0, LD0/c;->L:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Lm0/b;

    iget-object p1, p0, LD0/c;->M:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, Lm0/e;

    iget-object p1, p0, LD0/c;->N:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LK4/a;

    iget-object p1, p0, LD0/c;->K:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, LD0/g;

    invoke-virtual/range {v0 .. v5}, LD0/g;->g(Lm0/b;Lm0/e;LK4/a;Lv0/r;I)Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
