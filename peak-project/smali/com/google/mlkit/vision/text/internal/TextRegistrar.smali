.class public Lcom/google/mlkit/vision/text/internal/TextRegistrar;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LX3/e;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .locals 7

    const/16 v0, 0x11

    const/4 v1, 0x1

    const-class v2, Lo4/g;

    invoke-static {v2}, LX3/c;->a(Ljava/lang/Class;)LX3/b;

    move-result-object v3

    new-instance v4, LX3/k;

    const-class v5, Li4/g;

    const/4 v6, 0x0

    invoke-direct {v4, v1, v6, v5}, LX3/k;-><init>(IILjava/lang/Class;)V

    invoke-virtual {v3, v4}, LX3/b;->a(LX3/k;)V

    new-instance v4, Li4/b;

    invoke-direct {v4, v0}, Li4/b;-><init>(I)V

    iput-object v4, v3, LX3/b;->M:Ljava/lang/Object;

    invoke-virtual {v3}, LX3/b;->b()LX3/c;

    move-result-object v3

    const-class v4, Lo4/f;

    invoke-static {v4}, LX3/c;->a(Ljava/lang/Class;)LX3/b;

    move-result-object v4

    new-instance v5, LX3/k;

    invoke-direct {v5, v1, v6, v2}, LX3/k;-><init>(IILjava/lang/Class;)V

    invoke-virtual {v4, v5}, LX3/b;->a(LX3/k;)V

    new-instance v2, LX3/k;

    const-class v5, Li4/d;

    invoke-direct {v2, v1, v6, v5}, LX3/k;-><init>(IILjava/lang/Class;)V

    invoke-virtual {v4, v2}, LX3/b;->a(LX3/k;)V

    new-instance v2, Lj4/a;

    invoke-direct {v2, v0}, Lj4/a;-><init>(I)V

    iput-object v2, v4, LX3/b;->M:Ljava/lang/Object;

    invoke-virtual {v4}, LX3/b;->b()LX3/c;

    move-result-object v0

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v0

    :goto_0
    const/4 v2, 0x2

    if-ge v6, v2, :cond_1

    sget-object v2, LP3/t;->J:LP3/r;

    aget-object v2, v0, v6

    if-eqz v2, :cond_0

    add-int/2addr v6, v1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "at index "

    invoke-static {v6, v1}, Lk/A;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static {v2, v0}, LP3/t;->h(I[Ljava/lang/Object;)LP3/B;

    move-result-object v0

    return-object v0
.end method
