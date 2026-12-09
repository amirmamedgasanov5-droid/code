.class public final Lw0/o;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/o;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lw0/o;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/o;->c:Lw0/o;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 0

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv0/p0;

    iget-object p2, p4, LD0/n;->j:Ljava/lang/Object;

    check-cast p2, LO/L;

    if-eqz p2, :cond_1

    invoke-virtual {p2, p1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, LD0/i;

    if-eqz p3, :cond_1

    iget-object p3, p4, LD0/n;->k:Ljava/io/Serializable;

    check-cast p3, Ljava/util/ArrayList;

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p5

    add-int/lit8 p5, p5, -0x1

    invoke-virtual {p3, p5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lx0/b;

    if-eqz p3, :cond_0

    iput-object p3, p4, LD0/n;->d:Ljava/lang/Object;

    :cond_0
    invoke-virtual {p2, p1}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method
