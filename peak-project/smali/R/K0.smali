.class public final LR/K0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LR/B;

.field public b:LR/r;

.field public c:LR/r;

.field public d:LR/r;

.field public final e:F


# direct methods
.method public constructor <init>(LR/B;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR/K0;->a:LR/B;

    invoke-interface {p1}, LR/B;->r()F

    move-result p1

    iput p1, p0, LR/K0;->e:F

    return-void
.end method


# virtual methods
.method public final a(JLR/r;LR/r;)LR/r;
    .locals 7

    iget-object v0, p0, LR/K0;->c:LR/r;

    if-nez v0, :cond_0

    invoke-virtual {p3}, LR/r;->c()LR/r;

    move-result-object v0

    iput-object v0, p0, LR/K0;->c:LR/r;

    :cond_0
    iget-object v0, p0, LR/K0;->c:LR/r;

    const/4 v1, 0x0

    const-string v2, "velocityVector"

    if-eqz v0, :cond_4

    invoke-virtual {v0}, LR/r;->b()I

    move-result v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_2

    iget-object v4, p0, LR/K0;->c:LR/r;

    if-eqz v4, :cond_1

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4, v3}, LR/r;->a(I)F

    move-result v5

    iget-object v6, p0, LR/K0;->a:LR/B;

    invoke-interface {v6, p1, p2, v5}, LR/B;->i(JF)F

    move-result v5

    invoke-virtual {v4, v3, v5}, LR/r;->e(IF)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v2}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v1

    :cond_2
    iget-object p1, p0, LR/K0;->c:LR/r;

    if-eqz p1, :cond_3

    return-object p1

    :cond_3
    invoke-static {v2}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v1

    :cond_4
    invoke-static {v2}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v1
.end method
