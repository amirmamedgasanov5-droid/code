.class public final LU4/J;
.super LU4/L;
.source "SourceFile"


# instance fields
.field public final K:LU4/g;

.field public final synthetic L:LU4/N;


# direct methods
.method public constructor <init>(LU4/N;JLU4/g;)V
    .locals 0

    iput-object p1, p0, LU4/J;->L:LU4/N;

    invoke-direct {p0, p2, p3}, LU4/L;-><init>(J)V

    iput-object p4, p0, LU4/J;->K:LU4/g;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, LU4/J;->K:LU4/g;

    iget-object v1, p0, LU4/J;->L:LU4/N;

    invoke-virtual {v0, v1}, LU4/g;->D(LU4/s;)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, LU4/L;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LU4/J;->K:LU4/g;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
