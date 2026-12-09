.class public final Lq0/L;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/L;


# static fields
.field public static final a:Lq0/L;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lq0/L;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lq0/L;->a:Lq0/L;

    return-void
.end method


# virtual methods
.method public final h(Le1/N;Ljava/util/List;J)Le1/M;
    .locals 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v2, v1, :cond_0

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Le1/K;

    invoke-interface {v5, p3, p4}, Le1/K;->q(J)Le1/X;

    move-result-object v5

    iget v6, v5, Le1/X;->I:I

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v6, v5, Le1/X;->J:I

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    new-instance p2, LY2/c;

    const/4 p3, 0x2

    invoke-direct {p2, p3, v0}, LY2/c;-><init>(ILjava/util/ArrayList;)V

    sget-object p3, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, v3, v4, p3, p2}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method
