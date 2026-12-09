.class public final LR/I;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lx0/b;

.field public final b:Lv0/g0;

.field public c:J

.field public final d:Lv0/g0;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lx0/b;

    const/16 v1, 0x10

    new-array v1, v1, [LR/F;

    invoke-direct {v0, v1}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object v0, p0, LR/I;->a:Lx0/b;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, LR/I;->b:Lv0/g0;

    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, LR/I;->c:J

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, LR/I;->d:Lv0/g0;

    return-void
.end method


# virtual methods
.method public final a(ILv0/r;)V
    .locals 6

    const v0, -0x12f4f699

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p1, 0x6

    const/4 v1, 0x2

    if-nez v0, :cond_1

    invoke-virtual {p2, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    or-int/2addr v0, p1

    goto :goto_1

    :cond_1
    move v0, p1

    :goto_1
    and-int/lit8 v2, v0, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v2, v1, :cond_2

    move v1, v3

    goto :goto_2

    :cond_2
    move v1, v4

    :goto_2
    and-int/2addr v0, v3

    invoke-virtual {p2, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lv0/n;->a:Lv0/U;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_3

    invoke-static {v2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {p2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast v0, Lv0/Y;

    iget-object v3, p0, LR/I;->d:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_5

    iget-object v3, p0, LR/I;->b:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_3

    :cond_4
    const v0, -0x88c0f65

    invoke-virtual {p2, v0}, Lv0/r;->Z(I)V

    invoke-virtual {p2, v4}, Lv0/r;->p(Z)V

    goto :goto_4

    :cond_5
    :goto_3
    const v3, -0x8a13848

    invoke-virtual {p2, v3}, Lv0/r;->Z(I)V

    invoke-virtual {p2, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v3, :cond_6

    if-ne v5, v1, :cond_7

    :cond_6
    new-instance v5, LR/H;

    invoke-direct {v5, v0, p0, v2}, LR/H;-><init>(Lv0/Y;LR/I;LB4/d;)V

    invoke-virtual {p2, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v5, LK4/e;

    invoke-static {v5, p0, p2}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {p2, v4}, Lv0/r;->p(Z)V

    goto :goto_4

    :cond_8
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_4
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_9

    new-instance v0, LP2/k;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1, p0}, LP2/k;-><init>(IILjava/lang/Object;)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_9
    return-void
.end method
