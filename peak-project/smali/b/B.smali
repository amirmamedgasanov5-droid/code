.class public final Lb/B;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/s;
.implements Lb/c;


# instance fields
.field public final I:Landroidx/lifecycle/w;

.field public final J:Lb/v;

.field public K:Lb/C;

.field public final synthetic L:Lb/D;


# direct methods
.method public constructor <init>(Lb/D;Landroidx/lifecycle/w;Lb/v;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "onBackPressedCallback"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lb/B;->L:Lb/D;

    iput-object p2, p0, Lb/B;->I:Landroidx/lifecycle/w;

    iput-object p3, p0, Lb/B;->J:Lb/v;

    invoke-virtual {p2, p0}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    return-void
.end method


# virtual methods
.method public final cancel()V
    .locals 1

    iget-object v0, p0, Lb/B;->I:Landroidx/lifecycle/w;

    invoke-virtual {v0, p0}, Landroidx/lifecycle/w;->f(Landroidx/lifecycle/t;)V

    iget-object v0, p0, Lb/B;->J:Lb/v;

    iget-object v0, v0, Lb/v;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lb/B;->K:Lb/C;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lb/C;->cancel()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lb/B;->K:Lb/C;

    return-void
.end method

.method public final i(Landroidx/lifecycle/u;Landroidx/lifecycle/o;)V
    .locals 9

    sget-object p1, Landroidx/lifecycle/o;->ON_START:Landroidx/lifecycle/o;

    if-ne p2, p1, :cond_0

    iget-object v2, p0, Lb/B;->L:Lb/D;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "onBackPressedCallback"

    iget-object p2, p0, Lb/B;->J:Lb/v;

    invoke-static {p2, p1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, v2, Lb/D;->b:Ly4/j;

    invoke-virtual {p1, p2}, Ly4/j;->addLast(Ljava/lang/Object;)V

    new-instance p1, Lb/C;

    invoke-direct {p1, v2, p2}, Lb/C;-><init>(Lb/D;Lb/v;)V

    iget-object v0, p2, Lb/v;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2}, Lb/D;->e()V

    new-instance v8, LM0/g;

    const-string v5, "updateEnabledCallbacks()V"

    const/4 v6, 0x0

    const/4 v1, 0x0

    const-class v3, Lb/D;

    const-string v4, "updateEnabledCallbacks"

    const/4 v7, 0x3

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, LM0/g;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    iput-object v8, p2, Lb/v;->c:Lkotlin/jvm/internal/i;

    iput-object p1, p0, Lb/B;->K:Lb/C;

    goto :goto_0

    :cond_0
    sget-object p1, Landroidx/lifecycle/o;->ON_STOP:Landroidx/lifecycle/o;

    if-ne p2, p1, :cond_1

    iget-object p1, p0, Lb/B;->K:Lb/C;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lb/C;->cancel()V

    goto :goto_0

    :cond_1
    sget-object p1, Landroidx/lifecycle/o;->ON_DESTROY:Landroidx/lifecycle/o;

    if-ne p2, p1, :cond_2

    invoke-virtual {p0}, Lb/B;->cancel()V

    :cond_2
    :goto_0
    return-void
.end method
