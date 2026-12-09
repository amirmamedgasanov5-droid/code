.class public final LN4/b;
.super LN4/a;
.source "SourceFile"


# instance fields
.field public final K:LA/g;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, LN4/d;-><init>()V

    new-instance v0, LA/g;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, LA/g;-><init>(I)V

    iput-object v0, p0, LN4/b;->K:LA/g;

    return-void
.end method


# virtual methods
.method public final e()Ljava/util/Random;
    .locals 2

    iget-object v0, p0, LN4/b;->K:LA/g;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "get(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/Random;

    return-object v0
.end method
