.class public abstract Lh1/G0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/U0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget-object v0, Lh1/D0;->J:Lh1/D0;

    new-instance v1, Lv0/U0;

    invoke-direct {v1, v0}, Lv0/o0;-><init>(LK4/a;)V

    sput-object v1, Lh1/G0;->a:Lv0/U0;

    return-void
.end method

.method public static final a(Lo0/r;Lo0/d;LD4/c;)V
    .locals 4

    instance-of v0, p2, Lh1/E0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lh1/E0;

    iget v1, v0, Lh1/E0;->M:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lh1/E0;->M:I

    goto :goto_0

    :cond_0
    new-instance v0, Lh1/E0;

    invoke-direct {v0, p2}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p2, v0, Lh1/E0;->L:Ljava/lang/Object;

    iget v1, v0, Lh1/E0;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v2, :cond_1

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_2
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object p2, p0

    check-cast p2, LH0/p;

    iget-object p2, p2, LH0/p;->I:LH0/p;

    iget-boolean p2, p2, LH0/p;->V:Z

    if-eqz p2, :cond_4

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object p2

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p0

    iget-object p0, p0, Lg1/I;->i0:Lv0/z;

    check-cast p0, LD0/k;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lh1/G0;->a:Lv0/U0;

    invoke-static {p0, v1}, Lv0/b;->v(Lv0/l0;Lv0/o0;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_3

    iput v2, v0, Lh1/E0;->M:I

    invoke-static {p2, p1, v0}, Lh1/G0;->b(Lg1/s0;Lo0/d;LD4/c;)V

    return-void

    :cond_3
    new-instance p0, Ljava/lang/ClassCastException;

    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    throw p0

    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "establishTextInputSession called from an unattached node"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final b(Lg1/s0;Lo0/d;LD4/c;)V
    .locals 4

    instance-of v0, p2, Lh1/F0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lh1/F0;

    iget v1, v0, Lh1/F0;->M:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lh1/F0;->M:I

    goto :goto_0

    :cond_0
    new-instance v0, Lh1/F0;

    invoke-direct {v0, p2}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p2, v0, Lh1/F0;->L:Ljava/lang/Object;

    iget v1, v0, Lh1/F0;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    if-eq v1, v2, :cond_2

    const/4 p0, 0x2

    if-eq v1, p0, :cond_1

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_2
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_3
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    iput v2, v0, Lh1/F0;->M:I

    check-cast p0, Lh1/v;

    invoke-virtual {p0, p1, v0}, Lh1/v;->H(Lo0/d;LD4/c;)V

    return-void
.end method
