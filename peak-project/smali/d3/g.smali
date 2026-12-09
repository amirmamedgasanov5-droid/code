.class public final Ld3/g;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ld3/b;

.field public final b:La3/b;

.field public final c:La3/d;

.field public final d:Ld3/h;


# direct methods
.method public constructor <init>(Ld3/b;La3/b;La3/d;Ld3/h;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld3/g;->a:Ld3/b;

    iput-object p2, p0, Ld3/g;->b:La3/b;

    iput-object p3, p0, Ld3/g;->c:La3/d;

    iput-object p4, p0, Ld3/g;->d:Ld3/h;

    return-void
.end method


# virtual methods
.method public final a(La3/a;)V
    .locals 7

    iget-object v0, p0, Ld3/g;->a:Ld3/b;

    iget-object v1, p0, Ld3/g;->c:La3/d;

    iget-object v2, p0, Ld3/g;->b:La3/b;

    iget-object v3, p0, Ld3/g;->d:Ld3/h;

    iget-object v4, v0, Ld3/b;->a:Ljava/lang/String;

    if-eqz v4, :cond_0

    iget-object v5, p1, La3/a;->b:La3/c;

    new-instance v6, Ld3/b;

    iget-object v0, v0, Ld3/b;->b:[B

    invoke-direct {v6, v4, v0, v5}, Ld3/b;-><init>(Ljava/lang/String;[BLa3/c;)V

    new-instance v0, LP3/j5;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, v0, LP3/j5;->N:Ljava/lang/Object;

    iget-object v4, v3, Ld3/h;->a:Ll3/a;

    invoke-interface {v4}, Ll3/a;->d()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    iput-object v4, v0, LP3/j5;->I:Ljava/lang/Object;

    iget-object v4, v3, Ld3/h;->b:Ll3/a;

    invoke-interface {v4}, Ll3/a;->d()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    iput-object v4, v0, LP3/j5;->J:Ljava/lang/Object;

    const-string v4, "FIREBASE_ML_SDK"

    iput-object v4, v0, LP3/j5;->K:Ljava/lang/Object;

    new-instance v4, Ld3/e;

    iget-object p1, p1, La3/a;->a:[B

    invoke-interface {v1, p1}, La3/d;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    invoke-direct {v4, v2, p1}, Ld3/e;-><init>(La3/b;[B)V

    iput-object v4, v0, LP3/j5;->M:Ljava/lang/Object;

    const/4 p1, 0x0

    iput-object p1, v0, LP3/j5;->L:Ljava/lang/Object;

    invoke-virtual {v0}, LP3/j5;->c()Ld3/a;

    move-result-object p1

    iget-object v0, v3, Ld3/h;->c:Lh3/b;

    check-cast v0, Lh3/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, LO3/Q4;

    invoke-direct {v1, v0, v6, p1}, LO3/Q4;-><init>(Lh3/a;Ld3/b;Ld3/a;)V

    iget-object p1, v0, Lh3/a;->b:Ljava/util/concurrent/Executor;

    invoke-interface {p1, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Null backendName"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
