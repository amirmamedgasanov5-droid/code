.class public final Lb0/F;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LE0/d;

.field public final b:LX2/M0;

.field public final c:LO/L;


# direct methods
.method public constructor <init>(LE0/d;LX2/M0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb0/F;->a:LE0/d;

    iput-object p2, p0, Lb0/F;->b:LX2/M0;

    sget-object p1, LO/T;->a:[J

    new-instance p1, LO/L;

    invoke-direct {p1}, LO/L;-><init>()V

    iput-object p1, p0, Lb0/F;->c:LO/L;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;ILjava/lang/Object;)LK4/e;
    .locals 5

    iget-object v0, p0, Lb0/F;->c:LO/L;

    invoke-virtual {v0, p1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lb0/E;

    const/4 v2, 0x1

    const v3, 0x30c58c04

    if-eqz v1, :cond_0

    iget v4, v1, Lb0/E;->c:I

    if-ne v4, p2, :cond_0

    iget-object v4, v1, Lb0/E;->b:Ljava/lang/Object;

    invoke-static {v4, p3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object p1, v1, Lb0/E;->d:LD0/g;

    if-nez p1, :cond_1

    new-instance p1, LY/p;

    iget-object p2, v1, Lb0/E;->e:Lb0/F;

    const/4 p3, 0x1

    invoke-direct {p1, p2, p3, v1}, LY/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance p2, LD0/g;

    invoke-direct {p2, v3, p1, v2}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    iput-object p2, v1, Lb0/E;->d:LD0/g;

    :goto_0
    move-object p1, p2

    goto :goto_1

    :cond_0
    new-instance v1, Lb0/E;

    invoke-direct {v1, p0, p2, p1, p3}, Lb0/E;-><init>(Lb0/F;ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, p1, v1}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, v1, Lb0/E;->d:LD0/g;

    if-nez p1, :cond_1

    new-instance p1, LY/p;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2, v1}, LY/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance p2, LD0/g;

    invoke-direct {p2, v3, p1, v2}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    iput-object p2, v1, Lb0/E;->d:LD0/g;

    goto :goto_0

    :cond_1
    :goto_1
    return-object p1
.end method

.method public final b(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    iget-object v1, p0, Lb0/F;->c:LO/L;

    invoke-virtual {v1, p1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lb0/E;

    if-eqz v1, :cond_1

    iget-object v0, v1, Lb0/E;->b:Ljava/lang/Object;

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lb0/F;->b:LX2/M0;

    invoke-virtual {v1}, LX2/M0;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La0/i;

    iget-object v2, v1, La0/i;->d:LF0/A;

    invoke-virtual {v2, p1}, LF0/A;->e(Ljava/lang/Object;)I

    move-result p1

    const/4 v2, -0x1

    if-eq p1, v2, :cond_2

    invoke-virtual {v1, p1}, La0/i;->b(I)Ljava/lang/Object;

    move-result-object v0

    :cond_2
    :goto_0
    return-object v0
.end method
