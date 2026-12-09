.class public final Le1/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/K;


# instance fields
.field public final synthetic I:I

.field public final J:Le1/K;

.field public final K:Ljava/lang/Enum;

.field public final L:Ljava/lang/Enum;


# direct methods
.method public synthetic constructor <init>(Le1/K;Ljava/lang/Enum;Ljava/lang/Enum;I)V
    .locals 0

    iput p4, p0, Le1/j;->I:I

    iput-object p1, p0, Le1/j;->J:Le1/K;

    iput-object p2, p0, Le1/j;->K:Ljava/lang/Enum;

    iput-object p3, p0, Le1/j;->L:Ljava/lang/Enum;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final U()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Le1/j;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Le1/j;->J:Le1/K;

    invoke-interface {v0}, Le1/K;->U()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :pswitch_0
    iget-object v0, p0, Le1/j;->J:Le1/K;

    invoke-interface {v0}, Le1/K;->U()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :pswitch_1
    iget-object v0, p0, Le1/j;->J:Le1/K;

    invoke-interface {v0}, Le1/K;->U()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final m0(I)I
    .locals 1

    iget v0, p0, Le1/j;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Le1/j;->J:Le1/K;

    invoke-interface {v0, p1}, Le1/K;->m0(I)I

    move-result p1

    return p1

    :pswitch_0
    iget-object v0, p0, Le1/j;->J:Le1/K;

    invoke-interface {v0, p1}, Le1/K;->m0(I)I

    move-result p1

    return p1

    :pswitch_1
    iget-object v0, p0, Le1/j;->J:Le1/K;

    invoke-interface {v0, p1}, Le1/K;->m0(I)I

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final q(J)Le1/X;
    .locals 6

    iget v0, p0, Le1/j;->I:I

    packed-switch v0, :pswitch_data_0

    sget-object v0, Lg1/m0;->I:Lg1/m0;

    iget-object v1, p0, Le1/j;->K:Ljava/lang/Enum;

    check-cast v1, Lg1/l0;

    iget-object v2, p0, Le1/j;->L:Ljava/lang/Enum;

    check-cast v2, Lg1/m0;

    sget-object v3, Lg1/l0;->J:Lg1/l0;

    const/16 v4, 0x7fff

    iget-object v5, p0, Le1/j;->J:Le1/K;

    if-ne v2, v0, :cond_2

    if-ne v1, v3, :cond_0

    invoke-static {p1, p2}, LD1/a;->g(J)I

    move-result v0

    invoke-interface {v5, v0}, Le1/K;->x0(I)I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-static {p1, p2}, LD1/a;->g(J)I

    move-result v0

    invoke-interface {v5, v0}, Le1/K;->m0(I)I

    move-result v0

    :goto_0
    invoke-static {p1, p2}, LD1/a;->c(J)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p1, p2}, LD1/a;->g(J)I

    move-result v4

    :cond_1
    new-instance p1, Le1/k;

    const/4 p2, 0x2

    invoke-direct {p1, v0, v4, p2}, Le1/k;-><init>(III)V

    goto :goto_2

    :cond_2
    if-ne v1, v3, :cond_3

    invoke-static {p1, p2}, LD1/a;->h(J)I

    move-result v0

    invoke-interface {v5, v0}, Le1/K;->y(I)I

    move-result v0

    goto :goto_1

    :cond_3
    invoke-static {p1, p2}, LD1/a;->h(J)I

    move-result v0

    invoke-interface {v5, v0}, Le1/K;->z0(I)I

    move-result v0

    :goto_1
    invoke-static {p1, p2}, LD1/a;->d(J)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {p1, p2}, LD1/a;->h(J)I

    move-result v4

    :cond_4
    new-instance p1, Le1/k;

    const/4 p2, 0x2

    invoke-direct {p1, v4, v0, p2}, Le1/k;-><init>(III)V

    :goto_2
    return-object p1

    :pswitch_0
    sget-object v0, Le1/P;->I:Le1/P;

    iget-object v1, p0, Le1/j;->K:Ljava/lang/Enum;

    check-cast v1, Le1/O;

    iget-object v2, p0, Le1/j;->L:Ljava/lang/Enum;

    check-cast v2, Le1/P;

    sget-object v3, Le1/O;->J:Le1/O;

    const/16 v4, 0x7fff

    iget-object v5, p0, Le1/j;->J:Le1/K;

    if-ne v2, v0, :cond_7

    if-ne v1, v3, :cond_5

    invoke-static {p1, p2}, LD1/a;->g(J)I

    move-result v0

    invoke-interface {v5, v0}, Le1/K;->x0(I)I

    move-result v0

    goto :goto_3

    :cond_5
    invoke-static {p1, p2}, LD1/a;->g(J)I

    move-result v0

    invoke-interface {v5, v0}, Le1/K;->m0(I)I

    move-result v0

    :goto_3
    invoke-static {p1, p2}, LD1/a;->c(J)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-static {p1, p2}, LD1/a;->g(J)I

    move-result v4

    :cond_6
    new-instance p1, Le1/k;

    const/4 p2, 0x1

    invoke-direct {p1, v0, v4, p2}, Le1/k;-><init>(III)V

    goto :goto_5

    :cond_7
    if-ne v1, v3, :cond_8

    invoke-static {p1, p2}, LD1/a;->h(J)I

    move-result v0

    invoke-interface {v5, v0}, Le1/K;->y(I)I

    move-result v0

    goto :goto_4

    :cond_8
    invoke-static {p1, p2}, LD1/a;->h(J)I

    move-result v0

    invoke-interface {v5, v0}, Le1/K;->z0(I)I

    move-result v0

    :goto_4
    invoke-static {p1, p2}, LD1/a;->d(J)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-static {p1, p2}, LD1/a;->h(J)I

    move-result v4

    :cond_9
    new-instance p1, Le1/k;

    const/4 p2, 0x1

    invoke-direct {p1, v4, v0, p2}, Le1/k;-><init>(III)V

    :goto_5
    return-object p1

    :pswitch_1
    sget-object v0, Le1/s;->I:Le1/s;

    iget-object v1, p0, Le1/j;->K:Ljava/lang/Enum;

    check-cast v1, Le1/r;

    iget-object v2, p0, Le1/j;->L:Ljava/lang/Enum;

    check-cast v2, Le1/s;

    sget-object v3, Le1/r;->J:Le1/r;

    const/16 v4, 0x7fff

    iget-object v5, p0, Le1/j;->J:Le1/K;

    if-ne v2, v0, :cond_c

    if-ne v1, v3, :cond_a

    invoke-static {p1, p2}, LD1/a;->g(J)I

    move-result v0

    invoke-interface {v5, v0}, Le1/K;->x0(I)I

    move-result v0

    goto :goto_6

    :cond_a
    invoke-static {p1, p2}, LD1/a;->g(J)I

    move-result v0

    invoke-interface {v5, v0}, Le1/K;->m0(I)I

    move-result v0

    :goto_6
    invoke-static {p1, p2}, LD1/a;->c(J)Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-static {p1, p2}, LD1/a;->g(J)I

    move-result v4

    :cond_b
    new-instance p1, Le1/k;

    const/4 p2, 0x0

    invoke-direct {p1, v0, v4, p2}, Le1/k;-><init>(III)V

    goto :goto_8

    :cond_c
    if-ne v1, v3, :cond_d

    invoke-static {p1, p2}, LD1/a;->h(J)I

    move-result v0

    invoke-interface {v5, v0}, Le1/K;->y(I)I

    move-result v0

    goto :goto_7

    :cond_d
    invoke-static {p1, p2}, LD1/a;->h(J)I

    move-result v0

    invoke-interface {v5, v0}, Le1/K;->z0(I)I

    move-result v0

    :goto_7
    invoke-static {p1, p2}, LD1/a;->d(J)Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-static {p1, p2}, LD1/a;->h(J)I

    move-result v4

    :cond_e
    new-instance p1, Le1/k;

    const/4 p2, 0x0

    invoke-direct {p1, v4, v0, p2}, Le1/k;-><init>(III)V

    :goto_8
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final x0(I)I
    .locals 1

    iget v0, p0, Le1/j;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Le1/j;->J:Le1/K;

    invoke-interface {v0, p1}, Le1/K;->x0(I)I

    move-result p1

    return p1

    :pswitch_0
    iget-object v0, p0, Le1/j;->J:Le1/K;

    invoke-interface {v0, p1}, Le1/K;->x0(I)I

    move-result p1

    return p1

    :pswitch_1
    iget-object v0, p0, Le1/j;->J:Le1/K;

    invoke-interface {v0, p1}, Le1/K;->x0(I)I

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final y(I)I
    .locals 1

    iget v0, p0, Le1/j;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Le1/j;->J:Le1/K;

    invoke-interface {v0, p1}, Le1/K;->y(I)I

    move-result p1

    return p1

    :pswitch_0
    iget-object v0, p0, Le1/j;->J:Le1/K;

    invoke-interface {v0, p1}, Le1/K;->y(I)I

    move-result p1

    return p1

    :pswitch_1
    iget-object v0, p0, Le1/j;->J:Le1/K;

    invoke-interface {v0, p1}, Le1/K;->y(I)I

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final z0(I)I
    .locals 1

    iget v0, p0, Le1/j;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Le1/j;->J:Le1/K;

    invoke-interface {v0, p1}, Le1/K;->z0(I)I

    move-result p1

    return p1

    :pswitch_0
    iget-object v0, p0, Le1/j;->J:Le1/K;

    invoke-interface {v0, p1}, Le1/K;->z0(I)I

    move-result p1

    return p1

    :pswitch_1
    iget-object v0, p0, Le1/j;->J:Le1/K;

    invoke-interface {v0, p1}, Le1/K;->z0(I)I

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
