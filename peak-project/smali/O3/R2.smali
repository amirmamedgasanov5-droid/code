.class public abstract LO3/R2;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LH0/q;IF)LH0/q;
    .locals 1

    const-string v0, "$this$iosAppear"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, LL2/p;

    invoke-direct {v0, p1, p2}, LL2/p;-><init>(IF)V

    invoke-static {p0, v0}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static b(LH0/q;IFI)LH0/q;
    .locals 1

    and-int/lit8 v0, p3, 0x1

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    const/16 p2, 0x10

    int-to-float p2, p2

    :cond_1
    invoke-static {p0, p1, p2}, LO3/R2;->a(LH0/q;IF)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;
    .locals 1

    and-int/lit8 v0, p4, 0x1

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    :cond_0
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_1

    sget-object p2, LL2/g;->J:LL2/g;

    :cond_1
    const-string p4, "<this>"

    invoke-static {p0, p4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p4, "feedback"

    invoke-static {p2, p4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p4, "onClick"

    invoke-static {p3, p4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p4, LL2/m;

    invoke-direct {p4, p1, p2, p3}, LL2/m;-><init>(ZLL2/g;LK4/a;)V

    invoke-static {p0, p4}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object p0

    return-object p0
.end method
