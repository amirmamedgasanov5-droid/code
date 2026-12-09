.class public final LJ/h;
.super LG0/a;
.source "SourceFile"


# instance fields
.field public final synthetic J:I

.field public final K:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lz/p;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LJ/h;->J:I

    .line 3
    invoke-direct {p0, p1}, LG0/a;-><init>(Lz/p;)V

    .line 4
    iput-object p1, p0, LJ/h;->K:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lz/p;LC/e;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, LJ/h;->J:I

    .line 1
    invoke-direct {p0, p1}, LG0/a;-><init>(Lz/p;)V

    .line 2
    iput-object p2, p0, LJ/h;->K:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public e(I)LW3/a;
    .locals 1

    iget v0, p0, LJ/h;->J:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, LG0/a;->e(I)LW3/a;

    move-result-object p1

    return-object p1

    :pswitch_0
    iget-object v0, p0, LJ/h;->K:Ljava/lang/Object;

    check-cast v0, Lz/p;

    invoke-interface {v0, p1}, Lz/p;->e(I)LW3/a;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public k(Ljava/util/ArrayList;II)LW3/a;
    .locals 3

    iget v0, p0, LJ/h;->J:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1, p2, p3}, LG0/a;->k(Ljava/util/ArrayList;II)LW3/a;

    move-result-object p1

    return-object p1

    :pswitch_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 p3, 0x0

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    move p2, v0

    goto :goto_0

    :cond_0
    move p2, p3

    :goto_0
    const-string v1, "Only support one capture config."

    invoke-static {v1, p2}, LO3/S3;->a(Ljava/lang/String;Z)V

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lz/x;

    iget-object p2, p2, Lz/x;->b:Lz/P;

    sget-object v1, Lz/x;->j:Lz/c;

    const/16 v2, 0x64

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :try_start_0
    invoke-virtual {p2, v1}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    check-cast v2, Ljava/lang/Integer;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lz/x;

    iget-object p1, p1, Lz/x;->b:Lz/P;

    sget-object v1, Lz/x;->i:Lz/c;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    :try_start_1
    invoke-virtual {p1, v1}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object p3
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    check-cast p3, Ljava/lang/Integer;

    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object p3, p0, LJ/h;->K:Ljava/lang/Object;

    check-cast p3, LC/e;

    iget-object p3, p3, LC/e;->J:Ljava/lang/Object;

    check-cast p3, LJ/b;

    iget-object p3, p3, LJ/b;->o:LB/d;

    if-eqz p3, :cond_1

    iget-object p3, p3, LB/d;->J:Ljava/lang/Object;

    check-cast p3, LH/k;

    new-instance v1, LH/f;

    invoke-direct {v1, p3, p2, p1}, LH/f;-><init>(LH/k;II)V

    invoke-static {v1}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object p1

    invoke-static {p1}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object p1

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "Failed to take picture: pipeline is not ready."

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    new-instance p2, LC/j;

    const/4 p3, 0x1

    invoke-direct {p2, p3, p1}, LC/j;-><init>(ILjava/lang/Object;)V

    move-object p1, p2

    :goto_1
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    new-instance p2, LC/l;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object p1

    invoke-direct {p2, p3, v0, p1}, LC/l;-><init>(Ljava/util/ArrayList;ZLB/a;)V

    return-object p2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public m(Lo4/h;)LW3/a;
    .locals 4

    iget v0, p0, LJ/h;->J:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, LG0/a;->m(Lo4/h;)LW3/a;

    move-result-object p1

    return-object p1

    :pswitch_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, p1, Lo4/h;->J:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p1, Lo4/h;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v1, p1, Lo4/h;->L:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    iget-object v0, p0, LJ/h;->K:Ljava/lang/Object;

    check-cast v0, Lz/p;

    invoke-interface {v0, p1}, Lz/p;->m(Lo4/h;)LW3/a;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method
