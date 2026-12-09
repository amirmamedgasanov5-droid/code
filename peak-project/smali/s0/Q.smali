.class public final Ls0/Q;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ls0/Y;


# direct methods
.method public synthetic constructor <init>(Ls0/Y;I)V
    .locals 0

    iput p2, p0, Ls0/Q;->I:I

    iput-object p1, p0, Ls0/Q;->J:Ls0/Y;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    iget v0, p0, Ls0/Q;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LN0/b;

    iget-wide v0, p1, LN0/b;->a:J

    iget-object p1, p0, Ls0/Q;->J:Ls0/Y;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ls0/Y;->b(F)V

    iget-object p1, p1, Ls0/Y;->l:LH1/G;

    invoke-virtual {p1}, LH1/G;->invoke()Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    iget-object v0, p0, Ls0/Q;->J:Ls0/Y;

    iget-object v1, v0, Ls0/Y;->c:LP4/a;

    iget v2, v1, LP4/a;->I:F

    iget v3, v1, LP4/a;->J:F

    invoke-static {p1, v2, v3}, LO3/y3;->d(FFF)F

    move-result p1

    const/4 v2, 0x1

    iget v3, v0, Ls0/Y;->a:I

    const/4 v4, 0x0

    if-lez v3, :cond_2

    add-int/2addr v3, v2

    if-ltz v3, :cond_2

    move v6, p1

    move v7, v6

    move v5, v4

    :goto_0
    int-to-float v8, v5

    int-to-float v9, v3

    div-float/2addr v8, v9

    iget v9, v1, LP4/a;->I:F

    iget v10, v1, LP4/a;->J:F

    invoke-static {v9, v10, v8}, LO3/H;->b(FFF)F

    move-result v8

    sub-float v9, v8, p1

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpg-float v10, v10, v6

    if-gtz v10, :cond_0

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v6

    move v7, v8

    :cond_0
    if-eq v5, v3, :cond_1

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    move p1, v7

    :cond_2
    iget-object v1, v0, Ls0/Y;->d:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v3

    cmpg-float v3, p1, v3

    if-nez v3, :cond_3

    move v2, v4

    goto :goto_2

    :cond_3
    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    cmpg-float v1, p1, v1

    if-nez v1, :cond_4

    goto :goto_1

    :cond_4
    iget-object v1, v0, Ls0/Y;->e:LK4/c;

    if-eqz v1, :cond_5

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-interface {v1, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_5
    invoke-virtual {v0, p1}, Ls0/Y;->d(F)V

    :goto_1
    iget-object p1, v0, Ls0/Y;->b:LK4/a;

    if-eqz p1, :cond_6

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_6
    :goto_2
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_1
    check-cast p1, LD1/l;

    iget-wide v0, p1, LD1/l;->a:J

    const/16 p1, 0x20

    shr-long/2addr v0, p1

    long-to-int p1, v0

    int-to-float p1, p1

    iget-object v0, p0, Ls0/Q;->J:Ls0/Y;

    iget-object v0, v0, Ls0/Y;->j:Lv0/c0;

    invoke-virtual {v0, p1}, Lv0/c0;->i(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
