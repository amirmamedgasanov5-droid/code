.class public final synthetic Lh1/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lh1/l;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final a()V
    .locals 0

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    iget v0, p0, Lh1/l;->I:I

    packed-switch v0, :pswitch_data_0

    return-void

    :pswitch_0
    sget-object v0, Lh1/v;->s1:LO/H;

    monitor-enter v0

    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    const/4 v3, 0x0

    if-ge v1, v2, :cond_1

    iget-object v1, v0, LO/H;->a:[Ljava/lang/Object;

    iget v2, v0, LO/H;->b:I

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    check-cast v4, Lh1/v;

    invoke-virtual {v4}, Lh1/v;->getShowLayoutBounds()Z

    move-result v5

    sget-object v6, Lh1/v;->p1:Ljava/lang/Class;

    invoke-static {}, Lh1/J;->m()Z

    move-result v6

    invoke-virtual {v4, v6}, Lh1/v;->setShowLayoutBounds(Z)V

    invoke-virtual {v4}, Lh1/v;->getShowLayoutBounds()Z

    move-result v6

    if-eq v5, v6, :cond_0

    invoke-virtual {v4}, Lh1/v;->getRoot()Lg1/I;

    move-result-object v4

    invoke-static {v4}, Lh1/v;->l(Lg1/I;)V

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_2

    :cond_1
    iget-object v1, v0, LO/H;->a:[Ljava/lang/Object;

    iget v2, v0, LO/H;->b:I

    :goto_1
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    check-cast v4, Lh1/v;

    invoke-virtual {v4}, Lh1/v;->getRoot()Lg1/I;

    move-result-object v4

    invoke-static {v4}, Lh1/v;->l(Lg1/I;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    monitor-exit v0

    return-void

    :goto_2
    monitor-exit v0

    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
