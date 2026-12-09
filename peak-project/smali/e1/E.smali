.class public final Le1/E;
.super Lg1/F;
.source "SourceFile"


# instance fields
.field public final synthetic b:Le1/H;

.field public final synthetic c:LK4/e;


# direct methods
.method public constructor <init>(Le1/H;LK4/e;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Le1/E;->b:Le1/H;

    iput-object p2, p0, Le1/E;->c:LK4/e;

    invoke-direct {p0, p3}, Lg1/F;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final h(Le1/N;Ljava/util/List;J)Le1/M;
    .locals 6

    iget-object v2, p0, Le1/E;->b:Le1/H;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object p2

    iget-object v0, v2, Le1/H;->P:Le1/C;

    iput-object p2, v0, Le1/C;->I:LD1/m;

    invoke-interface {p1}, LD1/c;->j()F

    move-result p2

    iput p2, v0, Le1/C;->J:F

    invoke-interface {p1}, LD1/c;->L()F

    move-result p2

    iput p2, v0, Le1/C;->K:F

    invoke-interface {p1}, Le1/q;->c0()Z

    move-result p1

    iget-object p2, p0, Le1/E;->c:LK4/e;

    const/4 v1, 0x0

    if-nez p1, :cond_0

    iget-object p1, v2, Le1/H;->I:Lg1/I;

    iget-object p1, p1, Lg1/I;->O:Lg1/I;

    if-eqz p1, :cond_0

    iput v1, v2, Le1/H;->M:I

    new-instance p1, LD1/a;

    invoke-direct {p1, p3, p4}, LD1/a;-><init>(J)V

    iget-object p3, v2, Le1/H;->Q:Le1/z;

    invoke-interface {p2, p3, p1}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Le1/M;

    iget v3, v2, Le1/H;->M:I

    new-instance p1, Le1/D;

    const/4 v5, 0x0

    move-object v0, p1

    move-object v1, v4

    invoke-direct/range {v0 .. v5}, Le1/D;-><init>(Le1/M;Le1/H;ILe1/M;I)V

    return-object p1

    :cond_0
    iput v1, v2, Le1/H;->L:I

    new-instance p1, LD1/a;

    invoke-direct {p1, p3, p4}, LD1/a;-><init>(J)V

    invoke-interface {p2, v0, p1}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Le1/M;

    iget v3, v2, Le1/H;->L:I

    new-instance p1, Le1/D;

    const/4 v5, 0x1

    move-object v0, p1

    move-object v1, v4

    invoke-direct/range {v0 .. v5}, Le1/D;-><init>(Le1/M;Le1/H;ILe1/M;I)V

    return-object p1
.end method
