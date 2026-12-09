.class public final synthetic LD0/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:I

.field public final synthetic M:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LE0/d;Ljava/lang/Object;LD0/g;II)V
    .locals 0

    .line 1
    iput p5, p0, LD0/d;->I:I

    iput-object p1, p0, LD0/d;->M:Ljava/lang/Object;

    iput-object p2, p0, LD0/d;->J:Ljava/lang/Object;

    iput-object p3, p0, LD0/d;->K:Ljava/lang/Object;

    iput p4, p0, LD0/d;->L:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(LH0/q;Lv0/B;LD0/g;I)V
    .locals 1

    .line 2
    const/16 v0, 0xd

    iput v0, p0, LD0/d;->I:I

    sget-object v0, Lk0/j;->a:LD0/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LD0/d;->J:Ljava/lang/Object;

    iput-object p2, p0, LD0/d;->M:Ljava/lang/Object;

    iput-object p3, p0, LD0/d;->K:Ljava/lang/Object;

    iput p4, p0, LD0/d;->L:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;LD0/g;II)V
    .locals 0

    .line 3
    iput p5, p0, LD0/d;->I:I

    iput-object p1, p0, LD0/d;->J:Ljava/lang/Object;

    iput-object p2, p0, LD0/d;->M:Ljava/lang/Object;

    iput-object p3, p0, LD0/d;->K:Ljava/lang/Object;

    iput p4, p0, LD0/d;->L:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 0

    .line 4
    iput p5, p0, LD0/d;->I:I

    iput-object p1, p0, LD0/d;->K:Ljava/lang/Object;

    iput-object p2, p0, LD0/d;->J:Ljava/lang/Object;

    iput-object p3, p0, LD0/d;->M:Ljava/lang/Object;

    iput p4, p0, LD0/d;->L:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget-object v1, p0, LD0/d;->J:Ljava/lang/Object;

    iget-object v2, p0, LD0/d;->K:Ljava/lang/Object;

    iget-object v3, p0, LD0/d;->M:Ljava/lang/Object;

    iget v4, p0, LD0/d;->L:I

    iget v5, p0, LD0/d;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    packed-switch v5, :pswitch_data_0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    or-int/lit8 p2, v4, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    check-cast v3, LH0/d;

    check-cast v2, LD0/g;

    check-cast v1, Lq0/j;

    invoke-static {v1, v3, v2, p1, p2}, LP3/j0;->a(Lq0/j;LH0/d;LD0/g;Lv0/r;I)V

    return-object v0

    :pswitch_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    or-int/lit8 p2, v4, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    sget-object v4, Lk0/j;->a:LD0/g;

    check-cast v2, LD0/g;

    check-cast v1, LH0/q;

    check-cast v3, Lv0/B;

    invoke-static {v1, v3, v2, p1, p2}, LP3/U;->a(LH0/q;Lv0/B;LD0/g;Lv0/r;I)V

    return-object v0

    :pswitch_1
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    or-int/lit8 p2, v4, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    check-cast v2, Li0/g;

    check-cast v1, Lm0/e;

    check-cast v3, LK4/a;

    invoke-static {v2, v1, v3, p1, p2}, Lk0/l;->c(Li0/g;Lm0/e;LK4/a;Lv0/r;I)V

    return-object v0

    :pswitch_2
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    or-int/lit8 p2, v4, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    check-cast v3, Lq0/Z;

    check-cast v2, LD0/g;

    check-cast v1, LH0/q;

    invoke-static {v1, v3, v2, p1, p2}, Lf0/O;->e(LH0/q;Lq0/Z;LD0/g;Lv0/r;I)V

    return-object v0

    :pswitch_3
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    or-int/lit8 p2, v4, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    check-cast v2, LD0/g;

    check-cast v3, Lb0/W;

    invoke-virtual {v3, v1, v2, p1, p2}, Lb0/W;->a(Ljava/lang/Object;LD0/g;Lv0/r;I)V

    return-object v0

    :pswitch_4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    or-int/lit8 p2, v4, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    check-cast v1, Ljava/lang/String;

    check-cast v3, LH0/q;

    check-cast v2, Ljava/lang/String;

    invoke-static {v2, v1, v3, p1, p2}, LX2/w;->b(Ljava/lang/String;Ljava/lang/String;LH0/q;Lv0/r;I)V

    return-object v0

    :pswitch_5
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    or-int/lit8 p2, v4, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    check-cast v2, LK4/c;

    check-cast v1, LK4/a;

    check-cast v3, LK4/a;

    invoke-static {v2, v1, v3, p1, p2}, LV2/s1;->f(LK4/c;LK4/a;LK4/a;Lv0/r;I)V

    return-object v0

    :pswitch_6
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    or-int/lit8 p2, v4, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    check-cast v2, LH0/q;

    check-cast v1, LK4/c;

    check-cast v3, LK4/c;

    invoke-static {p2, v2, v1, v3, p1}, LV2/s1;->b(ILH0/q;LK4/c;LK4/c;Lv0/r;)V

    return-object v0

    :pswitch_7
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    or-int/lit8 p2, v4, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    check-cast v2, LV2/A;

    check-cast v1, LK4/a;

    check-cast v3, LK4/a;

    invoke-static {v2, v1, v3, p1, p2}, LV2/r0;->c(LV2/A;LK4/a;LK4/a;Lv0/r;I)V

    return-object v0

    :pswitch_8
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    or-int/lit8 p2, v4, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    check-cast v1, Ljava/lang/String;

    check-cast v2, LD0/g;

    check-cast v3, LK4/a;

    invoke-static {v1, v3, v2, p1, p2}, LV2/O;->b(Ljava/lang/String;LK4/a;LD0/g;Lv0/r;I)V

    return-object v0

    :pswitch_9
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    or-int/lit8 p2, v4, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    check-cast v1, LK4/a;

    check-cast v3, LK4/a;

    check-cast v2, LK4/a;

    invoke-static {v2, v1, v3, p1, p2}, LV2/H;->a(LK4/a;LK4/a;LK4/a;Lv0/r;I)V

    return-object v0

    :pswitch_a
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    or-int/lit8 p2, v4, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    check-cast v2, LD0/g;

    check-cast v1, LU/c;

    check-cast v3, LH0/q;

    invoke-static {v1, v3, v2, p1, p2}, LU/j;->a(LU/c;LH0/q;LD0/g;Lv0/r;I)V

    return-object v0

    :pswitch_b
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    or-int/lit8 p2, v4, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    check-cast v1, LK4/a;

    check-cast v3, LH0/q;

    check-cast v2, LT2/u;

    invoke-static {v2, v1, v3, p1, p2}, LT2/J;->a(LT2/u;LK4/a;LH0/q;Lv0/r;I)V

    return-object v0

    :pswitch_c
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    or-int/lit8 p2, v4, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    check-cast v2, LD0/g;

    check-cast v3, LE0/i;

    invoke-virtual {v3, v1, v2, p1, p2}, LE0/i;->a(Ljava/lang/Object;LD0/g;Lv0/r;I)V

    return-object v0

    :pswitch_d
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    invoke-static {v4}, Lv0/b;->B(I)I

    move-result p2

    or-int/lit8 p2, p2, 0x1

    check-cast v2, LD0/g;

    invoke-virtual {v2, v1, v3, p1, p2}, LD0/g;->b(Ljava/lang/Object;Ljava/lang/Object;Lv0/r;I)Ljava/lang/Object;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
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
