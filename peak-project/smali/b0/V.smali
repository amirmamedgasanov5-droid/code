.class public final Lb0/V;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/B0;


# instance fields
.field public W:LQ4/g;

.field public X:La0/d;

.field public Y:LV/v0;

.field public Z:Z

.field public a0:Z

.field public b0:Lo1/h;

.field public final c0:Lb0/S;

.field public d0:Lb0/S;


# direct methods
.method public constructor <init>(LQ4/g;La0/d;LV/v0;ZZ)V
    .locals 0

    invoke-direct {p0}, LH0/p;-><init>()V

    iput-object p1, p0, Lb0/V;->W:LQ4/g;

    iput-object p2, p0, Lb0/V;->X:La0/d;

    iput-object p3, p0, Lb0/V;->Y:LV/v0;

    iput-boolean p4, p0, Lb0/V;->Z:Z

    iput-boolean p5, p0, Lb0/V;->a0:Z

    new-instance p1, Lb0/S;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lb0/S;-><init>(Lb0/V;I)V

    iput-object p1, p0, Lb0/V;->c0:Lb0/S;

    invoke-virtual {p0}, Lb0/V;->k1()V

    return-void
.end method


# virtual methods
.method public final O(Lo1/j;)V
    .locals 7

    sget-object v0, Lo1/v;->a:[LQ4/h;

    sget-object v0, Lo1/t;->l:Lo1/w;

    sget-object v1, Lo1/v;->a:[LQ4/h;

    const/4 v2, 0x6

    aget-object v2, v1, v2

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p1, v2}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    iget-object v0, p0, Lb0/V;->c0:Lb0/S;

    sget-object v2, Lo1/t;->K:Lo1/w;

    invoke-virtual {p1, v2, v0}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    iget-object v0, p0, Lb0/V;->Y:LV/v0;

    sget-object v2, LV/v0;->I:LV/v0;

    const/4 v3, 0x0

    const-string v4, "scrollAxisRange"

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lb0/V;->b0:Lo1/h;

    if-eqz v0, :cond_0

    sget-object v2, Lo1/t;->t:Lo1/w;

    const/16 v4, 0xc

    aget-object v4, v1, v4

    invoke-virtual {v2, p1, v0}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-static {v4}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v3

    :cond_1
    iget-object v0, p0, Lb0/V;->b0:Lo1/h;

    if-eqz v0, :cond_4

    sget-object v2, Lo1/t;->s:Lo1/w;

    const/16 v4, 0xb

    aget-object v4, v1, v4

    invoke-virtual {v2, p1, v0}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    :goto_0
    iget-object v0, p0, Lb0/V;->d0:Lb0/S;

    if-eqz v0, :cond_2

    sget-object v2, Lo1/i;->f:Lo1/w;

    new-instance v4, Lo1/a;

    invoke-direct {v4, v3, v0}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v2, v4}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    :cond_2
    new-instance v0, Lb0/T;

    const/4 v2, 0x2

    invoke-direct {v0, p0, v2}, Lb0/T;-><init>(Lb0/V;I)V

    sget-object v2, Lo1/i;->B:Lo1/w;

    new-instance v4, Lo1/a;

    new-instance v5, LG1/e;

    const/16 v6, 0x1a

    invoke-direct {v5, v6, v0}, LG1/e;-><init>(ILjava/lang/Object;)V

    invoke-direct {v4, v3, v5}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v2, v4}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    iget-object v0, p0, Lb0/V;->X:La0/d;

    iget-boolean v2, v0, La0/d;->b:Z

    const/4 v3, 0x1

    iget-object v0, v0, La0/d;->a:La0/s;

    if-eqz v2, :cond_3

    new-instance v2, Lo1/b;

    invoke-virtual {v0}, La0/s;->g()La0/n;

    move-result-object v0

    iget v0, v0, La0/n;->n:I

    invoke-direct {v2, v0, v3}, Lo1/b;-><init>(II)V

    goto :goto_1

    :cond_3
    new-instance v2, Lo1/b;

    invoke-virtual {v0}, La0/s;->g()La0/n;

    move-result-object v0

    iget v0, v0, La0/n;->n:I

    invoke-direct {v2, v3, v0}, Lo1/b;-><init>(II)V

    :goto_1
    sget-object v0, Lo1/t;->f:Lo1/w;

    const/16 v3, 0x16

    aget-object v1, v1, v3

    invoke-virtual {v0, p1, v2}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    return-void

    :cond_4
    invoke-static {v4}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v3
.end method

.method public final Z0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final k1()V
    .locals 4

    new-instance v0, Lo1/h;

    new-instance v1, Lb0/T;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lb0/T;-><init>(Lb0/V;I)V

    new-instance v2, Lb0/T;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Lb0/T;-><init>(Lb0/V;I)V

    iget-boolean v3, p0, Lb0/V;->a0:Z

    invoke-direct {v0, v1, v2, v3}, Lo1/h;-><init>(LK4/a;LK4/a;Z)V

    iput-object v0, p0, Lb0/V;->b0:Lo1/h;

    iget-boolean v0, p0, Lb0/V;->Z:Z

    if-eqz v0, :cond_0

    new-instance v0, Lb0/S;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lb0/S;-><init>(Lb0/V;I)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-object v0, p0, Lb0/V;->d0:Lb0/S;

    return-void
.end method
