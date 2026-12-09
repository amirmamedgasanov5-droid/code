.class public final Le1/a0;
.super Lg1/F;
.source "SourceFile"


# static fields
.field public static final b:Le1/a0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Le1/a0;

    const-string v1, "Undefined intrinsics block and it is required"

    invoke-direct {v0, v1}, Lg1/F;-><init>(Ljava/lang/String;)V

    sput-object v0, Le1/a0;->b:Le1/a0;

    return-void
.end method


# virtual methods
.method public final h(Le1/N;Ljava/util/List;J)Le1/M;
    .locals 8

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    sget-object v1, Ly4/t;->I:Ly4/t;

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v2, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v2

    move v4, v3

    move v5, v4

    :goto_0
    if-ge v3, v2, :cond_0

    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Le1/K;

    invoke-interface {v6, p3, p4}, Le1/K;->q(J)Le1/X;

    move-result-object v6

    iget v7, v6, Le1/X;->I:I

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iget v7, v6, Le1/X;->J:I

    invoke-static {v7, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-static {v4, p3, p4}, LD1/b;->g(IJ)I

    move-result p2

    invoke-static {v5, p3, p4}, LD1/b;->f(IJ)I

    move-result p3

    new-instance p4, LH1/h;

    const/4 v2, 0x3

    invoke-direct {p4, v2, v0}, LH1/h;-><init>(ILjava/util/ArrayList;)V

    invoke-interface {p1, p2, p3, v1, p4}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    goto :goto_1

    :cond_1
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Le1/K;

    invoke-interface {p2, p3, p4}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    iget v0, p2, Le1/X;->I:I

    invoke-static {v0, p3, p4}, LD1/b;->g(IJ)I

    move-result v0

    iget v2, p2, Le1/X;->J:I

    invoke-static {v2, p3, p4}, LD1/b;->f(IJ)I

    move-result p3

    new-instance p4, LH1/s;

    const/4 v2, 0x5

    invoke-direct {p4, p2, v2}, LH1/s;-><init>(Le1/X;I)V

    invoke-interface {p1, v0, p3, v1, p4}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    goto :goto_1

    :cond_2
    invoke-static {p3, p4}, LD1/a;->j(J)I

    move-result p2

    invoke-static {p3, p4}, LD1/a;->i(J)I

    move-result p3

    sget-object p4, Le1/Y;->K:Le1/Y;

    invoke-interface {p1, p2, p3, v1, p4}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    :goto_1
    return-object p1
.end method
