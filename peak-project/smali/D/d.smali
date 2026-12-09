.class public final synthetic LD/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LU1/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p2, p0, LD/d;->a:I

    iput-object p1, p0, LD/d;->b:Ljava/lang/Object;

    iput-object p3, p0, LD/d;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .locals 3

    iget v0, p0, LD/d;->a:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Ly/j;

    iget-object v0, p0, LD/d;->b:Ljava/lang/Object;

    check-cast v0, LK/d;

    invoke-virtual {v0, p1}, LK/d;->p(Ly/j;)V

    iget-object v0, p0, LD/d;->c:Ljava/lang/Object;

    check-cast v0, Ly/h;

    iget-object v1, v0, Ly/h;->J:Ljava/lang/Object;

    check-cast v1, Ly/j;

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const-string v2, "Pending request should be null"

    invoke-static {v2, v1}, LO3/S3;->e(Ljava/lang/String;Z)V

    iput-object p1, v0, Ly/h;->J:Ljava/lang/Object;

    return-void

    :pswitch_0
    check-cast p1, Lx/g;

    iget-object p1, p0, LD/d;->b:Ljava/lang/Object;

    check-cast p1, LH/k;

    iget-object v0, p0, LD/d;->c:Ljava/lang/Object;

    check-cast v0, LH/s;

    invoke-virtual {v0}, LH/s;->close()V

    iget-object v1, p1, LH/k;->h:Ljava/util/LinkedHashMap;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Surface;

    if-eqz v0, :cond_1

    iget-object p1, p1, LH/k;->a:LH/m;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, LH/m;->d(Z)V

    invoke-virtual {p1}, LH/m;->c()V

    invoke-virtual {p1, v0, v1}, LH/m;->q(Landroid/view/Surface;Z)V

    :cond_1
    return-void

    :pswitch_1
    check-cast p1, Lx/h;

    iget-object p1, p0, LD/d;->b:Ljava/lang/Object;

    check-cast p1, Landroid/view/Surface;

    invoke-virtual {p1}, Landroid/view/Surface;->release()V

    iget-object p1, p0, LD/d;->c:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/SurfaceTexture;

    invoke-virtual {p1}, Landroid/graphics/SurfaceTexture;->release()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
