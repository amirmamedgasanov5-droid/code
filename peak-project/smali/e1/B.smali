.class public final Le1/B;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/M;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Ljava/util/Map;

.field public final synthetic d:LK4/c;

.field public final synthetic e:Le1/C;

.field public final synthetic f:Le1/H;

.field public final synthetic g:LK4/c;


# direct methods
.method public constructor <init>(IILjava/util/Map;LK4/c;Le1/C;Le1/H;LK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Le1/B;->a:I

    iput p2, p0, Le1/B;->b:I

    iput-object p3, p0, Le1/B;->c:Ljava/util/Map;

    iput-object p4, p0, Le1/B;->d:LK4/c;

    iput-object p5, p0, Le1/B;->e:Le1/C;

    iput-object p6, p0, Le1/B;->f:Le1/H;

    iput-object p7, p0, Le1/B;->g:LK4/c;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Le1/B;->a:I

    return v0
.end method

.method public final b()I
    .locals 1

    iget v0, p0, Le1/B;->b:I

    return v0
.end method

.method public final c()Ljava/util/Map;
    .locals 1

    iget-object v0, p0, Le1/B;->c:Ljava/util/Map;

    return-object v0
.end method

.method public final d()V
    .locals 3

    iget-object v0, p0, Le1/B;->e:Le1/C;

    invoke-virtual {v0}, Le1/C;->c0()Z

    move-result v0

    iget-object v1, p0, Le1/B;->g:LK4/c;

    iget-object v2, p0, Le1/B;->f:Le1/H;

    if-eqz v0, :cond_0

    iget-object v0, v2, Le1/H;->I:Lg1/I;

    iget-object v0, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->c:Lg1/u;

    iget-object v0, v0, Lg1/u;->y0:Lg1/t;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lg1/Q;->T:Le1/I;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_0
    iget-object v0, v2, Le1/H;->I:Lg1/I;

    iget-object v0, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->c:Lg1/u;

    iget-object v0, v0, Lg1/Q;->T:Le1/I;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final e()LK4/c;
    .locals 1

    iget-object v0, p0, Le1/B;->d:LK4/c;

    return-object v0
.end method
