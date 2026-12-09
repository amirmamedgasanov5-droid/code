.class public final synthetic LT2/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LL2/j;

.field public final synthetic K:Lv0/c0;


# direct methods
.method public synthetic constructor <init>(LL2/j;Lv0/c0;I)V
    .locals 0

    iput p3, p0, LT2/c;->I:I

    iput-object p1, p0, LT2/c;->J:LL2/j;

    iput-object p2, p0, LT2/c;->K:Lv0/c0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 7

    const/high16 v0, 0x3f000000    # 0.5f

    const/high16 v1, 0x3f800000    # 1.0f

    sget-object v2, Lx4/n;->a:Lx4/n;

    iget-object v3, p0, LT2/c;->J:LL2/j;

    iget-object v4, p0, LT2/c;->K:Lv0/c0;

    iget v5, p0, LT2/c;->I:I

    packed-switch v5, :pswitch_data_0

    sget-object v5, LJ2/e;->a:LJ2/e;

    invoke-virtual {v4}, Lv0/c0;->h()F

    move-result v5

    invoke-static {v5}, LJ2/e;->a(F)F

    move-result v5

    invoke-static {}, LJ2/e;->d()Z

    move-result v6

    if-eqz v6, :cond_0

    move v0, v1

    :cond_0
    add-float/2addr v5, v0

    invoke-static {v5}, LJ2/e;->g(F)F

    move-result v0

    const/high16 v1, 0x437a0000    # 250.0f

    invoke-static {v0, v1}, LO3/y3;->b(FF)F

    move-result v0

    invoke-virtual {v4, v0}, Lv0/c0;->i(F)V

    invoke-virtual {v3}, LL2/j;->d()V

    return-object v2

    :pswitch_0
    sget-object v5, LJ2/e;->a:LJ2/e;

    invoke-virtual {v4}, Lv0/c0;->h()F

    move-result v5

    invoke-static {v5}, LJ2/e;->a(F)F

    move-result v5

    invoke-static {}, LJ2/e;->d()Z

    move-result v6

    if-eqz v6, :cond_1

    move v0, v1

    :cond_1
    sub-float/2addr v5, v0

    invoke-static {v5}, LJ2/e;->g(F)F

    move-result v0

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-static {v0, v1}, LO3/y3;->a(FF)F

    move-result v0

    invoke-virtual {v4, v0}, Lv0/c0;->i(F)V

    invoke-virtual {v3}, LL2/j;->d()V

    return-object v2

    :pswitch_1
    const/high16 v0, -0x40800000    # -1.0f

    invoke-static {v3, v4, v0}, LT2/s;->b(LL2/j;Lv0/c0;F)V

    return-object v2

    :pswitch_2
    invoke-static {v3, v4, v1}, LT2/s;->b(LL2/j;Lv0/c0;F)V

    return-object v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
