.class public final LM0/h;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LM0/m;

.field public final b:Lh1/v;

.field public final c:LO/M;

.field public final d:LO/M;

.field public e:Z


# direct methods
.method public constructor <init>(LM0/m;Lh1/v;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM0/h;->a:LM0/m;

    iput-object p2, p0, LM0/h;->b:Lh1/v;

    sget-object p1, LO/U;->a:LO/M;

    new-instance p1, LO/M;

    invoke-direct {p1}, LO/M;-><init>()V

    iput-object p1, p0, LM0/h;->c:LO/M;

    new-instance p1, LO/M;

    invoke-direct {p1}, LO/M;-><init>()V

    iput-object p1, p0, LM0/h;->d:LO/M;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 9

    iget-boolean v0, p0, LM0/h;->e:Z

    if-nez v0, :cond_1

    new-instance v0, LM0/g;

    const-class v4, LM0/h;

    const-string v5, "invalidateNodes"

    const/4 v2, 0x0

    const-string v6, "invalidateNodes()V"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v1, v0

    move-object v3, p0

    invoke-direct/range {v1 .. v8}, LM0/g;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    iget-object v1, p0, LM0/h;->b:Lh1/v;

    iget-object v1, v1, Lh1/v;->d1:LO/H;

    invoke-virtual {v1, v0}, LO/H;->f(Ljava/lang/Object;)I

    move-result v2

    if-ltz v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1, v0}, LO/H;->a(Ljava/lang/Object;)V

    :goto_0
    const/4 v0, 0x1

    iput-boolean v0, p0, LM0/h;->e:Z

    :cond_1
    return-void
.end method
