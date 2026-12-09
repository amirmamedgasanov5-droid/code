.class public final Lg1/D;
.super Lg1/F;
.source "SourceFile"


# virtual methods
.method public final h(Le1/N;Ljava/util/List;J)Le1/M;
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Undefined measure and it is required"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
