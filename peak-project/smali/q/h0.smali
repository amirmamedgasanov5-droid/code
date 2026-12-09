.class public final Lq/h0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/g0;


# instance fields
.field public final I:Lz/N;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object v0

    new-instance v1, Lq/M;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sget-object v2, Lz/g0;->A:Lz/c;

    invoke-virtual {v0, v2, v1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    iput-object v0, p0, Lq/h0;->I:Lz/N;

    return-void
.end method


# virtual methods
.method public final l()Lz/i0;
    .locals 1

    sget-object v0, Lz/i0;->N:Lz/i0;

    return-object v0
.end method

.method public final t()Lz/A;
    .locals 1

    iget-object v0, p0, Lq/h0;->I:Lz/N;

    return-object v0
.end method
