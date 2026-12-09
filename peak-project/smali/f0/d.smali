.class public final Lf0/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# static fields
.field public static final J:Lf0/d;

.field public static final K:Lf0/d;


# instance fields
.field public final synthetic I:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lf0/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lf0/d;-><init>(I)V

    sput-object v0, Lf0/d;->J:Lf0/d;

    new-instance v0, Lf0/d;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lf0/d;-><init>(I)V

    sput-object v0, Lf0/d;->K:Lf0/d;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lf0/d;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget v0, p0, Lf0/d;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LK4/e;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr p3, v0

    :cond_1
    and-int/lit8 v0, p3, 0x13

    const/16 v1, 0x12

    if-eq v0, v1, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    and-int/lit8 v1, p3, 0x1

    invoke-virtual {p2, v1, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_3

    and-int/lit8 p3, p3, 0xe

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p1, p2, p3}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_3
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, LH0/q;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    const p3, -0x7ec5e7f9

    invoke-virtual {p2, p3}, Lv0/r;->Z(I)V

    sget-object p3, Lq0/h0;->a:Lv0/B;

    invoke-virtual {p2, p3}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lq0/g0;

    iget-wide v0, p3, Lq0/g0;->a:J

    sget-object p3, LH0/n;->a:LH0/n;

    invoke-virtual {p2, v0, v1}, Lv0/r;->e(J)Z

    move-result v2

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_4

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v3, v2, :cond_5

    :cond_4
    new-instance v3, LM2/k;

    const/4 v2, 0x1

    invoke-direct {v3, v2, v0, v1}, LM2/k;-><init>(IJ)V

    invoke-virtual {p2, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v3, LK4/c;

    invoke-static {p3, v3}, Landroidx/compose/ui/draw/a;->b(LH0/q;LK4/c;)LH0/q;

    move-result-object p3

    invoke-interface {p1, p3}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p1

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Lv0/r;->p(Z)V

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
