.class public final Lx/H;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lz/Q;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    sget-object v0, LI/a;->a:LI/a;

    sget-object v1, LI/a;->b:LI/a;

    new-instance v2, LI/b;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, LI/b;-><init>(LI/a;LI/a;I)V

    new-instance v0, Lp/a;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lp/a;-><init>(I)V

    sget-object v1, Lz/g0;->C:Lz/c;

    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v0, v0, Lp/a;->J:Lz/N;

    invoke-virtual {v0, v1, v4}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    sget-object v1, Lz/G;->o:Lz/c;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    sget-object v1, Lz/G;->w:Lz/c;

    invoke-virtual {v0, v1, v2}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    sget-object v1, Lz/i0;->J:Lz/i0;

    sget-object v2, Lz/g0;->H:Lz/c;

    invoke-virtual {v0, v2, v1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    new-instance v1, Lz/Q;

    invoke-static {v0}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v0

    invoke-direct {v1, v0}, Lz/Q;-><init>(Lz/P;)V

    sput-object v1, Lx/H;->a:Lz/Q;

    return-void
.end method
