.class public final synthetic Lq/I;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LI1/j;
.implements LC/a;


# instance fields
.field public final synthetic I:Lq/J;


# direct methods
.method public synthetic constructor <init>(Lq/J;)V
    .locals 0

    iput-object p1, p0, Lq/I;->I:Lq/J;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)LW3/a;
    .locals 4

    check-cast p1, Ljava/lang/Void;

    new-instance p1, LD/c;

    const/16 v0, 0x11

    invoke-direct {p1, v0}, LD/c;-><init>(I)V

    sget-wide v0, Lq/J;->e:J

    iget-object v2, p0, Lq/I;->I:Lq/J;

    iget-object v2, v2, Lq/J;->a:Lq/j;

    sget-object v3, Lq/K;->h:Ljava/util/Set;

    new-instance v3, Lq/H;

    invoke-direct {v3, v0, v1, p1}, Lq/H;-><init>(JLD/c;)V

    invoke-virtual {v2, v3}, Lq/j;->a(Lq/i;)V

    iget-object p1, v3, Lq/H;->b:LI1/l;

    return-object p1
.end method

.method public b(LI1/i;)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lq/I;->I:Lq/J;

    iget-object v0, v0, Lq/J;->a:Lq/j;

    iget-object v0, v0, Lq/j;->Q:Lq/u0;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lq/u0;->a(LI1/i;Z)V

    const-string p1, "TorchOn"

    return-object p1
.end method
