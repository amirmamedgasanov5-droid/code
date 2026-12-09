.class public final synthetic LD0/f;
.super Lkotlin/jvm/internal/a;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic P:I


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 7

    iput p7, p0, LD0/f;->P:I

    move-object v0, p0

    move v1, p1

    move v2, p6

    move-object v3, p3

    move-object v4, p2

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lkotlin/jvm/internal/a;-><init>(IILjava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget v0, p0, LD0/f;->P:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LD1/q;

    iget-wide v0, p1, LD1/q;->a:J

    check-cast p2, LB4/d;

    iget-object p1, p0, Lkotlin/jvm/internal/a;->I:Ljava/lang/Object;

    check-cast p1, LV/P0;

    iget-object p2, p1, LV/P0;->j0:LZ0/d;

    invoke-virtual {p2}, LZ0/d;->c()LU4/w;

    move-result-object p2

    new-instance v2, LV/M0;

    const/4 v3, 0x0

    invoke-direct {v2, p1, v0, v1, v3}, LV/M0;-><init>(LV/P0;JLB4/d;)V

    const/4 p1, 0x3

    invoke-static {p2, v3, v3, v2, p1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    iget-object v0, p0, Lkotlin/jvm/internal/a;->I:Ljava/lang/Object;

    check-cast v0, LD0/g;

    invoke-virtual {v0, p2, p1}, LD0/g;->a(ILv0/r;)Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
