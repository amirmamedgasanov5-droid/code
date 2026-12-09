.class public final Lh1/Z0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/s;


# instance fields
.field public final synthetic I:LZ4/d;

.field public final synthetic J:Lh1/Y;

.field public final synthetic K:Lv0/v0;

.field public final synthetic L:Lkotlin/jvm/internal/u;

.field public final synthetic M:Landroid/view/View;


# direct methods
.method public constructor <init>(LZ4/d;Lh1/Y;Lv0/v0;Lkotlin/jvm/internal/u;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh1/Z0;->I:LZ4/d;

    iput-object p2, p0, Lh1/Z0;->J:Lh1/Y;

    iput-object p3, p0, Lh1/Z0;->K:Lv0/v0;

    iput-object p4, p0, Lh1/Z0;->L:Lkotlin/jvm/internal/u;

    iput-object p5, p0, Lh1/Z0;->M:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final i(Landroidx/lifecycle/u;Landroidx/lifecycle/o;)V
    .locals 11

    sget-object v0, Lh1/W0;->a:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    aget p2, v0, p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p2, :pswitch_data_0

    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :pswitch_0
    iget-object p1, p0, Lh1/Z0;->K:Lv0/v0;

    invoke-virtual {p1}, Lv0/v0;->v()V

    goto/16 :goto_5

    :pswitch_1
    iget-object p1, p0, Lh1/Z0;->K:Lv0/v0;

    iget-object p2, p1, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter p2

    :try_start_0
    iput-boolean v1, p1, Lv0/v0;->s:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p2

    goto/16 :goto_5

    :catchall_0
    move-exception p1

    monitor-exit p2

    throw p1

    :pswitch_2
    iget-object p1, p0, Lh1/Z0;->J:Lh1/Y;

    const/4 p2, 0x0

    if-eqz p1, :cond_2

    iget-object p1, p1, Lh1/Y;->K:Ljava/lang/Object;

    check-cast p1, LD/j;

    iget-object v2, p1, LD/j;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_1
    iget-object v3, p1, LD/j;->c:Ljava/lang/Object;

    monitor-enter v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-boolean v4, p1, LD/j;->b:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v4, :cond_0

    monitor-exit v2

    goto :goto_2

    :cond_0
    :try_start_4
    iget-object v3, p1, LD/j;->d:Ljava/lang/Object;

    check-cast v3, Ljava/util/ArrayList;

    iget-object v4, p1, LD/j;->e:Ljava/lang/Object;

    check-cast v4, Ljava/util/ArrayList;

    iput-object v4, p1, LD/j;->d:Ljava/lang/Object;

    iput-object v3, p1, LD/j;->e:Ljava/lang/Object;

    iput-boolean v1, p1, LD/j;->b:Z

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p1

    move v1, p2

    :goto_0
    if-ge v1, p1, :cond_1

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LB4/d;

    sget-object v5, Lx4/n;->a:Lx4/n;

    invoke-interface {v4, v5}, LB4/d;->y(Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_1
    move-exception p1

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    monitor-exit v2

    goto :goto_2

    :catchall_2
    move-exception p1

    :try_start_5
    monitor-exit v3

    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :goto_1
    monitor-exit v2

    throw p1

    :cond_2
    :goto_2
    iget-object p1, p0, Lh1/Z0;->K:Lv0/v0;

    iget-object v1, p1, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_6
    iget-boolean v2, p1, Lv0/v0;->s:Z

    if-eqz v2, :cond_3

    iput-boolean p2, p1, Lv0/v0;->s:Z

    invoke-virtual {p1}, Lv0/v0;->w()LU4/f;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    goto :goto_4

    :cond_3
    :goto_3
    monitor-exit v1

    if-eqz v0, :cond_4

    sget-object p1, Lx4/n;->a:Lx4/n;

    check-cast v0, LU4/g;

    invoke-virtual {v0, p1}, LU4/g;->y(Ljava/lang/Object;)V

    goto :goto_5

    :goto_4
    monitor-exit v1

    throw p1

    :pswitch_3
    iget-object p2, p0, Lh1/Z0;->I:LZ4/d;

    sget-object v2, LU4/x;->L:LU4/x;

    new-instance v10, Lh1/Y0;

    iget-object v4, p0, Lh1/Z0;->L:Lkotlin/jvm/internal/u;

    iget-object v5, p0, Lh1/Z0;->K:Lv0/v0;

    iget-object v8, p0, Lh1/Z0;->M:Landroid/view/View;

    const/4 v9, 0x0

    move-object v3, v10

    move-object v6, p1

    move-object v7, p0

    invoke-direct/range {v3 .. v9}, Lh1/Y0;-><init>(Lkotlin/jvm/internal/u;Lv0/v0;Landroidx/lifecycle/u;Lh1/Z0;Landroid/view/View;LB4/d;)V

    invoke-static {p2, v0, v2, v10, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_4
    :goto_5
    :pswitch_4
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_4
        :pswitch_4
        :pswitch_4
    .end packed-switch
.end method
