.class public abstract Lv0/o0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lv0/T;


# direct methods
.method public constructor <init>(LK4/a;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lv0/T;

    invoke-direct {v0, p1}, Lv0/T;-><init>(LK4/a;)V

    iput-object v0, p0, Lv0/o0;->a:Lv0/T;

    return-void
.end method


# virtual methods
.method public abstract a(Ljava/lang/Object;)Lq/u0;
.end method

.method public b()Lv0/W0;
    .locals 1

    iget-object v0, p0, Lv0/o0;->a:Lv0/T;

    return-object v0
.end method

.method public final c(Lq/u0;Lv0/W0;)Lv0/W0;
    .locals 3

    instance-of v0, p2, Lv0/I;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-boolean v0, p1, Lq/u0;->b:Z

    if-eqz v0, :cond_3

    move-object v1, p2

    check-cast v1, Lv0/I;

    iget-object p2, v1, Lv0/I;->a:Lv0/g0;

    invoke-virtual {p1}, Lq/u0;->b()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    instance-of v0, p2, Lv0/V0;

    if-eqz v0, :cond_2

    iget-boolean v0, p1, Lq/u0;->a:Z

    if-nez v0, :cond_1

    iget-object v0, p1, Lq/u0;->f:Ljava/lang/Object;

    if-eqz v0, :cond_3

    :cond_1
    iget-boolean v0, p1, Lq/u0;->b:Z

    if-nez v0, :cond_3

    invoke-virtual {p1}, Lq/u0;->b()Ljava/lang/Object;

    move-result-object v0

    check-cast p2, Lv0/V0;

    iget-object v2, p2, Lv0/V0;->a:Ljava/lang/Object;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    move-object v1, p2

    goto :goto_0

    :cond_2
    instance-of v0, p2, Lv0/C;

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Lv0/C;

    iget-object p2, p2, Lv0/C;->a:LK4/c;

    :cond_3
    :goto_0
    if-nez v1, :cond_6

    iget-boolean p2, p1, Lq/u0;->b:Z

    if-eqz p2, :cond_5

    new-instance p2, Lv0/I;

    iget-object v0, p1, Lq/u0;->e:Ljava/lang/Object;

    check-cast v0, Lv0/K0;

    if-nez v0, :cond_4

    sget-object v0, Lv0/U;->N:Lv0/U;

    :cond_4
    new-instance v1, Lv0/g0;

    iget-object p1, p1, Lq/u0;->f:Ljava/lang/Object;

    invoke-direct {v1, p1, v0}, Lv0/g0;-><init>(Ljava/lang/Object;Lv0/K0;)V

    invoke-direct {p2, v1}, Lv0/I;-><init>(Lv0/g0;)V

    :goto_1
    move-object v1, p2

    goto :goto_2

    :cond_5
    new-instance p2, Lv0/V0;

    invoke-virtual {p1}, Lq/u0;->b()Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p2, p1}, Lv0/V0;-><init>(Ljava/lang/Object;)V

    goto :goto_1

    :cond_6
    :goto_2
    return-object v1
.end method
