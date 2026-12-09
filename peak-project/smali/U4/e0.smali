.class public final LU4/e0;
.super LU4/c0;
.source "SourceFile"


# instance fields
.field public final M:LU4/h0;

.field public final N:LU4/f0;

.field public final O:LU4/k;

.field public final P:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LU4/h0;LU4/f0;LU4/k;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, LZ4/j;-><init>()V

    iput-object p1, p0, LU4/e0;->M:LU4/h0;

    iput-object p2, p0, LU4/e0;->N:LU4/f0;

    iput-object p3, p0, LU4/e0;->O:LU4/k;

    iput-object p4, p0, LU4/e0;->P:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Throwable;)V
    .locals 7

    iget-object p1, p0, LU4/e0;->O:LU4/k;

    iget-object v0, p0, LU4/e0;->M:LU4/h0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, LU4/h0;->Y(LZ4/j;)LU4/k;

    move-result-object p1

    iget-object v1, p0, LU4/e0;->N:LU4/f0;

    iget-object v2, p0, LU4/e0;->P:Ljava/lang/Object;

    if-eqz p1, :cond_2

    :cond_0
    iget-object v3, p1, LU4/k;->M:LU4/h0;

    new-instance v4, LU4/e0;

    invoke-direct {v4, v0, v1, p1, v2}, LU4/e0;-><init>(LU4/h0;LU4/f0;LU4/k;Ljava/lang/Object;)V

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-static {v3, v5, v4, v6}, LU4/y;->n(LU4/Y;ZLU4/c0;I)LU4/G;

    move-result-object v3

    sget-object v4, LU4/l0;->I:LU4/l0;

    if-eq v3, v4, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {p1}, LU4/h0;->Y(LZ4/j;)LU4/k;

    move-result-object p1

    if-nez p1, :cond_0

    :cond_2
    invoke-virtual {v0, v1, v2}, LU4/h0;->L(LU4/f0;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, LU4/h0;->w(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
