.class public final LR2/D;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LR/c;


# direct methods
.method public constructor <init>(LR/c;LB4/d;)V
    .locals 0

    iput-object p1, p0, LR2/D;->N:LR/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 1

    new-instance p2, LR2/D;

    iget-object v0, p0, LR2/D;->N:LR/c;

    invoke-direct {p2, v0, p1}, LR2/D;-><init>(LR/c;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LR2/D;->M:I

    const/4 v2, 0x4

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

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
    const v1, 0x3f9c28f6    # 1.22f

    invoke-static {p1, v1}, Lk/A;->a(Ljava/lang/Object;F)Ljava/lang/Float;

    move-result-object v7

    const p1, 0x3eb33333    # 0.35f

    const/high16 v1, 0x442f0000    # 700.0f

    invoke-static {p1, v1, v5, v2}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v8

    iput v4, p0, LR2/D;->M:I

    const/4 v10, 0x0

    const/16 v12, 0xc

    iget-object v6, p0, LR2/D;->N:LR/c;

    const/4 v9, 0x0

    move-object v11, p0

    invoke-static/range {v6 .. v12}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    new-instance v7, Ljava/lang/Float;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {v7, p1}, Ljava/lang/Float;-><init>(F)V

    const p1, 0x3ecccccd    # 0.4f

    const/high16 v1, 0x43a00000    # 320.0f

    invoke-static {p1, v1, v5, v2}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v8

    iput v3, p0, LR2/D;->M:I

    const/4 v10, 0x0

    const/16 v12, 0xc

    iget-object v6, p0, LR2/D;->N:LR/c;

    const/4 v9, 0x0

    move-object v11, p0

    invoke-static/range {v6 .. v12}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LR2/D;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LR2/D;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LR2/D;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
