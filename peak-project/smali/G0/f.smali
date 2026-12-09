.class public final LG0/f;
.super Ljava/lang/RuntimeException;
.source "SourceFile"


# instance fields
.field public final I:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    iput-object p1, p0, LG0/f;->I:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final fillInStackTrace()Ljava/lang/Throwable;
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/StackTraceElement;

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    return-object p0
.end method

.method public final getMessage()Ljava/lang/String;
    .locals 9

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Composition stack when thrown:\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Lz4/b;

    const/16 v2, 0xa

    invoke-direct {v1, v2}, Lz4/b;-><init>(I)V

    iget-object v3, p0, LG0/f;->I:Ljava/util/List;

    const-string v4, "<this>"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, LS4/e;

    invoke-direct {v5, v3}, LS4/e;-><init>(Ljava/util/List;)V

    invoke-virtual {v5}, Ly4/a;->b()I

    move-result v3

    const/4 v6, 0x0

    const-string v7, "toString(...)"

    if-gtz v3, :cond_2

    invoke-virtual {v1}, Lz4/b;->i()V

    const/4 v3, 0x1

    iput-boolean v3, v1, Lz4/b;->K:Z

    iget v3, v1, Lz4/b;->J:I

    if-lez v3, :cond_0

    goto :goto_0

    :cond_0
    sget-object v1, Lz4/b;->L:Lz4/b;

    :goto_0
    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, LS4/e;

    invoke-direct {v3, v1}, LS4/e;-><init>(Ljava/util/List;)V

    invoke-virtual {v3}, Ly4/a;->b()I

    move-result v1

    :goto_1
    if-ge v6, v1, :cond_1

    invoke-virtual {v3, v6}, LS4/e;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "\tat "

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v7}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :cond_2
    invoke-virtual {v5, v6}, LS4/e;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LG0/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    throw v0
.end method
