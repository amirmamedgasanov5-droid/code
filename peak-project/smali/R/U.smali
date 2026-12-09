.class public final synthetic LR/U;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LR/f0;


# direct methods
.method public synthetic constructor <init>(LR/f0;I)V
    .locals 0

    iput p2, p0, LR/U;->I:I

    iput-object p1, p0, LR/U;->J:LR/f0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    iget v0, p0, LR/U;->I:I

    check-cast p1, Ljava/lang/Long;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-object p1, p0, LR/U;->J:LR/f0;

    iget-wide v2, p1, LR/f0;->T:J

    sub-long v2, v0, v2

    iput-wide v0, p1, LR/f0;->T:J

    long-to-double v0, v2

    iget v2, p1, LR/f0;->X:F

    float-to-double v2, v2

    div-double/2addr v0, v2

    invoke-static {v0, v1}, LM4/a;->g(D)J

    move-result-wide v0

    iget-object v2, p1, LR/f0;->U:LO/H;

    invoke-virtual {v2}, LO/H;->h()Z

    move-result v3

    if-eqz v3, :cond_4

    iget-object v3, v2, LO/H;->a:[Ljava/lang/Object;

    iget v4, v2, LO/H;->b:I

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v4, :cond_0

    aget-object v7, v3, v6

    check-cast v7, LR/V;

    invoke-static {v7, v0, v1}, LR/f0;->z(LR/V;J)V

    const/4 v8, 0x1

    iput-boolean v8, v7, LR/V;->c:Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    iget-object v3, p1, LR/f0;->M:LR/x0;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, LR/x0;->o()V

    :cond_1
    iget v3, v2, LO/H;->b:I

    iget-object v4, v2, LO/H;->a:[Ljava/lang/Object;

    invoke-static {v5, v3}, LO3/y3;->j(II)LP4/e;

    move-result-object v6

    iget v7, v6, LP4/c;->I:I

    iget v6, v6, LP4/c;->J:I

    if-gt v7, v6, :cond_3

    :goto_1
    sub-int v8, v7, v5

    aget-object v9, v4, v7

    aput-object v9, v4, v8

    aget-object v8, v4, v7

    check-cast v8, LR/V;

    iget-boolean v8, v8, LR/V;->c:Z

    if-eqz v8, :cond_2

    add-int/lit8 v5, v5, 0x1

    :cond_2
    if-eq v7, v6, :cond_3

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_3
    sub-int v6, v3, v5

    invoke-static {v4, v6, v3}, Ly4/k;->l([Ljava/lang/Object;II)V

    iget v3, v2, LO/H;->b:I

    sub-int/2addr v3, v5

    iput v3, v2, LO/H;->b:I

    :cond_4
    iget-object v2, p1, LR/f0;->V:LR/V;

    if-eqz v2, :cond_6

    iget-wide v3, p1, LR/f0;->N:J

    iput-wide v3, v2, LR/V;->g:J

    invoke-static {v2, v0, v1}, LR/f0;->z(LR/V;J)V

    iget v0, v2, LR/V;->d:F

    invoke-virtual {p1, v0}, LR/f0;->C(F)V

    iget v0, v2, LR/V;->d:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-nez v0, :cond_5

    const/4 v0, 0x0

    iput-object v0, p1, LR/f0;->V:LR/V;

    :cond_5
    invoke-virtual {p1}, LR/f0;->B()V

    :cond_6
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-object p1, p0, LR/U;->J:LR/f0;

    iput-wide v0, p1, LR/f0;->T:J

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
