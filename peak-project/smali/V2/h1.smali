.class public final LV2/h1;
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

    iput-object p1, p0, LV2/h1;->N:LR/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 1

    new-instance p2, LV2/h1;

    iget-object v0, p0, LV2/h1;->N:LR/c;

    invoke-direct {p2, v0, p1}, LV2/h1;-><init>(LR/c;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    sget-object v7, LC4/a;->I:LC4/a;

    iget v0, p0, LV2/h1;->M:I

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/4 v10, 0x3

    const/4 v11, 0x2

    const/4 v1, 0x1

    const/4 v12, 0x0

    if-eqz v0, :cond_3

    if-eq v0, v1, :cond_2

    if-eq v0, v11, :cond_1

    if-ne v0, v10, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    const/high16 v0, -0x3f000000    # -8.0f

    invoke-static {p1, v0}, Lk/A;->a(Ljava/lang/Object;F)Ljava/lang/Float;

    move-result-object v2

    const/16 v0, 0x28

    invoke-static {v0, v9, v12, v8}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v3

    iput v1, p0, LV2/h1;->M:I

    const/4 v4, 0x0

    const/16 v6, 0xc

    iget-object v0, p0, LV2/h1;->N:LR/c;

    const/4 v5, 0x0

    move-object v1, v2

    move-object v2, v3

    move-object v3, v5

    move-object v5, p0

    invoke-static/range {v0 .. v6}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v7, :cond_4

    return-object v7

    :cond_4
    :goto_0
    new-instance v1, Ljava/lang/Float;

    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {v1, v0}, Ljava/lang/Float;-><init>(F)V

    const/16 v0, 0x46

    invoke-static {v0, v9, v12, v8}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    iput v11, p0, LV2/h1;->M:I

    const/4 v4, 0x0

    const/16 v6, 0xc

    iget-object v0, p0, LV2/h1;->N:LR/c;

    const/4 v3, 0x0

    move-object v5, p0

    invoke-static/range {v0 .. v6}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v7, :cond_5

    return-object v7

    :cond_5
    :goto_1
    new-instance v1, Ljava/lang/Float;

    const/4 v0, 0x0

    invoke-direct {v1, v0}, Ljava/lang/Float;-><init>(F)V

    const/4 v0, 0x4

    const v2, 0x3ecccccd    # 0.4f

    const/high16 v3, 0x44160000    # 600.0f

    invoke-static {v2, v3, v12, v0}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v2

    iput v10, p0, LV2/h1;->M:I

    const/4 v4, 0x0

    const/16 v6, 0xc

    iget-object v0, p0, LV2/h1;->N:LR/c;

    const/4 v3, 0x0

    move-object v5, p0

    invoke-static/range {v0 .. v6}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v7, :cond_6

    return-object v7

    :cond_6
    :goto_2
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV2/h1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV2/h1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV2/h1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
