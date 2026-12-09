.class public final LV2/f0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV2/f0;->N:Landroid/content/Context;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 1

    new-instance p2, LV2/f0;

    iget-object v0, p0, LV2/f0;->N:Landroid/content/Context;

    invoke-direct {p2, v0, p1}, LV2/f0;-><init>(Landroid/content/Context;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV2/f0;->M:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    iget-object v4, p0, LV2/f0;->N:Landroid/content/Context;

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

    sget-object p1, LQ2/b;->a:LQ2/b;

    iput v3, p0, LV2/f0;->M:I

    invoke-virtual {p1, v4, p0}, LQ2/b;->a(Landroid/content/Context;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    check-cast p1, LQ2/f;

    instance-of v1, p1, LQ2/e;

    if-eqz v1, :cond_7

    sget-object v1, LU4/F;->b:Lb5/d;

    new-instance v5, LV2/e0;

    check-cast p1, LQ2/e;

    const/4 v6, 0x0

    invoke-direct {v5, v4, p1, v6}, LV2/e0;-><init>(Landroid/content/Context;LQ2/e;LB4/d;)V

    iput v2, p0, LV2/f0;->M:I

    invoke-static {v1, v5, p0}, LU4/y;->y(LB4/i;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-static {v4}, LJ2/a;->j(Landroid/content/Context;)V

    goto :goto_2

    :cond_5
    sget-object p1, LK2/c;->a:Lv0/g0;

    sget-object p1, LJ2/a;->a:LJ2/a;

    sget-object p1, LJ2/a;->e:Lv0/g0;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_6

    const-string p1, "sign in failed"

    :cond_6
    invoke-static {p1}, LK2/c;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_2

    :cond_7
    instance-of v0, p1, LQ2/d;

    if-eqz v0, :cond_8

    sget-object v0, LK2/c;->a:Lv0/g0;

    check-cast p1, LQ2/d;

    iget-object p1, p1, LQ2/d;->a:Ljava/lang/String;

    invoke-static {p1}, LK2/c;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_2

    :cond_8
    sget-object v0, LQ2/c;->a:LQ2/c;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :cond_9
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV2/f0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV2/f0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV2/f0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
