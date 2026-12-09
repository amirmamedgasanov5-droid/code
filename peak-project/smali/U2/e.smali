.class public final synthetic LU2/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/s;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p2, p0, LU2/e;->I:I

    iput-object p1, p0, LU2/e;->J:Ljava/lang/Object;

    iput-object p3, p0, LU2/e;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final i(Landroidx/lifecycle/u;Landroidx/lifecycle/o;)V
    .locals 2

    iget p1, p0, LU2/e;->I:I

    packed-switch p1, :pswitch_data_0

    iget-object p1, p0, LU2/e;->J:Ljava/lang/Object;

    check-cast p1, Lb/D;

    iget-object v0, p0, LU2/e;->K:Ljava/lang/Object;

    check-cast v0, Lb/n;

    sget-object v1, Landroidx/lifecycle/o;->ON_CREATE:Landroidx/lifecycle/o;

    if-ne p2, v1, :cond_0

    sget-object p2, Lb/h;->a:Lb/h;

    invoke-virtual {p2, v0}, Lb/h;->a(Landroid/app/Activity;)Landroid/window/OnBackInvokedDispatcher;

    move-result-object p2

    const-string v0, "invoker"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p1, Lb/D;->e:Landroid/window/OnBackInvokedDispatcher;

    iget-boolean p2, p1, Lb/D;->g:Z

    invoke-virtual {p1, p2}, Lb/D;->d(Z)V

    :cond_0
    return-void

    :pswitch_0
    sget-object p1, Landroidx/lifecycle/o;->ON_RESUME:Landroidx/lifecycle/o;

    if-ne p2, p1, :cond_1

    iget-object p1, p0, LU2/e;->J:Ljava/lang/Object;

    check-cast p1, Lv0/d0;

    invoke-virtual {p1}, Lv0/d0;->h()I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Lv0/d0;->i(I)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-object v0, p0, LU2/e;->K:Ljava/lang/Object;

    check-cast v0, Lv0/e0;

    invoke-virtual {v0, p1, p2}, Lv0/e0;->i(J)V

    :cond_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
