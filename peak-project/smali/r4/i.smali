.class public final Lr4/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LO0/P;


# instance fields
.field public final synthetic a:Lr4/j;


# direct methods
.method public constructor <init>(Lr4/j;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr4/i;->a:Lr4/j;

    return-void
.end method


# virtual methods
.method public final a(JLD1/m;LD1/c;)LO0/q;
    .locals 4

    const-string v0, "layoutDirection"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "density"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lr4/i;->a:Lr4/j;

    iget-object v1, v0, Lr4/j;->a:LK4/a;

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LO0/P;

    iget-object v2, v0, Lr4/j;->b:LO0/P;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v1, v0, Lr4/j;->b:LO0/P;

    const/4 v2, 0x0

    iput-object v2, v0, Lr4/j;->c:LO0/q;

    :cond_0
    iget-object v2, v0, Lr4/j;->c:LO0/q;

    if-eqz v2, :cond_1

    iget-wide v2, v0, Lr4/j;->d:J

    invoke-static {v2, v3, p1, p2}, LN0/e;->a(JJ)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v0, Lr4/j;->e:LD1/m;

    if-ne v2, p3, :cond_1

    iget-object v2, v0, Lr4/j;->f:Ljava/lang/Float;

    invoke-interface {p4}, LD1/c;->j()F

    move-result v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->a(Ljava/lang/Float;F)Z

    move-result v2

    if-nez v2, :cond_2

    :cond_1
    iput-wide p1, v0, Lr4/j;->d:J

    iput-object p3, v0, Lr4/j;->e:LD1/m;

    invoke-interface {p4}, LD1/c;->j()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iput-object v2, v0, Lr4/j;->f:Ljava/lang/Float;

    invoke-interface {v1, p1, p2, p3, p4}, LO0/P;->a(JLD1/m;LD1/c;)LO0/q;

    move-result-object p1

    iput-object p1, v0, Lr4/j;->c:LO0/q;

    :cond_2
    iget-object p1, v0, Lr4/j;->c:LO0/q;

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    return-object p1
.end method
