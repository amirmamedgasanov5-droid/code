.class public final LQ/f;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:LF0/v;

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:LQ/q;

.field public final synthetic L:LD0/g;


# direct methods
.method public constructor <init>(LF0/v;Ljava/lang/Object;LQ/q;LD0/g;)V
    .locals 0

    iput-object p1, p0, LQ/f;->I:LF0/v;

    iput-object p2, p0, LQ/f;->J:Ljava/lang/Object;

    iput-object p3, p0, LQ/f;->K:LQ/q;

    iput-object p4, p0, LQ/f;->L:LD0/g;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    check-cast p1, LQ/x;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_2

    and-int/lit8 v0, p3, 0x8

    if-nez v0, :cond_0

    invoke-virtual {p2, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    const/4 v0, 0x4

    goto :goto_1

    :cond_1
    const/4 v0, 0x2

    :goto_1
    or-int/2addr p3, v0

    :cond_2
    and-int/lit8 v0, p3, 0x13

    const/4 v1, 0x1

    const/16 v2, 0x12

    const/4 v3, 0x0

    if-eq v0, v2, :cond_3

    move v0, v1

    goto :goto_2

    :cond_3
    move v0, v3

    :goto_2
    and-int/2addr p3, v1

    invoke-virtual {p2, p3, v0}, Lv0/r;->R(IZ)Z

    move-result p3

    if-eqz p3, :cond_7

    iget-object p3, p0, LQ/f;->I:LF0/v;

    invoke-virtual {p2, p3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, p0, LQ/f;->J:Ljava/lang/Object;

    invoke-virtual {p2, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    iget-object v2, p0, LQ/f;->K:LQ/q;

    invoke-virtual {p2, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v0, v4

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-nez v0, :cond_4

    if-ne v4, v5, :cond_5

    :cond_4
    new-instance v4, LG1/i;

    const/4 v0, 0x4

    invoke-direct {v4, p3, v1, v2, v0}, LG1/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p2, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v4, LK4/c;

    invoke-static {p1, v4, p2}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    iget-object p3, v2, LQ/q;->d:LO/L;

    const-string v0, "null cannot be cast to non-null type androidx.compose.animation.AnimatedVisibilityScopeImpl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, LQ/y;

    iget-object p1, p1, LQ/y;->a:Lv0/g0;

    invoke-virtual {p3, v1, p1}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v5, :cond_6

    new-instance p1, LQ/l;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p2, p1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast p1, LQ/l;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    iget-object v0, p0, LQ/f;->L:LD0/g;

    invoke-virtual {v0, p1, v1, p2, p3}, LD0/g;->c(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_7
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
