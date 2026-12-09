.class public final synthetic Ly/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LU1/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:LK/d;


# direct methods
.method public synthetic constructor <init>(LK/d;I)V
    .locals 0

    iput p2, p0, Ly/g;->a:I

    iput-object p1, p0, Ly/g;->b:LK/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .locals 1

    iget v0, p0, Ly/g;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Ly/g;->b:LK/d;

    check-cast p1, Lx/z;

    invoke-virtual {v0, p1}, LK/d;->r(Lx/z;)V

    return-void

    :pswitch_0
    iget-object v0, p0, Ly/g;->b:LK/d;

    check-cast p1, Ly/j;

    invoke-virtual {v0, p1}, LK/d;->p(Ly/j;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
