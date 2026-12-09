.class public final LJ/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/f0;
.implements Lx/t;


# instance fields
.field public final synthetic I:I

.field public final J:Lz/N;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LJ/c;->I:I

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object v0

    iput-object v0, p0, LJ/c;->J:Lz/N;

    return-void
.end method

.method public constructor <init>(Lz/N;)V
    .locals 3

    const/4 v0, 0x0

    iput v0, p0, LJ/c;->I:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, LJ/c;->J:Lz/N;

    .line 3
    sget-object v0, LD/l;->c:Lz/c;

    const/4 v1, 0x0

    .line 4
    :try_start_0
    invoke-virtual {p1, v0}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object p1, v1

    .line 5
    :goto_0
    check-cast p1, Ljava/lang/Class;

    .line 6
    const-class v0, LJ/b;

    if-eqz p1, :cond_1

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 7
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

    .line 8
    :cond_1
    :goto_1
    sget-object p1, LD/l;->c:Lz/c;

    iget-object v2, p0, LJ/c;->J:Lz/N;

    invoke-virtual {v2, p1, v0}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    .line 9
    sget-object p1, LD/l;->b:Lz/c;

    .line 10
    :try_start_1
    invoke-virtual {v2, p1}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    if-nez v1, :cond_2

    .line 11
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

    .line 12
    sget-object v0, LD/l;->b:Lz/c;

    invoke-virtual {v2, v0, p1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    :cond_2
    return-void
.end method

.method public static a(Lz/A;)LJ/c;
    .locals 3

    new-instance v0, LJ/c;

    invoke-direct {v0}, LJ/c;-><init>()V

    new-instance v1, LH/h;

    const/4 v2, 0x5

    invoke-direct {v1, v0, v2, p0}, LH/h;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-interface {p0, v1}, Lz/A;->c(LH/h;)V

    return-object v0
.end method


# virtual methods
.method public final n()Lz/M;
    .locals 1

    iget v0, p0, LJ/c;->I:I

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x0

    throw v0

    :pswitch_0
    iget-object v0, p0, LJ/c;->J:Lz/N;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public s()Lz/g0;
    .locals 2

    new-instance v0, LJ/d;

    iget-object v1, p0, LJ/c;->J:Lz/N;

    invoke-static {v1}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v1

    invoke-direct {v0, v1}, LJ/d;-><init>(Lz/P;)V

    return-object v0
.end method
