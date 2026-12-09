.class public final Lx/x;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lz/E;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    sget-object v0, LI/a;->a:LI/a;

    sget-object v1, LI/a;->b:LI/a;

    new-instance v2, LI/b;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, LI/b;-><init>(LI/a;LI/a;I)V

    sget-object v0, Lx/s;->d:Lx/s;

    new-instance v1, Lq/p;

    const/16 v4, 0xc

    invoke-direct {v1, v4}, Lq/p;-><init>(I)V

    sget-object v4, Lz/g0;->C:Lz/c;

    const/4 v5, 0x4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v1, v1, Lq/p;->I:Ljava/lang/Object;

    check-cast v1, Lz/N;

    invoke-virtual {v1, v4, v5}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    sget-object v4, Lz/G;->o:Lz/c;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v4, v3}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    sget-object v3, Lz/G;->w:Lz/c;

    invoke-virtual {v1, v3, v2}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    sget-object v2, Lz/i0;->I:Lz/i0;

    sget-object v3, Lz/g0;->H:Lz/c;

    invoke-virtual {v1, v3, v2}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    invoke-virtual {v0, v0}, Lx/s;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object v2, Lz/F;->n:Lz/c;

    invoke-virtual {v1, v2, v0}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    new-instance v0, Lz/E;

    invoke-static {v1}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v1

    invoke-direct {v0, v1}, Lz/E;-><init>(Lz/P;)V

    sput-object v0, Lx/x;->a:Lz/E;

    return-void

    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "ImageCapture currently only supports SDR"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
