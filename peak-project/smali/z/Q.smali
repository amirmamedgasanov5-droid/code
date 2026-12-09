.class public final Lz/Q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/g0;
.implements Lz/G;
.implements Lz/T;


# instance fields
.field public final I:Lz/P;


# direct methods
.method public constructor <init>(Lz/P;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz/Q;->I:Lz/P;

    return-void
.end method


# virtual methods
.method public final t()Lz/A;
    .locals 1

    iget-object v0, p0, Lz/Q;->I:Lz/P;

    return-object v0
.end method

.method public final v()I
    .locals 1

    sget-object v0, Lz/F;->m:Lz/c;

    invoke-interface {p0, v0}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method
