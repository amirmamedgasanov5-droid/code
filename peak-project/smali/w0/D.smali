.class public final Lw0/D;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/D;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lw0/D;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/D;->c:Lw0/D;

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

    if-eqz p2, :cond_0

    invoke-virtual {p2, p1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LD0/i;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    iget-object p2, p4, LD0/n;->k:Ljava/io/Serializable;

    check-cast p2, Ljava/util/ArrayList;

    if-nez p2, :cond_1

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p4, LD0/n;->k:Ljava/io/Serializable;

    :cond_1
    iget-object p3, p4, LD0/n;->d:Ljava/lang/Object;

    check-cast p3, Lx0/b;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p1, LD0/i;->J:Lx0/b;

    iput-object p1, p4, LD0/n;->d:Ljava/lang/Object;

    :cond_2
    return-void
.end method
