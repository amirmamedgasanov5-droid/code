.class public final LV/H0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LZ0/a;
.implements LP3/U7;
.implements Landroidx/lifecycle/F;


# instance fields
.field public final synthetic I:I

.field public J:Z

.field public final K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Z)V
    .locals 0

    .line 1
    iput p1, p0, LV/H0;->I:I

    iput-object p2, p0, LV/H0;->K:Ljava/lang/Object;

    iput-boolean p3, p0, LV/H0;->J:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lq3/d;Lq/p;)V
    .locals 0

    const/4 p1, 0x4

    iput p1, p0, LV/H0;->I:I

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 4
    iput-boolean p1, p0, LV/H0;->J:Z

    .line 5
    iput-object p2, p0, LV/H0;->K:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lv0/u;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, LV/H0;->I:I

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 7
    iput-boolean v0, p0, LV/H0;->J:Z

    .line 8
    iput-object p1, p0, LV/H0;->K:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(ZLP3/C5;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LV/H0;->I:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LV/H0;->J:Z

    iput-object p2, p0, LV/H0;->K:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public H(JJLB4/d;)Ljava/lang/Object;
    .locals 4

    instance-of p1, p5, LV/G0;

    if-eqz p1, :cond_0

    move-object p1, p5

    check-cast p1, LV/G0;

    iget p2, p1, LV/G0;->O:I

    const/high16 v0, -0x80000000

    and-int v1, p2, v0

    if-eqz v1, :cond_0

    sub-int/2addr p2, v0

    iput p2, p1, LV/G0;->O:I

    goto :goto_0

    :cond_0
    new-instance p1, LV/G0;

    check-cast p5, LD4/c;

    invoke-direct {p1, p0, p5}, LV/G0;-><init>(LV/H0;LD4/c;)V

    :goto_0
    iget-object p2, p1, LV/G0;->M:Ljava/lang/Object;

    sget-object p5, LC4/a;->I:LC4/a;

    iget v0, p1, LV/G0;->O:I

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    if-ne v0, v1, :cond_1

    iget-wide p3, p1, LV/G0;->L:J

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-boolean p2, p0, LV/H0;->J:Z

    const-wide/16 v2, 0x0

    if-eqz p2, :cond_5

    iget-object p2, p0, LV/H0;->K:Ljava/lang/Object;

    check-cast p2, LV/X0;

    iget-boolean v0, p2, LV/X0;->i:Z

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    iput-wide p3, p1, LV/G0;->L:J

    iput v1, p1, LV/G0;->O:I

    invoke-virtual {p2, p3, p4, p1}, LV/X0;->a(JLD4/c;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, p5, :cond_4

    return-object p5

    :cond_4
    :goto_1
    check-cast p2, LD1/q;

    iget-wide v2, p2, LD1/q;->a:J

    :goto_2
    invoke-static {p3, p4, v2, v3}, LD1/q;->d(JJ)J

    move-result-wide v2

    :cond_5
    new-instance p1, LD1/q;

    invoke-direct {p1, v2, v3}, LD1/q;-><init>(J)V

    return-object p1
.end method

.method public a()LF0/A;
    .locals 4

    new-instance v0, LP3/j5;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-boolean v1, p0, LV/H0;->J:Z

    if-eqz v1, :cond_0

    sget-object v1, LP3/B5;->K:LP3/B5;

    goto :goto_0

    :cond_0
    sget-object v1, LP3/B5;->J:LP3/B5;

    :goto_0
    iput-object v1, v0, LP3/j5;->K:Ljava/lang/Object;

    new-instance v1, LC/f;

    const/4 v2, 0x7

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, LC/f;-><init>(IZ)V

    iget-object v2, p0, LV/H0;->K:Ljava/lang/Object;

    check-cast v2, LP3/C5;

    iput-object v2, v1, LC/f;->J:Ljava/lang/Object;

    new-instance v2, LP3/c7;

    invoke-direct {v2, v1}, LP3/c7;-><init>(LC/f;)V

    iput-object v2, v0, LP3/j5;->M:Ljava/lang/Object;

    new-instance v1, LF0/A;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, LF0/A;-><init>(LP3/j5;I)V

    return-object v1
.end method

.method public b()V
    .locals 1

    iget-boolean v0, p0, LV/H0;->J:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, LV/H0;->K:Ljava/lang/Object;

    check-cast v0, Lv0/u;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-static {v0, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method public j0(JJI)J
    .locals 2

    iget-boolean p1, p0, LV/H0;->J:Z

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_1

    iget-object p1, p0, LV/H0;->K:Ljava/lang/Object;

    check-cast p1, LV/X0;

    iget-object p2, p1, LV/X0;->a:LV/Q0;

    invoke-interface {p2}, LV/Q0;->e()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    iget-object p2, p1, LV/X0;->a:LV/Q0;

    invoke-virtual {p1, p3, p4}, LV/X0;->g(J)F

    move-result p3

    invoke-virtual {p1, p3}, LV/X0;->d(F)F

    move-result p3

    invoke-interface {p2, p3}, LV/Q0;->b(F)F

    move-result p2

    invoke-virtual {p1, p2}, LV/X0;->d(F)F

    move-result p2

    invoke-virtual {p1, p2}, LV/X0;->h(F)J

    move-result-wide v0

    :cond_1
    :goto_0
    return-wide v0
.end method

.method public s(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, LV/H0;->K:Ljava/lang/Object;

    check-cast v0, Lq/p;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Ljava/lang/Void;

    iget-object p1, v0, Lq/p;->I:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    iget v0, p1, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->j0:I

    iget-object v1, p1, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->k0:Landroid/content/Intent;

    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    const/4 p1, 0x1

    iput-boolean p1, p0, LV/H0;->J:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget v0, p0, LV/H0;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_0
    iget-object v0, p0, LV/H0;->K:Ljava/lang/Object;

    check-cast v0, Lq/p;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method
