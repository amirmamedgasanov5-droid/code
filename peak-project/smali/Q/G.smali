.class public final LQ/G;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LQ/P;

.field public final synthetic K:LQ/Q;


# direct methods
.method public synthetic constructor <init>(LQ/P;LQ/Q;I)V
    .locals 0

    iput p3, p0, LQ/G;->I:I

    iput-object p1, p0, LQ/G;->J:LQ/P;

    iput-object p2, p0, LQ/G;->K:LQ/Q;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LQ/G;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LQ/E;

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    iget-object p1, p0, LQ/G;->K:LQ/Q;

    iget-object p1, p1, LQ/Q;->a:LQ/c0;

    iget-object p1, p1, LQ/c0;->d:LQ/X;

    if-eqz p1, :cond_2

    iget v0, p1, LQ/X;->a:F

    goto :goto_0

    :cond_0
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_1
    iget-object p1, p0, LQ/G;->J:LQ/P;

    iget-object p1, p1, LQ/P;->a:LQ/c0;

    iget-object p1, p1, LQ/c0;->d:LQ/X;

    if-eqz p1, :cond_2

    iget v0, p1, LQ/X;->a:F

    :cond_2
    :goto_0
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    return-object p1

    :pswitch_0
    check-cast p1, LR/s0;

    sget-object v0, LQ/E;->I:LQ/E;

    sget-object v1, LQ/E;->J:LQ/E;

    invoke-interface {p1, v0, v1}, LR/s0;->c(LQ/E;LQ/E;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object p1, p0, LQ/G;->J:LQ/P;

    iget-object p1, p1, LQ/P;->a:LQ/c0;

    iget-object p1, p1, LQ/c0;->d:LQ/X;

    if-eqz p1, :cond_3

    iget-object p1, p1, LQ/X;->c:LR/z;

    if-nez p1, :cond_7

    :cond_3
    sget-object p1, LQ/K;->b:LR/i0;

    goto :goto_1

    :cond_4
    sget-object v0, LQ/E;->K:LQ/E;

    invoke-interface {p1, v1, v0}, LR/s0;->c(LQ/E;LQ/E;)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, LQ/G;->K:LQ/Q;

    iget-object p1, p1, LQ/Q;->a:LQ/c0;

    iget-object p1, p1, LQ/c0;->d:LQ/X;

    if-eqz p1, :cond_5

    iget-object p1, p1, LQ/X;->c:LR/z;

    if-nez p1, :cond_7

    :cond_5
    sget-object p1, LQ/K;->b:LR/i0;

    goto :goto_1

    :cond_6
    sget-object p1, LQ/K;->b:LR/i0;

    :cond_7
    :goto_1
    return-object p1

    :pswitch_1
    check-cast p1, LQ/E;

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p1, :cond_9

    const/4 v1, 0x1

    if-eq p1, v1, :cond_a

    const/4 v1, 0x2

    if-ne p1, v1, :cond_8

    iget-object p1, p0, LQ/G;->K:LQ/Q;

    iget-object p1, p1, LQ/Q;->a:LQ/c0;

    iget-object p1, p1, LQ/c0;->a:LQ/S;

    if-eqz p1, :cond_a

    iget v0, p1, LQ/S;->a:F

    goto :goto_2

    :cond_8
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_9
    iget-object p1, p0, LQ/G;->J:LQ/P;

    iget-object p1, p1, LQ/P;->a:LQ/c0;

    iget-object p1, p1, LQ/c0;->a:LQ/S;

    if-eqz p1, :cond_a

    iget v0, p1, LQ/S;->a:F

    :cond_a
    :goto_2
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    return-object p1

    :pswitch_2
    check-cast p1, LR/s0;

    sget-object v0, LQ/E;->I:LQ/E;

    sget-object v1, LQ/E;->J:LQ/E;

    invoke-interface {p1, v0, v1}, LR/s0;->c(LQ/E;LQ/E;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object p1, p0, LQ/G;->J:LQ/P;

    iget-object p1, p1, LQ/P;->a:LQ/c0;

    iget-object p1, p1, LQ/c0;->a:LQ/S;

    if-eqz p1, :cond_b

    iget-object p1, p1, LQ/S;->b:LR/z;

    if-nez p1, :cond_f

    :cond_b
    sget-object p1, LQ/K;->b:LR/i0;

    goto :goto_3

    :cond_c
    sget-object v0, LQ/E;->K:LQ/E;

    invoke-interface {p1, v1, v0}, LR/s0;->c(LQ/E;LQ/E;)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p1, p0, LQ/G;->K:LQ/Q;

    iget-object p1, p1, LQ/Q;->a:LQ/c0;

    iget-object p1, p1, LQ/c0;->a:LQ/S;

    if-eqz p1, :cond_d

    iget-object p1, p1, LQ/S;->b:LR/z;

    if-nez p1, :cond_f

    :cond_d
    sget-object p1, LQ/K;->b:LR/i0;

    goto :goto_3

    :cond_e
    sget-object p1, LQ/K;->b:LR/i0;

    :cond_f
    :goto_3
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
