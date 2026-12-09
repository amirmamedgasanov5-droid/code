.class public final synthetic LC2/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/s;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, LC2/a;->I:I

    iput-object p2, p0, LC2/a;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final i(Landroidx/lifecycle/u;Landroidx/lifecycle/o;)V
    .locals 2

    iget p1, p0, LC2/a;->I:I

    packed-switch p1, :pswitch_data_0

    iget-object p1, p0, LC2/a;->J:Ljava/lang/Object;

    check-cast p1, Lx2/C;

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroidx/lifecycle/o;->a()Landroidx/lifecycle/p;

    move-result-object v0

    iput-object v0, p1, Lx2/C;->r:Landroidx/lifecycle/p;

    iget-object v0, p1, Lx2/C;->c:Lx2/z;

    if-eqz v0, :cond_0

    iget-object p1, p1, Lx2/C;->g:Ly4/j;

    invoke-static {p1}, Ly4/l;->N(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/k;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Landroidx/lifecycle/o;->a()Landroidx/lifecycle/p;

    move-result-object v1

    iput-object v1, v0, Lx2/k;->L:Landroidx/lifecycle/p;

    invoke-virtual {v0}, Lx2/k;->g()V

    goto :goto_0

    :cond_0
    return-void

    :pswitch_0
    sget-object p1, Landroidx/lifecycle/o;->ON_START:Landroidx/lifecycle/o;

    iget-object v0, p0, LC2/a;->J:Ljava/lang/Object;

    check-cast v0, LC2/b;

    if-ne p2, p1, :cond_1

    const/4 p1, 0x1

    iput-boolean p1, v0, LC2/b;->h:Z

    goto :goto_1

    :cond_1
    sget-object p1, Landroidx/lifecycle/o;->ON_STOP:Landroidx/lifecycle/o;

    if-ne p2, p1, :cond_2

    const/4 p1, 0x0

    iput-boolean p1, v0, LC2/b;->h:Z

    :cond_2
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
