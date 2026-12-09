.class public final LG1/j;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Z

.field public final synthetic O:LG1/n;

.field public final synthetic P:J


# direct methods
.method public constructor <init>(ZLG1/n;JLB4/d;)V
    .locals 0

    iput-boolean p1, p0, LG1/j;->N:Z

    iput-object p2, p0, LG1/j;->O:LG1/n;

    iput-wide p3, p0, LG1/j;->P:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, LG1/j;

    iget-object v2, p0, LG1/j;->O:LG1/n;

    iget-wide v3, p0, LG1/j;->P:J

    iget-boolean v1, p0, LG1/j;->N:Z

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LG1/j;-><init>(ZLG1/n;JLB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LG1/j;->M:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-boolean p1, p0, LG1/j;->N:Z

    iget-object v1, p0, LG1/j;->O:LG1/n;

    if-nez p1, :cond_4

    iget-object v4, v1, LG1/n;->I:LZ0/d;

    iput v3, p0, LG1/j;->M:I

    const-wide/16 v5, 0x0

    iget-wide v7, p0, LG1/j;->P:J

    move-object v9, p0

    invoke-virtual/range {v4 .. v9}, LZ0/d;->a(JJLD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    check-cast p1, LD1/q;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_2

    :cond_4
    iget-object v1, v1, LG1/n;->I:LZ0/d;

    iput v2, p0, LG1/j;->M:I

    iget-wide v2, p0, LG1/j;->P:J

    const-wide/16 v4, 0x0

    move-object v6, p0

    invoke-virtual/range {v1 .. v6}, LZ0/d;->a(JJLD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_1
    check-cast p1, LD1/q;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LG1/j;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LG1/j;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LG1/j;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
