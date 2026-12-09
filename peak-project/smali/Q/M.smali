.class public final LQ/M;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LQ/O;

.field public final synthetic K:J


# direct methods
.method public synthetic constructor <init>(LQ/O;JI)V
    .locals 0

    iput p4, p0, LQ/M;->I:I

    iput-object p1, p0, LQ/M;->J:LQ/O;

    iput-wide p2, p0, LQ/M;->K:J

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    iget v0, p0, LQ/M;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LQ/E;

    iget-object v0, p0, LQ/M;->J:LQ/O;

    iget-object v1, v0, LQ/O;->a0:LQ/P;

    iget-object v1, v1, LQ/P;->a:LQ/c0;

    iget-object v1, v1, LQ/c0;->b:LQ/a0;

    iget-wide v2, p0, LQ/M;->K:J

    const-wide/16 v4, 0x0

    if-eqz v1, :cond_0

    iget-object v1, v1, LQ/a0;->a:Lkotlin/jvm/internal/l;

    new-instance v6, LD1/l;

    invoke-direct {v6, v2, v3}, LD1/l;-><init>(J)V

    invoke-interface {v1, v6}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LD1/j;

    iget-wide v6, v1, LD1/j;->a:J

    goto :goto_0

    :cond_0
    move-wide v6, v4

    :goto_0
    iget-object v0, v0, LQ/O;->b0:LQ/Q;

    iget-object v0, v0, LQ/Q;->a:LQ/c0;

    iget-object v0, v0, LQ/c0;->b:LQ/a0;

    if-eqz v0, :cond_1

    iget-object v0, v0, LQ/a0;->a:Lkotlin/jvm/internal/l;

    new-instance v1, LD1/l;

    invoke-direct {v1, v2, v3}, LD1/l;-><init>(J)V

    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/j;

    iget-wide v0, v0, LD1/j;->a:J

    goto :goto_1

    :cond_1
    move-wide v0, v4

    :goto_1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    if-eqz p1, :cond_3

    const/4 v2, 0x1

    if-eq p1, v2, :cond_4

    const/4 v2, 0x2

    if-ne p1, v2, :cond_2

    move-wide v4, v0

    goto :goto_2

    :cond_2
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_3
    move-wide v4, v6

    :cond_4
    :goto_2
    new-instance p1, LD1/j;

    invoke-direct {p1, v4, v5}, LD1/j;-><init>(J)V

    return-object p1

    :pswitch_0
    check-cast p1, LQ/E;

    iget-object v0, p0, LQ/M;->J:LQ/O;

    iget-object v1, v0, LQ/O;->f0:LH0/d;

    const-wide/16 v2, 0x0

    if-nez v1, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {v0}, LQ/O;->k1()LH0/d;

    move-result-object v1

    if-nez v1, :cond_6

    goto :goto_3

    :cond_6
    iget-object v1, v0, LQ/O;->f0:LH0/d;

    invoke-virtual {v0}, LQ/O;->k1()LH0/d;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_3

    :cond_7
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    if-eqz p1, :cond_9

    const/4 v1, 0x1

    if-eq p1, v1, :cond_9

    const/4 v1, 0x2

    if-ne p1, v1, :cond_8

    iget-object p1, v0, LQ/O;->b0:LQ/Q;

    iget-object p1, p1, LQ/Q;->a:LQ/c0;

    iget-object p1, p1, LQ/c0;->c:LQ/A;

    if-eqz p1, :cond_9

    new-instance v1, LD1/l;

    iget-wide v8, p0, LQ/M;->K:J

    invoke-direct {v1, v8, v9}, LD1/l;-><init>(J)V

    iget-object p1, p1, LQ/A;->b:LK4/c;

    invoke-interface {p1, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LD1/l;

    iget-wide v10, p1, LD1/l;->a:J

    invoke-virtual {v0}, LQ/O;->k1()LH0/d;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    sget-object p1, LD1/m;->I:LD1/m;

    move-wide v3, v8

    move-wide v5, v10

    move-object v7, p1

    invoke-interface/range {v2 .. v7}, LH0/d;->a(JJLD1/m;)J

    move-result-wide v12

    iget-object v2, v0, LQ/O;->f0:LH0/d;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface/range {v2 .. v7}, LH0/d;->a(JJLD1/m;)J

    move-result-wide v0

    invoke-static {v12, v13, v0, v1}, LD1/j;->c(JJ)J

    move-result-wide v2

    goto :goto_3

    :cond_8
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_9
    :goto_3
    new-instance p1, LD1/j;

    invoke-direct {p1, v2, v3}, LD1/j;-><init>(J)V

    return-object p1

    :pswitch_1
    check-cast p1, LQ/E;

    iget-object v0, p0, LQ/M;->J:LQ/O;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    iget-wide v1, p0, LQ/M;->K:J

    if-eqz p1, :cond_b

    const/4 v3, 0x1

    if-eq p1, v3, :cond_c

    const/4 v3, 0x2

    if-ne p1, v3, :cond_a

    iget-object p1, v0, LQ/O;->b0:LQ/Q;

    iget-object p1, p1, LQ/Q;->a:LQ/c0;

    iget-object p1, p1, LQ/c0;->c:LQ/A;

    if-eqz p1, :cond_c

    iget-object p1, p1, LQ/A;->b:LK4/c;

    if-eqz p1, :cond_c

    new-instance v0, LD1/l;

    invoke-direct {v0, v1, v2}, LD1/l;-><init>(J)V

    invoke-interface {p1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LD1/l;

    iget-wide v1, p1, LD1/l;->a:J

    goto :goto_4

    :cond_a
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_b
    iget-object p1, v0, LQ/O;->a0:LQ/P;

    iget-object p1, p1, LQ/P;->a:LQ/c0;

    iget-object p1, p1, LQ/c0;->c:LQ/A;

    if-eqz p1, :cond_c

    iget-object p1, p1, LQ/A;->b:LK4/c;

    if-eqz p1, :cond_c

    new-instance v0, LD1/l;

    invoke-direct {v0, v1, v2}, LD1/l;-><init>(J)V

    invoke-interface {p1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LD1/l;

    iget-wide v1, p1, LD1/l;->a:J

    :cond_c
    :goto_4
    new-instance p1, LD1/l;

    invoke-direct {p1, v1, v2}, LD1/l;-><init>(J)V

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
