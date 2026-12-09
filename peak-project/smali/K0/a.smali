.class public final LK0/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnDragListener;
.implements LK0/c;


# instance fields
.field public final a:LK0/e;

.field public final b:LO/g;

.field public final c:Landroidx/compose/ui/draganddrop/AndroidDragAndDropManager$modifier$1;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LK0/e;

    invoke-direct {v0}, LK0/e;-><init>()V

    iput-object v0, p0, LK0/a;->a:LK0/e;

    new-instance v0, LO/g;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LO/g;-><init>(I)V

    iput-object v0, p0, LK0/a;->b:LO/g;

    new-instance v0, Landroidx/compose/ui/draganddrop/AndroidDragAndDropManager$modifier$1;

    invoke-direct {v0, p0}, Landroidx/compose/ui/draganddrop/AndroidDragAndDropManager$modifier$1;-><init>(LK0/a;)V

    iput-object v0, p0, LK0/a;->c:Landroidx/compose/ui/draganddrop/AndroidDragAndDropManager$modifier$1;

    return-void
.end method


# virtual methods
.method public final onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 5

    new-instance p1, Lh4/c;

    const/4 v0, 0x6

    invoke-direct {p1, v0, p2}, Lh4/c;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p2}, Landroid/view/DragEvent;->getAction()I

    move-result p2

    iget-object v0, p0, LK0/a;->a:LK0/e;

    sget-object v1, Lg1/F0;->I:Lg1/F0;

    iget-object v2, p0, LK0/a;->b:LO/g;

    const/4 v3, 0x0

    packed-switch p2, :pswitch_data_0

    goto :goto_3

    :pswitch_0
    invoke-virtual {v0, p1}, LK0/e;->m1(Lh4/c;)V

    goto :goto_3

    :pswitch_1
    invoke-virtual {v0, p1}, LK0/e;->l1(Lh4/c;)V

    goto :goto_3

    :pswitch_2
    new-instance p2, LG1/e;

    const/4 v4, 0x1

    invoke-direct {p2, v4, p1}, LG1/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p2, v0}, LG1/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eq p1, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v0, p2}, Lg1/f;->D(Lg1/G0;LK4/c;)V

    :goto_0
    invoke-virtual {v2}, LO/g;->clear()V

    goto :goto_3

    :pswitch_3
    invoke-virtual {v0, p1}, LK0/e;->k1(Lh4/c;)Z

    move-result v3

    goto :goto_3

    :pswitch_4
    invoke-virtual {v0, p1}, LK0/e;->n1(Lh4/c;)V

    goto :goto_3

    :pswitch_5
    new-instance p2, Lkotlin/jvm/internal/q;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    new-instance v3, LG1/i;

    const/4 v4, 0x1

    invoke-direct {v3, p1, v0, p2, v4}, LG1/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v3, v0}, LG1/i;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eq v4, v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v0, v3}, Lg1/f;->D(Lg1/G0;LK4/c;)V

    :goto_1
    iget-boolean v3, p2, Lkotlin/jvm/internal/q;->I:Z

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, LO/b;

    invoke-direct {p2, v2}, LO/b;-><init>(LO/g;)V

    :goto_2
    invoke-virtual {p2}, LO/b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p2}, LO/b;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LK0/e;

    invoke-virtual {v0, p1}, LK0/e;->o1(Lh4/c;)V

    goto :goto_2

    :cond_2
    :goto_3
    return v3

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
