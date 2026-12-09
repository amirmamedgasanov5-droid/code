.class public final LX2/m1;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Z

.field public final synthetic O:LW2/d;


# direct methods
.method public constructor <init>(ZLW2/d;LB4/d;)V
    .locals 0

    iput-boolean p1, p0, LX2/m1;->N:Z

    iput-object p2, p0, LX2/m1;->O:LW2/d;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, LX2/m1;

    iget-boolean v0, p0, LX2/m1;->N:Z

    iget-object v1, p0, LX2/m1;->O:LW2/d;

    invoke-direct {p2, v0, v1, p1}, LX2/m1;-><init>(ZLW2/d;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LX2/m1;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput v2, p0, LX2/m1;->M:I

    const-wide/16 v1, 0x4b0

    invoke-static {v1, v2, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-boolean p1, p0, LX2/m1;->N:Z

    if-eqz p1, :cond_5

    iget-object p1, p0, LX2/m1;->O:LW2/d;

    iget-object v0, p1, LW2/d;->b:Landroid/content/SharedPreferences;

    const-string v1, "lost"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_2

    :cond_3
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object v0, LW2/e;->I:LW2/e;

    invoke-static {}, LW2/g;->a()LP3/j5;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v1, v1, LP3/j5;->L:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    goto :goto_1

    :cond_4
    sget-object v1, LW2/h;->d:Ljava/util/List;

    :goto_1
    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, LW2/d;->d(Ljava/util/List;LW2/c;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, LW2/d;->e(LW2/e;Ljava/lang/String;)V

    :cond_5
    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/m1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/m1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/m1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
