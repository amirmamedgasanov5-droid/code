.class public Lcom/google/mlkit/common/internal/CommonComponentRegistrar;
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
    .locals 16

    const/16 v0, 0x9

    const/16 v1, 0xb

    const/16 v2, 0xa

    sget-object v3, Li4/j;->b:LX3/c;

    const-class v4, Lj4/a;

    invoke-static {v4}, LX3/c;->a(Ljava/lang/Class;)LX3/b;

    move-result-object v4

    new-instance v5, LX3/k;

    const-class v6, Li4/g;

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-direct {v5, v7, v8, v6}, LX3/k;-><init>(IILjava/lang/Class;)V

    invoke-virtual {v4, v5}, LX3/b;->a(LX3/k;)V

    new-instance v5, Lj4/a;

    invoke-direct {v5, v0}, Lj4/a;-><init>(I)V

    iput-object v5, v4, LX3/b;->M:Ljava/lang/Object;

    invoke-virtual {v4}, LX3/b;->b()LX3/c;

    move-result-object v4

    const-class v5, Li4/h;

    invoke-static {v5}, LX3/c;->a(Ljava/lang/Class;)LX3/b;

    move-result-object v9

    new-instance v10, LN3/v;

    invoke-direct {v10, v2}, LN3/v;-><init>(I)V

    iput-object v10, v9, LX3/b;->M:Ljava/lang/Object;

    invoke-virtual {v9}, LX3/b;->b()LX3/c;

    move-result-object v9

    const-class v10, Lh4/c;

    invoke-static {v10}, LX3/c;->a(Ljava/lang/Class;)LX3/b;

    move-result-object v10

    new-instance v11, LX3/k;

    const-class v12, Lh4/b;

    const/4 v13, 0x2

    invoke-direct {v11, v13, v8, v12}, LX3/k;-><init>(IILjava/lang/Class;)V

    invoke-virtual {v10, v11}, LX3/b;->a(LX3/k;)V

    new-instance v11, Lg4/a;

    invoke-direct {v11, v2}, Lg4/a;-><init>(I)V

    iput-object v11, v10, LX3/b;->M:Ljava/lang/Object;

    invoke-virtual {v10}, LX3/b;->b()LX3/c;

    move-result-object v10

    const-class v11, Li4/d;

    invoke-static {v11}, LX3/c;->a(Ljava/lang/Class;)LX3/b;

    move-result-object v11

    new-instance v13, LX3/k;

    invoke-direct {v13, v7, v7, v5}, LX3/k;-><init>(IILjava/lang/Class;)V

    invoke-virtual {v11, v13}, LX3/b;->a(LX3/k;)V

    new-instance v5, Li4/b;

    invoke-direct {v5, v2}, Li4/b;-><init>(I)V

    iput-object v5, v11, LX3/b;->M:Ljava/lang/Object;

    invoke-virtual {v11}, LX3/b;->b()LX3/c;

    move-result-object v11

    const-class v5, Li4/a;

    invoke-static {v5}, LX3/c;->a(Ljava/lang/Class;)LX3/b;

    move-result-object v13

    new-instance v14, Lj4/a;

    invoke-direct {v14, v2}, Lj4/a;-><init>(I)V

    iput-object v14, v13, LX3/b;->M:Ljava/lang/Object;

    invoke-virtual {v13}, LX3/b;->b()LX3/c;

    move-result-object v2

    const-class v13, Li4/b;

    invoke-static {v13}, LX3/c;->a(Ljava/lang/Class;)LX3/b;

    move-result-object v13

    new-instance v14, LX3/k;

    invoke-direct {v14, v7, v8, v5}, LX3/k;-><init>(IILjava/lang/Class;)V

    invoke-virtual {v13, v14}, LX3/b;->a(LX3/k;)V

    new-instance v5, LN3/v;

    invoke-direct {v5, v1}, LN3/v;-><init>(I)V

    iput-object v5, v13, LX3/b;->M:Ljava/lang/Object;

    invoke-virtual {v13}, LX3/b;->b()LX3/c;

    move-result-object v13

    const-class v5, Lg4/a;

    invoke-static {v5}, LX3/c;->a(Ljava/lang/Class;)LX3/b;

    move-result-object v14

    new-instance v15, LX3/k;

    invoke-direct {v15, v7, v8, v6}, LX3/k;-><init>(IILjava/lang/Class;)V

    invoke-virtual {v14, v15}, LX3/b;->a(LX3/k;)V

    new-instance v6, Lg4/a;

    invoke-direct {v6, v1}, Lg4/a;-><init>(I)V

    iput-object v6, v14, LX3/b;->M:Ljava/lang/Object;

    invoke-virtual {v14}, LX3/b;->b()LX3/c;

    move-result-object v14

    invoke-static {v12}, LX3/c;->a(Ljava/lang/Class;)LX3/b;

    move-result-object v6

    iput v7, v6, LX3/b;->I:I

    new-instance v8, LX3/k;

    invoke-direct {v8, v7, v7, v5}, LX3/k;-><init>(IILjava/lang/Class;)V

    invoke-virtual {v6, v8}, LX3/b;->a(LX3/k;)V

    new-instance v5, Li4/b;

    invoke-direct {v5, v1}, Li4/b;-><init>(I)V

    iput-object v5, v6, LX3/b;->M:Ljava/lang/Object;

    invoke-virtual {v6}, LX3/b;->b()LX3/c;

    move-result-object v1

    sget-object v5, LN3/d;->J:LN3/b;

    move-object v5, v9

    move-object v6, v10

    move-object v7, v11

    move-object v8, v2

    move-object v9, v13

    move-object v10, v14

    move-object v11, v1

    filled-new-array/range {v3 .. v11}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, LO3/e3;->a(I[Ljava/lang/Object;)V

    new-instance v2, LN3/g;

    invoke-direct {v2, v0, v1}, LN3/g;-><init>(I[Ljava/lang/Object;)V

    return-object v2
.end method
