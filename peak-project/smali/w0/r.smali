.class public final Lw0/r;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final d:Lw0/r;

.field public static final e:Lw0/r;

.field public static final f:Lw0/r;

.field public static final g:Lw0/r;


# instance fields
.field public final synthetic c:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 4

    new-instance v0, Lw0/r;

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lw0/r;-><init>(III)V

    sput-object v0, Lw0/r;->d:Lw0/r;

    new-instance v0, Lw0/r;

    const/4 v1, 0x1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v1, v2}, Lw0/r;-><init>(III)V

    sput-object v0, Lw0/r;->e:Lw0/r;

    new-instance v0, Lw0/r;

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/4 v3, 0x2

    invoke-direct {v0, v1, v2, v3}, Lw0/r;-><init>(III)V

    sput-object v0, Lw0/r;->f:Lw0/r;

    new-instance v0, Lw0/r;

    const/4 v1, 0x1

    const/4 v2, 0x3

    invoke-direct {v0, v1, v1, v2}, Lw0/r;-><init>(III)V

    sput-object v0, Lw0/r;->g:Lw0/r;

    return-void
.end method

.method public synthetic constructor <init>(III)V
    .locals 0

    iput p3, p0, Lw0/r;->c:I

    invoke-direct {p0, p1, p2}, Lw0/J;-><init>(II)V

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 2

    iget p5, p0, Lw0/r;->c:I

    packed-switch p5, :pswitch_data_0

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p5

    invoke-virtual {p1, p2}, Lq0/t;->c(I)I

    move-result p1

    instance-of p2, p5, Lv0/y0;

    if-eqz p2, :cond_0

    move-object p2, p5

    check-cast p2, Lv0/y0;

    iget-object v0, p4, LD0/n;->d:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    invoke-virtual {v0, p2}, Lx0/b;->b(Ljava/lang/Object;)V

    iget-object v0, p4, LD0/n;->g:Ljava/lang/Object;

    check-cast v0, LO/M;

    invoke-virtual {v0, p2}, LO/M;->a(Ljava/lang/Object;)Z

    :cond_0
    iget p2, p3, Lv0/F0;->t:I

    invoke-virtual {p3, p2, p1, p5}, Lv0/F0;->J(IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Lv0/y0;

    if-eqz p2, :cond_1

    check-cast p1, Lv0/y0;

    invoke-virtual {p4, p1}, LD0/n;->e(Lv0/y0;)V

    goto :goto_0

    :cond_1
    instance-of p2, p1, Lv0/p0;

    if-eqz p2, :cond_2

    check-cast p1, Lv0/p0;

    invoke-virtual {p1}, Lv0/p0;->d()V

    :cond_2
    :goto_0
    return-void

    :pswitch_0
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p5

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv0/a;

    invoke-virtual {p1, p2}, Lq0/t;->c(I)I

    move-result p1

    instance-of p2, p5, Lv0/y0;

    if-eqz p2, :cond_3

    move-object p2, p5

    check-cast p2, Lv0/y0;

    iget-object v1, p4, LD0/n;->d:Ljava/lang/Object;

    check-cast v1, Lx0/b;

    invoke-virtual {v1, p2}, Lx0/b;->b(Ljava/lang/Object;)V

    iget-object v1, p4, LD0/n;->g:Ljava/lang/Object;

    check-cast v1, LO/M;

    invoke-virtual {v1, p2}, LO/M;->a(Ljava/lang/Object;)Z

    :cond_3
    invoke-virtual {p3, v0}, Lv0/F0;->c(Lv0/a;)I

    move-result p2

    invoke-virtual {p3, p2, p1, p5}, Lv0/F0;->J(IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Lv0/y0;

    if-eqz p2, :cond_4

    check-cast p1, Lv0/y0;

    invoke-virtual {p4, p1}, LD0/n;->e(Lv0/y0;)V

    goto :goto_1

    :cond_4
    instance-of p2, p1, Lv0/p0;

    if-eqz p2, :cond_5

    check-cast p1, Lv0/p0;

    invoke-virtual {p1}, Lv0/p0;->d()V

    :cond_5
    :goto_1
    return-void

    :pswitch_1
    const/4 p4, 0x0

    invoke-virtual {p1, p4}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lv0/a;

    invoke-virtual {p1, p4}, Lq0/t;->c(I)I

    move-result p1

    invoke-interface {p2}, Lv0/c;->g()V

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3, p5}, Lv0/F0;->c(Lv0/a;)I

    move-result p4

    invoke-virtual {p3, p4}, Lv0/F0;->C(I)Ljava/lang/Object;

    move-result-object p3

    invoke-interface {p2, p1, p3}, Lv0/c;->a(ILjava/lang/Object;)V

    return-void

    :pswitch_2
    const/4 p4, 0x0

    invoke-virtual {p1, p4}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, LK4/a;

    invoke-interface {p5}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p5

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv0/a;

    invoke-virtual {p1, p4}, Lq0/t;->c(I)I

    move-result p1

    const-string p4, "null cannot be cast to non-null type androidx.compose.runtime.Applier<kotlin.Any?>"

    invoke-static {p2, p4}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3, v0}, Lv0/F0;->c(Lv0/a;)I

    move-result p4

    invoke-virtual {p3, p4, p5}, Lv0/F0;->T(ILjava/lang/Object;)V

    invoke-interface {p2, p1, p5}, Lv0/c;->i(ILjava/lang/Object;)V

    invoke-interface {p2, p5}, Lv0/c;->d(Ljava/lang/Object;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public b(Lq0/t;)Lv0/a;
    .locals 1

    iget v0, p0, Lw0/r;->c:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Lw0/J;->b(Lq0/t;)Lv0/a;

    move-result-object p1

    return-object p1

    :pswitch_0
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv0/a;

    return-object p1

    :pswitch_1
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv0/a;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
