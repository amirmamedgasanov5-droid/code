.class public final Lo0/j;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LU4/Y;

.field public final synthetic O:Lo0/l;


# direct methods
.method public constructor <init>(LU4/Y;Lo0/l;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lo0/j;->N:LU4/Y;

    iput-object p2, p0, Lo0/j;->O:Lo0/l;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, Lo0/j;

    iget-object v0, p0, Lo0/j;->N:LU4/Y;

    iget-object v1, p0, Lo0/j;->O:Lo0/l;

    invoke-direct {p2, v0, v1, p1}, Lo0/j;-><init>(LU4/Y;Lo0/l;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lo0/j;->M:I

    const/4 v2, 0x0

    const-wide/16 v3, 0x1f4

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x4

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    iget-object v10, p0, Lo0/j;->O:Lo0/l;

    if-eqz v1, :cond_4

    if-eq v1, v9, :cond_3

    if-eq v1, v8, :cond_2

    if-eq v1, v7, :cond_1

    if-ne v1, v6, :cond_0

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_4

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :try_start_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lo0/j;->N:LU4/Y;

    if-eqz p1, :cond_5

    iput v9, p0, Lo0/j;->M:I

    invoke-static {p1, p0}, LU4/y;->d(LU4/Y;LD4/j;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_0
    :try_start_2
    iget-object p1, v10, Lo0/l;->c:Lv0/c0;

    invoke-virtual {p1, v5}, Lv0/c0;->i(F)V

    iget-boolean p1, v10, Lo0/l;->a:Z

    if-nez p1, :cond_6

    iput v8, p0, Lo0/j;->M:I

    invoke-static {p0}, LU4/y;->b(LD4/c;)V

    return-object v0

    :cond_6
    :goto_1
    iput v7, p0, Lo0/j;->M:I

    invoke-static {v3, v4, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_7

    return-object v0

    :cond_7
    :goto_2
    iget-object p1, v10, Lo0/l;->c:Lv0/c0;

    invoke-virtual {p1, v2}, Lv0/c0;->i(F)V

    iput v6, p0, Lo0/j;->M:I

    invoke-static {v3, v4, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_8

    return-object v0

    :cond_8
    :goto_3
    iget-object p1, v10, Lo0/l;->c:Lv0/c0;

    invoke-virtual {p1, v5}, Lv0/c0;->i(F)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :goto_4
    iget-object v0, v10, Lo0/l;->c:Lv0/c0;

    invoke-virtual {v0, v2}, Lv0/c0;->i(F)V

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lo0/j;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lo0/j;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lo0/j;->h(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method
