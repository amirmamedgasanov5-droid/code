.class public final Lg1/P;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/M;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Ljava/util/Map;

.field public final synthetic d:LK4/c;

.field public final synthetic e:LK4/c;

.field public final synthetic f:Lg1/Q;


# direct methods
.method public constructor <init>(IILjava/util/Map;LK4/c;LK4/c;Lg1/Q;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lg1/P;->a:I

    iput p2, p0, Lg1/P;->b:I

    iput-object p3, p0, Lg1/P;->c:Ljava/util/Map;

    iput-object p4, p0, Lg1/P;->d:LK4/c;

    iput-object p5, p0, Lg1/P;->e:LK4/c;

    iput-object p6, p0, Lg1/P;->f:Lg1/Q;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Lg1/P;->a:I

    return v0
.end method

.method public final b()I
    .locals 1

    iget v0, p0, Lg1/P;->b:I

    return v0
.end method

.method public final c()Ljava/util/Map;
    .locals 1

    iget-object v0, p0, Lg1/P;->c:Ljava/util/Map;

    return-object v0
.end method

.method public final d()V
    .locals 2

    iget-object v0, p0, Lg1/P;->f:Lg1/Q;

    iget-object v0, v0, Lg1/Q;->T:Le1/I;

    iget-object v1, p0, Lg1/P;->e:LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final e()LK4/c;
    .locals 1

    iget-object v0, p0, Lg1/P;->d:LK4/c;

    return-object v0
.end method
