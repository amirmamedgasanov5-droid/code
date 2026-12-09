.class public abstract LP3/q5;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Landroid/content/Context;)Lx2/C;
    .locals 2

    new-instance v0, Lx2/C;

    const-string v1, "context"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p0}, Lx2/C;-><init>(Landroid/content/Context;)V

    iget-object p0, v0, Lx2/C;->v:Lx2/N;

    new-instance v1, Ly2/g;

    invoke-direct {v1, p0}, Lx2/B;-><init>(Lx2/N;)V

    invoke-virtual {p0, v1}, Lx2/N;->a(Lx2/M;)V

    iget-object p0, v0, Lx2/C;->v:Lx2/N;

    new-instance v1, Ly2/i;

    invoke-direct {v1}, Ly2/i;-><init>()V

    invoke-virtual {p0, v1}, Lx2/N;->a(Lx2/M;)V

    iget-object p0, v0, Lx2/C;->v:Lx2/N;

    new-instance v1, Ly2/p;

    invoke-direct {v1}, Ly2/p;-><init>()V

    invoke-virtual {p0, v1}, Lx2/N;->a(Lx2/M;)V

    return-object v0
.end method
