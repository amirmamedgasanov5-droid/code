.class public final Lc0/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lx0/b;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lx0/b;

    const/16 v1, 0x10

    new-array v1, v1, [Lc0/c;

    invoke-direct {v0, v1}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object v0, p0, Lc0/b;->a:Lx0/b;

    return-void
.end method


# virtual methods
.method public final a(LN0/c;LD4/c;)Ljava/lang/Object;
    .locals 10

    instance-of v0, p2, Lc0/a;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lc0/a;

    iget v1, v0, Lc0/a;->R:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lc0/a;->R:I

    goto :goto_0

    :cond_0
    new-instance v0, Lc0/a;

    invoke-direct {v0, p0, p2}, Lc0/a;-><init>(Lc0/b;LD4/c;)V

    :goto_0
    iget-object p2, v0, Lc0/a;->P:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, Lc0/a;->R:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget p1, v0, Lc0/a;->O:I

    iget v2, v0, Lc0/a;->N:I

    iget-object v4, v0, Lc0/a;->M:[Ljava/lang/Object;

    iget-object v5, v0, Lc0/a;->L:LN0/c;

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object p2, v5

    goto :goto_2

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p2, p0, Lc0/b;->a:Lx0/b;

    iget-object v2, p2, Lx0/b;->I:[Ljava/lang/Object;

    iget p2, p2, Lx0/b;->K:I

    const/4 v4, 0x0

    move v8, p2

    move-object p2, p1

    move p1, v8

    move v9, v4

    move-object v4, v2

    move v2, v9

    :goto_1
    if-ge v2, p1, :cond_4

    aget-object v5, v4, v2

    check-cast v5, Lc0/c;

    new-instance v6, LA2/e;

    const/16 v7, 0x12

    invoke-direct {v6, v7, p2}, LA2/e;-><init>(ILjava/lang/Object;)V

    iput-object p2, v0, Lc0/a;->L:LN0/c;

    iput-object v4, v0, Lc0/a;->M:[Ljava/lang/Object;

    iput v2, v0, Lc0/a;->N:I

    iput p1, v0, Lc0/a;->O:I

    iput v3, v0, Lc0/a;->R:I

    invoke-static {v5, v6, v0}, LP3/T;->a(Lg1/m;LK4/a;LD4/c;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v1, :cond_3

    return-object v1

    :cond_3
    :goto_2
    add-int/2addr v2, v3

    goto :goto_1

    :cond_4
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
