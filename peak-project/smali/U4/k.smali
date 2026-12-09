.class public final LU4/k;
.super LU4/a0;
.source "SourceFile"

# interfaces
.implements LU4/j;


# instance fields
.field public final M:LU4/h0;


# direct methods
.method public constructor <init>(LU4/h0;)V
    .locals 0

    invoke-direct {p0}, LZ4/j;-><init>()V

    iput-object p1, p0, LU4/k;->M:LU4/h0;

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Throwable;)Z
    .locals 1

    invoke-virtual {p0}, LU4/c0;->k()LU4/h0;

    move-result-object v0

    invoke-virtual {v0, p1}, LU4/h0;->I(Ljava/lang/Throwable;)Z

    move-result p1

    return p1
.end method

.method public final c(Ljava/lang/Throwable;)V
    .locals 1

    invoke-virtual {p0}, LU4/c0;->k()LU4/h0;

    move-result-object p1

    iget-object v0, p0, LU4/k;->M:LU4/h0;

    invoke-virtual {v0, p1}, LU4/h0;->A(Ljava/lang/Object;)Z

    return-void
.end method
