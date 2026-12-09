.class public final LE0/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/G;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p4, p0, LE0/h;->a:I

    iput-object p1, p0, LE0/h;->c:Ljava/lang/Object;

    iput-object p2, p0, LE0/h;->b:Ljava/lang/Object;

    iput-object p3, p0, LE0/h;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    iget v0, p0, LE0/h;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LE0/h;->c:Ljava/lang/Object;

    check-cast v0, Ly2/p;

    iget-object v1, p0, LE0/h;->b:Ljava/lang/Object;

    check-cast v1, Lx2/k;

    invoke-virtual {v0}, Lx2/M;->b()Lx2/m;

    move-result-object v0

    invoke-virtual {v0, v1}, Lx2/m;->b(Lx2/k;)V

    iget-object v0, p0, LE0/h;->d:Ljava/lang/Object;

    check-cast v0, LF0/v;

    invoke-virtual {v0, v1}, LF0/v;->remove(Ljava/lang/Object;)Z

    return-void

    :pswitch_0
    iget-object v0, p0, LE0/h;->c:Ljava/lang/Object;

    check-cast v0, LF0/v;

    iget-object v1, p0, LE0/h;->b:Ljava/lang/Object;

    invoke-virtual {v0, v1}, LF0/v;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, LE0/h;->d:Ljava/lang/Object;

    check-cast v0, LQ/q;

    iget-object v0, v0, LQ/q;->d:LO/L;

    invoke-virtual {v0, v1}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_1
    iget-object v0, p0, LE0/h;->c:Ljava/lang/Object;

    check-cast v0, LE0/i;

    iget-object v1, v0, LE0/i;->J:LO/L;

    iget-object v2, p0, LE0/h;->b:Ljava/lang/Object;

    invoke-virtual {v1, v2}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iget-object v3, p0, LE0/h;->d:Ljava/lang/Object;

    check-cast v3, LE0/n;

    if-ne v1, v3, :cond_1

    invoke-virtual {v3}, LE0/n;->g()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    iget-object v0, v0, LE0/i;->I:Ljava/util/Map;

    if-eqz v3, :cond_0

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
