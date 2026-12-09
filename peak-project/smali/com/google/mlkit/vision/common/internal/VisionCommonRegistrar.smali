.class public Lcom/google/mlkit/vision/common/internal/VisionCommonRegistrar;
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
    .locals 6

    const/4 v0, 0x1

    const-class v1, Ll4/c;

    invoke-static {v1}, LX3/c;->a(Ljava/lang/Class;)LX3/b;

    move-result-object v1

    new-instance v2, LX3/k;

    const-class v3, Ll4/b;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-direct {v2, v4, v5, v3}, LX3/k;-><init>(IILjava/lang/Class;)V

    invoke-virtual {v1, v2}, LX3/b;->a(LX3/k;)V

    sget-object v2, Ll4/c;->J:Ll4/c;

    iput-object v2, v1, LX3/b;->M:Ljava/lang/Object;

    invoke-virtual {v1}, LX3/b;->b()LX3/c;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    :goto_0
    if-ge v5, v0, :cond_1

    sget-object v2, LO3/Z4;->J:LO3/X4;

    aget-object v2, v1, v5

    if-eqz v2, :cond_0

    add-int/2addr v5, v0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "at index "

    invoke-static {v5, v1}, Lk/A;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    sget-object v2, LO3/Z4;->J:LO3/X4;

    new-instance v2, LO3/b5;

    invoke-direct {v2, v0, v1}, LO3/b5;-><init>(I[Ljava/lang/Object;)V

    return-object v2
.end method
