.class public final Lg1/h;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# static fields
.field public static final J:Lg1/h;

.field public static final K:Lg1/h;

.field public static final L:Lg1/h;

.field public static final M:Lg1/h;


# instance fields
.field public final synthetic I:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    new-instance v0, Lg1/h;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lg1/h;-><init>(II)V

    sput-object v0, Lg1/h;->J:Lg1/h;

    new-instance v0, Lg1/h;

    const/4 v1, 0x2

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lg1/h;-><init>(II)V

    sput-object v0, Lg1/h;->K:Lg1/h;

    new-instance v0, Lg1/h;

    const/4 v1, 0x2

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lg1/h;-><init>(II)V

    sput-object v0, Lg1/h;->L:Lg1/h;

    new-instance v0, Lg1/h;

    const/4 v1, 0x2

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lg1/h;-><init>(II)V

    sput-object v0, Lg1/h;->M:Lg1/h;

    return-void
.end method

.method public synthetic constructor <init>(II)V
    .locals 0

    iput p2, p0, Lg1/h;->I:I

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, Lg1/h;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lg1/k;

    check-cast p2, Lv0/z;

    check-cast p1, Lg1/I;

    iput-object p2, p1, Lg1/I;->i0:Lv0/z;

    sget-object v0, Lh1/n0;->h:Lv0/U0;

    check-cast p2, LD0/k;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2, v0}, Lv0/b;->v(Lv0/l0;Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/c;

    invoke-virtual {p1, v0}, Lg1/I;->b0(LD1/c;)V

    sget-object v0, Lh1/n0;->n:Lv0/U0;

    invoke-static {p2, v0}, Lv0/b;->v(Lv0/l0;Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/m;

    iget-object v1, p1, Lg1/I;->g0:LD1/m;

    iget-object v2, p1, Lg1/I;->m0:Lg1/f0;

    if-eq v1, v0, :cond_1

    iput-object v0, p1, Lg1/I;->g0:LD1/m;

    invoke-virtual {p1}, Lg1/I;->D()V

    invoke-virtual {p1}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lg1/I;->B()V

    :cond_0
    invoke-virtual {p1}, Lg1/I;->C()V

    iget-object v0, v2, Lg1/f0;->f:LH0/p;

    :goto_0
    if-eqz v0, :cond_1

    invoke-interface {v0}, Lg1/m;->Q0()V

    iget-object v0, v0, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_1
    sget-object v0, Lh1/n0;->s:Lv0/U0;

    invoke-static {p2, v0}, Lv0/b;->v(Lv0/l0;Lv0/o0;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lh1/O0;

    invoke-virtual {p1, p2}, Lg1/I;->g0(Lh1/O0;)V

    iget-object p1, v2, Lg1/f0;->f:LH0/p;

    iget p2, p1, LH0/p;->L:I

    const v0, 0x8000

    and-int/2addr p2, v0

    if-eqz p2, :cond_b

    :goto_1
    if-eqz p1, :cond_b

    iget p2, p1, LH0/p;->K:I

    and-int/2addr p2, v0

    if-eqz p2, :cond_a

    const/4 p2, 0x0

    move-object v1, p1

    move-object v2, p2

    :goto_2
    if-eqz v1, :cond_a

    instance-of v3, v1, Lg1/l;

    const/4 v4, 0x1

    if-eqz v3, :cond_3

    check-cast v1, Lg1/l;

    check-cast v1, LH0/p;

    iget-object v1, v1, LH0/p;->I:LH0/p;

    iget-boolean v3, v1, LH0/p;->V:Z

    if-eqz v3, :cond_2

    invoke-static {v1}, Lg1/k0;->c(LH0/p;)V

    goto :goto_5

    :cond_2
    iput-boolean v4, v1, LH0/p;->R:Z

    goto :goto_5

    :cond_3
    iget v3, v1, LH0/p;->K:I

    and-int/2addr v3, v0

    if-eqz v3, :cond_9

    instance-of v3, v1, Lg1/n;

    if-eqz v3, :cond_9

    move-object v3, v1

    check-cast v3, Lg1/n;

    iget-object v3, v3, Lg1/n;->X:LH0/p;

    const/4 v5, 0x0

    :goto_3
    if-eqz v3, :cond_8

    iget v6, v3, LH0/p;->K:I

    and-int/2addr v6, v0

    if-eqz v6, :cond_7

    add-int/lit8 v5, v5, 0x1

    if-ne v5, v4, :cond_4

    move-object v1, v3

    goto :goto_4

    :cond_4
    if-nez v2, :cond_5

    new-instance v2, Lx0/b;

    const/16 v6, 0x10

    new-array v6, v6, [LH0/p;

    invoke-direct {v2, v6}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_5
    if-eqz v1, :cond_6

    invoke-virtual {v2, v1}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v1, p2

    :cond_6
    invoke-virtual {v2, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_7
    :goto_4
    iget-object v3, v3, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_8
    if-ne v5, v4, :cond_9

    goto :goto_2

    :cond_9
    :goto_5
    invoke-static {v2}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v1

    goto :goto_2

    :cond_a
    iget p2, p1, LH0/p;->L:I

    and-int/2addr p2, v0

    if-eqz p2, :cond_b

    iget-object p1, p1, LH0/p;->N:LH0/p;

    goto :goto_1

    :cond_b
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Lg1/k;

    check-cast p2, LH0/q;

    check-cast p1, Lg1/I;

    invoke-virtual {p1, p2}, Lg1/I;->f0(LH0/q;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, Lg1/k;

    check-cast p2, Le1/L;

    check-cast p1, Lg1/I;

    invoke-virtual {p1, p2}, Lg1/I;->e0(Le1/L;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    check-cast p1, Lg1/k;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
