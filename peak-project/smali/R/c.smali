.class public final LR/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LR/E0;

.field public final b:Ljava/lang/Object;

.field public final c:LR/m;

.field public final d:Lv0/g0;

.field public final e:Lv0/g0;

.field public final f:LR/Q;

.field public final g:LR/r;

.field public final h:LR/r;

.field public i:LR/r;

.field public j:LR/r;


# direct methods
.method public constructor <init>(Ljava/lang/Object;LR/E0;Ljava/lang/Object;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p2, p0, LR/c;->a:LR/E0;

    .line 3
    iput-object p3, p0, LR/c;->b:Ljava/lang/Object;

    .line 4
    new-instance v0, LR/m;

    const/16 v1, 0x3c

    const/4 v2, 0x0

    invoke-direct {v0, p2, p1, v2, v1}, LR/m;-><init>(LR/E0;Ljava/lang/Object;LR/r;I)V

    iput-object v0, p0, LR/c;->c:LR/m;

    .line 5
    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, LR/c;->d:Lv0/g0;

    .line 6
    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LR/c;->e:Lv0/g0;

    .line 7
    new-instance p1, LR/Q;

    invoke-direct {p1}, LR/Q;-><init>()V

    iput-object p1, p0, LR/c;->f:LR/Q;

    .line 8
    new-instance p1, LR/i0;

    invoke-direct {p1, p3}, LR/i0;-><init>(Ljava/lang/Object;)V

    .line 9
    iget-object p1, v0, LR/m;->K:LR/r;

    .line 10
    instance-of p2, p1, LR/n;

    if-eqz p2, :cond_0

    sget-object p3, LR/d;->e:LR/n;

    goto :goto_0

    .line 11
    :cond_0
    instance-of p3, p1, LR/o;

    if-eqz p3, :cond_1

    sget-object p3, LR/d;->f:LR/o;

    goto :goto_0

    .line 12
    :cond_1
    instance-of p3, p1, LR/p;

    if-eqz p3, :cond_2

    sget-object p3, LR/d;->g:LR/p;

    goto :goto_0

    .line 13
    :cond_2
    sget-object p3, LR/d;->h:LR/q;

    .line 14
    :goto_0
    iput-object p3, p0, LR/c;->g:LR/r;

    if-eqz p2, :cond_3

    .line 15
    sget-object p1, LR/d;->a:LR/n;

    goto :goto_1

    .line 16
    :cond_3
    instance-of p2, p1, LR/o;

    if-eqz p2, :cond_4

    sget-object p1, LR/d;->b:LR/o;

    goto :goto_1

    .line 17
    :cond_4
    instance-of p1, p1, LR/p;

    if-eqz p1, :cond_5

    sget-object p1, LR/d;->c:LR/p;

    goto :goto_1

    .line 18
    :cond_5
    sget-object p1, LR/d;->d:LR/q;

    .line 19
    :goto_1
    iput-object p1, p0, LR/c;->h:LR/r;

    .line 20
    iput-object p3, p0, LR/c;->i:LR/r;

    .line 21
    iput-object p1, p0, LR/c;->j:LR/r;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;LR/E0;Ljava/lang/Object;I)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 22
    :cond_0
    invoke-direct {p0, p1, p2, p3}, LR/c;-><init>(Ljava/lang/Object;LR/E0;Ljava/lang/Object;)V

    return-void
.end method

