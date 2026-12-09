.class public final synthetic La0/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Z

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LK4/a;ZLO0/g;LO0/n;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, La0/m;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La0/m;->K:Ljava/lang/Object;

    iput-boolean p2, p0, La0/m;->J:Z

    iput-object p3, p0, La0/m;->L:Ljava/lang/Object;

    iput-object p4, p0, La0/m;->M:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lv0/Y;Ljava/util/ArrayList;Ljava/util/List;Z)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, La0/m;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La0/m;->K:Ljava/lang/Object;

    iput-object p2, p0, La0/m;->L:Ljava/lang/Object;

    iput-object p3, p0, La0/m;->M:Ljava/lang/Object;

    iput-boolean p4, p0, La0/m;->J:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    iget v0, p0, La0/m;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lg1/K;

    invoke-virtual {p1}, Lg1/K;->c()V

    iget-object v0, p0, La0/m;->K:Ljava/lang/Object;

    check-cast v0, LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, La0/m;->L:Ljava/lang/Object;

    check-cast v0, LO0/g;

    iget-object v1, p0, La0/m;->M:Ljava/lang/Object;

    check-cast v1, LO0/n;

    iget-boolean v2, p0, La0/m;->J:Z

    if-eqz v2, :cond_1

    iget-object v2, p1, Lg1/K;->I:LQ0/b;

    invoke-interface {v2}, LQ0/d;->S()J

    move-result-wide v3

    iget-object v2, v2, LQ0/b;->J:LB/d;

    invoke-virtual {v2}, LB/d;->s()J

    move-result-wide v5

    invoke-virtual {v2}, LB/d;->j()LO0/s;

    move-result-object v7

    invoke-interface {v7}, LO0/s;->g()V

    :try_start_0
    iget-object v7, v2, LB/d;->J:Ljava/lang/Object;

    check-cast v7, LC/f;

    const/high16 v8, -0x40800000    # -1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-virtual {v7, v8, v9, v3, v4}, LC/f;->u(FFJ)V

    invoke-static {p1, v0, v1}, LQ0/d;->t0(Lg1/K;LO0/g;LO0/n;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v2, v5, v6}, LA/f;->v(LB/d;J)V

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {v2, v5, v6}, LA/f;->v(LB/d;J)V

    throw p1

    :cond_1
    invoke-static {p1, v0, v1}, LQ0/d;->t0(Lg1/K;LO0/g;LO0/n;)V

    :goto_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Le1/W;

    iget-object v0, p0, La0/m;->L:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    iget-object v1, p0, La0/m;->M:Ljava/lang/Object;

    const/4 v2, 0x1

    iput-boolean v2, p1, Le1/W;->I:Z

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_1
    iget-boolean v5, p0, La0/m;->J:Z

    if-ge v4, v2, :cond_2

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La0/o;

    invoke-virtual {v6, p1, v5}, La0/o;->c(Le1/W;Z)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v0

    move v2, v3

    :goto_2
    if-ge v2, v0, :cond_3

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/o;

    invoke-virtual {v4, p1, v5}, La0/o;->c(Le1/W;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    iput-boolean v3, p1, Le1/W;->I:Z

    iget-object p1, p0, La0/m;->K:Ljava/lang/Object;

    check-cast p1, Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
