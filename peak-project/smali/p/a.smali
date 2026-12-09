.class public final Lp/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx/t;
.implements Lz/f0;


# instance fields
.field public final synthetic I:I

.field public final J:Lz/N;


# direct methods
.method public constructor <init>(I)V
    .locals 3

    iput p1, p0, Lp/a;->I:I

    packed-switch p1, :pswitch_data_0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object p1

    iput-object p1, p0, Lp/a;->J:Lz/N;

    return-void

    .line 3
    :pswitch_0
    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object p1

    invoke-direct {p0, p1}, Lp/a;-><init>(Lz/N;)V

    return-void

    .line 4
    :pswitch_1
    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object p1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput-object p1, p0, Lp/a;->J:Lz/N;

    .line 7
    sget-object v0, LD/l;->c:Lz/c;

    const/4 v1, 0x0

    .line 8
    :try_start_0
    invoke-virtual {p1, v0}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object p1, v1

    .line 9
    :goto_0
    check-cast p1, Ljava/lang/Class;

    .line 10
    const-class v0, Lx/p;

    if-eqz p1, :cond_1

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 11
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid target class configuration for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 12
    :cond_1
    :goto_1
    sget-object p1, LD/l;->c:Lz/c;

    iget-object v2, p0, Lp/a;->J:Lz/N;

    invoke-virtual {v2, p1, v0}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    .line 13
    sget-object p1, LD/l;->b:Lz/c;

    .line 14
    :try_start_1
    invoke-virtual {v2, p1}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    if-nez v1, :cond_2

    .line 15
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "-"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 16
    sget-object v0, LD/l;->b:Lz/c;

    invoke-virtual {v2, v0, p1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(Lz/N;)V
    .locals 4

    const/4 v0, 0x2

    iput v0, p0, Lp/a;->I:I

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lp/a;->J:Lz/N;

    .line 19
    sget-object v0, LD/l;->c:Lz/c;

    const/4 v1, 0x0

    .line 20
    :try_start_0
    invoke-virtual {p1, v0}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object v0, v1

    .line 21
    :goto_0
    check-cast v0, Ljava/lang/Class;

    .line 22
    const-class v2, Lx/J;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    .line 23
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid target class configuration for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 24
    :cond_1
    :goto_1
    sget-object v0, LD/l;->c:Lz/c;

    iget-object v3, p0, Lp/a;->J:Lz/N;

    invoke-virtual {v3, v0, v2}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    .line 25
    sget-object v0, LD/l;->b:Lz/c;

    .line 26
    :try_start_1
    invoke-virtual {v3, v0}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    if-nez v1, :cond_2

    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 28
    sget-object v1, LD/l;->b:Lz/c;

    iget-object v2, p0, Lp/a;->J:Lz/N;

    invoke-virtual {v2, v1, v0}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    .line 29
    :cond_2
    sget-object v0, Lz/G;->r:Lz/c;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    .locals 1

    invoke-static {p1}, Lp/b;->F(Landroid/hardware/camera2/CaptureRequest$Key;)Lz/c;

    move-result-object p1

    iget-object v0, p0, Lp/a;->J:Lz/N;

    invoke-virtual {v0, p1, p2}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    return-void
.end method

.method public n()Lz/M;
    .locals 1

    iget v0, p0, Lp/a;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lp/a;->J:Lz/N;

    return-object v0

    :pswitch_0
    const/4 v0, 0x0

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public s()Lz/g0;
    .locals 2

    new-instance v0, Lz/Q;

    iget-object v1, p0, Lp/a;->J:Lz/N;

    invoke-static {v1}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v1

    invoke-direct {v0, v1}, Lz/Q;-><init>(Lz/P;)V

    return-object v0
.end method
