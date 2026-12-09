.class public final Landroidx/camera/camera2/Camera2Config$DefaultProvider;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCameraXConfig()Lx/q;
    .locals 5

    new-instance v0, Lo/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lo/b;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Lo/c;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    new-instance v3, Lp/a;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Lp/a;-><init>(I)V

    sget-object v4, Lx/q;->J:Lz/c;

    iget-object v3, v3, Lp/a;->J:Lz/N;

    invoke-virtual {v3, v4, v0}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    sget-object v0, Lx/q;->K:Lz/c;

    invoke-virtual {v3, v0, v1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    sget-object v0, Lx/q;->L:Lz/c;

    invoke-virtual {v3, v0, v2}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    new-instance v0, Lx/q;

    invoke-static {v3}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v1

    invoke-direct {v0, v1}, Lx/q;-><init>(Lz/P;)V

    return-object v0
.end method
