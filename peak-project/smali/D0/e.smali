.class public final synthetic LD0/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;LD0/g;II)V
    .locals 0

    .line 1
    iput p4, p0, LD0/e;->I:I

    iput-object p1, p0, LD0/e;->L:Ljava/lang/Object;

    iput-object p2, p0, LD0/e;->K:Ljava/lang/Object;

    iput p3, p0, LD0/e;->J:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 0

    .line 2
    iput p4, p0, LD0/e;->I:I

    iput-object p1, p0, LD0/e;->K:Ljava/lang/Object;

    iput-object p2, p0, LD0/e;->L:Ljava/lang/Object;

    iput p3, p0, LD0/e;->J:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LD0/e;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->L:Ljava/lang/Object;

    check-cast v0, [Lq/u0;

    iget-object v1, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v1, LD0/g;

    invoke-static {v0, v1, p1, p2}, Lv0/b;->b([Lq/u0;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v0, Lq/u0;

    iget-object v1, p0, LD0/e;->L:Ljava/lang/Object;

    check-cast v1, LK4/e;

    invoke-static {v0, v1, p1, p2}, Lv0/b;->a(Lq/u0;LK4/e;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v0, Lk0/q;

    iget-object v1, p0, LD0/e;->L:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1, p1, p2}, Lk0/q;->a(Landroid/graphics/drawable/Drawable;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v0, Li0/g;

    iget-object v1, p0, LD0/e;->L:Ljava/lang/Object;

    check-cast v1, Li0/c;

    invoke-static {v0, v1, p1, p2}, Lk0/l;->a(Li0/g;Li0/c;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_3
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->L:Ljava/lang/Object;

    check-cast v0, Lq0/Z;

    iget-object v1, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v1, LD0/g;

    invoke-static {v0, v1, p1, p2}, Lf0/O;->c(Lq0/Z;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    iget-object v1, p0, LD0/e;->L:Ljava/lang/Object;

    check-cast v1, LH0/q;

    invoke-static {v0, v1, p1, p2}, LX2/X;->a(Ljava/lang/Boolean;LH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_5
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v0, LX2/T;

    iget-object v1, p0, LD0/e;->L:Ljava/lang/Object;

    check-cast v1, LH0/q;

    invoke-static {v0, v1, p1, p2}, LX2/X;->b(LX2/T;LH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_6
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v0, LX2/Q;

    iget-object v1, p0, LD0/e;->L:Ljava/lang/Object;

    check-cast v1, LH0/q;

    invoke-static {v0, v1, p1, p2}, LX2/P;->b(LX2/Q;LH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_7
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v0, LX2/H;

    iget-object v1, p0, LD0/e;->L:Ljava/lang/Object;

    check-cast v1, LH0/q;

    invoke-static {v0, v1, p1, p2}, LX2/q;->l(LX2/H;LH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_8
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v0, LX2/G;

    iget-object v1, p0, LD0/e;->L:Ljava/lang/Object;

    check-cast v1, LK4/a;

    invoke-static {v0, v1, p1, p2}, LX2/q;->f(LX2/G;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_9
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v0, LW2/c;

    iget-object v1, p0, LD0/e;->L:Ljava/lang/Object;

    check-cast v1, LH0/q;

    invoke-static {v0, v1, p1, p2}, LW2/s;->a(LW2/c;LH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_a
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v0, LV2/l;

    iget-object v1, p0, LD0/e;->L:Ljava/lang/Object;

    check-cast v1, LH0/q;

    invoke-static {v0, v1, p1, p2}, LV2/y;->a(LV2/l;LH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_b
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, LD0/e;->L:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1, p1, p2}, LV2/g;->a(Ljava/lang/String;Ljava/lang/String;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_c
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v0, LU/e;

    iget-object v1, p0, LD0/e;->L:Ljava/lang/Object;

    check-cast v1, LU/c;

    invoke-virtual {v0, v1, p1, p2}, LU/e;->a(LU/c;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_d
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v0, LR/x0;

    iget-object v1, p0, LD0/e;->L:Ljava/lang/Object;

    invoke-virtual {v0, v1, p1, p2}, LR/x0;->a(Ljava/lang/Object;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_e
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v0, LY2/g;

    iget-object v1, p0, LD0/e;->L:Ljava/lang/Object;

    check-cast v1, LK4/a;

    invoke-static {v0, v1, p1, p2}, LP2/i0;->a(LY2/g;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_f
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v0, LY2/g;

    iget-object v1, p0, LD0/e;->L:Ljava/lang/Object;

    check-cast v1, LK4/c;

    invoke-static {v0, v1, p1, p2}, LP2/i0;->b(LY2/g;LK4/c;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_10
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LD0/e;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v0, LL2/f;

    iget-object v1, p0, LD0/e;->L:Ljava/lang/Object;

    check-cast v1, LP2/F;

    invoke-static {v0, v1, p1, p2}, LP2/E;->c(LL2/f;LP2/F;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_11
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LD0/e;->J:I

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    or-int/lit8 p2, p2, 0x1

    iget-object v0, p0, LD0/e;->K:Ljava/lang/Object;

    check-cast v0, LD0/g;

    iget-object v1, p0, LD0/e;->L:Ljava/lang/Object;

    invoke-virtual {v0, v1, p1, p2}, LD0/g;->f(Ljava/lang/Object;Lv0/r;I)Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