.method public static final a(LR/c;)V
    .locals 3

    iget-object v0, p0, LR/c;->c:LR/m;

    iget-object v1, v0, LR/m;->K:LR/r;

    invoke-virtual {v1}, LR/r;->d()V

    const-wide/high16 v1, -0x8000000000000000L

    iput-wide v1, v0, LR/m;->L:J

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object p0, p0, LR/c;->d:Lv0/g0;

    invoke-virtual {p0, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public static b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;
    .locals 15

    move-object v8, p0

    and-int/lit8 v0, p6, 0x4

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LR/c;->e()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    goto :goto_0

    :cond_0
    move-object/from16 v2, p3

    :goto_0
    and-int/lit8 v0, p6, 0x8

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    move-object v6, v0

    goto :goto_1

    :cond_1
    move-object/from16 v6, p4

    :goto_1
    invoke-virtual {p0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v12

    new-instance v3, LR/o0;

    iget-object v11, v8, LR/c;->a:LR/E0;

    iget-object v0, v11, LR/E0;->a:LK4/c;

    invoke-interface {v0, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, LR/r;

    move-object v9, v3

    move-object/from16 v10, p2

    move-object/from16 v13, p1

    invoke-direct/range {v9 .. v14}, LR/o0;-><init>(LR/l;LR/E0;Ljava/lang/Object;Ljava/lang/Object;LR/r;)V

    iget-object v0, v8, LR/c;->c:LR/m;

    iget-wide v4, v0, LR/m;->L:J

    new-instance v9, LR/a;

    const/4 v7, 0x0

    move-object v0, v9

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, LR/a;-><init>(LR/c;Ljava/lang/Object;LR/h;JLK4/c;LB4/d;)V

    iget-object v0, v8, LR/c;->f:LR/Q;

    move-object/from16 v1, p5

    invoke-static {v0, v9, v1}, LR/Q;->a(LR/Q;LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final c(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget-object v0, p0, LR/c;->i:LR/r;

    iget-object v1, p0, LR/c;->g:LR/r;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, LR/c;->j:LR/r;

    iget-object v1, p0, LR/c;->h:LR/r;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    iget-object v0, p0, LR/c;->a:LR/E0;

    iget-object v1, v0, LR/E0;->a:LK4/c;

    invoke-interface {v1, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LR/r;

    invoke-virtual {v1}, LR/r;->b()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_3

    invoke-virtual {v1, v3}, LR/r;->a(I)F

    move-result v5

    iget-object v6, p0, LR/c;->i:LR/r;

    invoke-virtual {v6, v3}, LR/r;->a(I)F

    move-result v6

    cmpg-float v5, v5, v6

    if-ltz v5, :cond_1

    invoke-virtual {v1, v3}, LR/r;->a(I)F

    move-result v5

    iget-object v6, p0, LR/c;->j:LR/r;

    invoke-virtual {v6, v3}, LR/r;->a(I)F

    move-result v6

    cmpl-float v5, v5, v6

    if-lez v5, :cond_2

    :cond_1
    invoke-virtual {v1, v3}, LR/r;->a(I)F

    move-result v4

    iget-object v5, p0, LR/c;->i:LR/r;

    invoke-virtual {v5, v3}, LR/r;->a(I)F

    move-result v5

    iget-object v6, p0, LR/c;->j:LR/r;

    invoke-virtual {v6, v3}, LR/r;->a(I)F

    move-result v6

    invoke-static {v4, v5, v6}, LO3/y3;->d(FFF)F

    move-result v4

    invoke-virtual {v1, v3, v4}, LR/r;->e(IF)V

    const/4 v4, 0x1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    if-eqz v4, :cond_4

    iget-object p1, v0, LR/E0;->b:LK4/c;

    invoke-interface {p1, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :cond_4
    return-object p1
.end method

.method public final d()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LR/c;->c:LR/m;

    iget-object v0, v0, LR/m;->J:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final e()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, LR/c;->a:LR/E0;

    iget-object v0, v0, LR/E0;->b:LK4/c;

    iget-object v1, p0, LR/c;->c:LR/m;

    iget-object v1, v1, LR/m;->K:LR/r;

    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final f()Z
    .locals 1

    iget-object v0, p0, LR/c;->d:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final g(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    new-instance v0, LR/b;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p2, v1}, LR/b;-><init>(LR/c;Ljava/lang/Object;LB4/d;)V

    iget-object p2, p0, LR/c;->f:LR/Q;

    invoke-static {p2, v0, p1}, LR/Q;->a(LR/Q;LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final h(LD4/j;)Ljava/lang/Object;
    .locals 3

    new-instance v0, Lq0/P;

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-direct {v0, p0, v1, v2}, Lq0/P;-><init>(Ljava/lang/Object;LB4/d;I)V

    iget-object v1, p0, LR/c;->f:LR/Q;

    invoke-static {v1, v0, p1}, LR/Q;->a(LR/Q;LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, LC4/a;->I:LC4/a;

    if-ne p1, v0, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final i(Ljava/lang/Float;Ljava/lang/Float;)V
    .locals 4

    iget-object v0, p0, LR/c;->a:LR/E0;

    if-eqz p1, :cond_0

    iget-object v1, v0, LR/E0;->a:LK4/c;

    invoke-interface {v1, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LR/r;

    if-nez p1, :cond_1

    :cond_0
    iget-object p1, p0, LR/c;->g:LR/r;

    :cond_1
    if-eqz p2, :cond_2

    iget-object v0, v0, LR/E0;->a:LK4/c;

    invoke-interface {v0, p2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LR/r;

    if-nez p2, :cond_3

    :cond_2
    iget-object p2, p0, LR/c;->h:LR/r;

    :cond_3
    invoke-virtual {p1}, LR/r;->b()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_5

    invoke-virtual {p1, v1}, LR/r;->a(I)F

    move-result v2

    invoke-virtual {p2, v1}, LR/r;->a(I)F

    move-result v3

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_4

    goto :goto_1

    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Lower bound must be no greater than upper bound on *all* dimensions. The provided lower bound: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " is greater than upper bound "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " on index "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, LR/S;->b(Ljava/lang/String;)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    iput-object p1, p0, LR/c;->i:LR/r;

    iput-object p2, p0, LR/c;->j:LR/r;

    invoke-virtual {p0}, LR/c;->f()Z

    move-result p1

    if-nez p1, :cond_6

    invoke-virtual {p0}, LR/c;->d()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, LR/c;->c(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0}, LR/c;->d()Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    iget-object p2, p0, LR/c;->c:LR/m;

    iget-object p2, p2, LR/m;->J:Lv0/g0;

    invoke-virtual {p2, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_6
    return-void
.end method
