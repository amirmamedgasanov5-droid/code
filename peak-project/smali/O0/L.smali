.class public final LO0/L;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LO0/P;


# virtual methods
.method public final a(JLD1/m;LD1/c;)LO0/q;
    .locals 2

    new-instance p3, LO0/I;

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p1, p2}, LO3/Y2;->a(JJ)LN0/c;

    move-result-object p1

    invoke-direct {p3, p1}, LO0/I;-><init>(LN0/c;)V

    return-object p3
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    const-string v0, "RectangleShape"

    return-object v0
.end method
